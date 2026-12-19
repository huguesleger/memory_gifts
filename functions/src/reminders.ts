import { FieldValue, QueryDocumentSnapshot, Timestamp } from "firebase-admin/firestore";
import { logger } from "firebase-functions";
import { onSchedule } from "firebase-functions/v2/scheduler";
import {
  Day,
  daysBetween,
  daysUntil,
  isReminderDay,
  occasionPassed,
  parisDay,
  UNBOUGHT_DAYS,
} from "./calendar.js";
import { db } from "./config.js";
import { asStringList } from "./helpers.js";
import { birthdayMessage, christmasMessage, unboughtMessage } from "./messages.js";
import { notify } from "./notify.js";

const NOTIFICATION_LIFETIME_DAYS = 30;
const CHRISTMAS = { month: 12, day: 25 };

type Doc = QueryDocumentSnapshot;
type MonthDay = { month: number; day: number };
type Person = {
  id: string;
  type: "user" | "child";
  name: string;
  birthday: MonthDay | null;
  groupIds: string[];
};

type Sources = {
  today: Day;
  people: Map<string, Person>;
  groups: Doc[];
  gifts: Map<string, Doc>;
  available: Doc[];
  reservations: Doc[];
  users: Doc[];
};

const birthdayOf = (doc: Doc): MonthDay | null => {
  const raw = doc.get("birthday");
  return raw && typeof raw.day === "number" && typeof raw.month === "number"
    ? { month: raw.month, day: raw.day }
    : null;
};

const personOf = (doc: Doc, type: Person["type"]): Person => ({
  id: doc.id,
  type,
  name: String(doc.get("displayName") ?? "").trim() || "Quelqu'un",
  birthday: birthdayOf(doc),
  groupIds: asStringList(doc.get("groupIds")),
});

const readers = (gift: Doc): string[] => asStringList(gift.get("readerIds"));
const recipientId = (gift: Doc): string => String(gift.get("recipient")?.id ?? "");
const dayOf = (value: unknown): Day | null =>
  value instanceof Timestamp ? parisDay(value.toDate()) : null;

const birthdayReminders = async (s: Sources) => {
  const members = new Map(s.groups.map((g) => [g.id, asStringList(g.get("memberIds"))]));
  const jobs = [...s.people.values()].flatMap((person) => {
    const days = person.birthday
      ? daysUntil(person.birthday.month, person.birthday.day, s.today)
      : -1;
    if (!isReminderDay(days)) return [];
    const audience = [...new Set(person.groupIds.flatMap((id) => members.get(id) ?? []))]
      .filter((id) => id !== person.id);
    return audience.map((uid) => notify([uid], {
      kind: "birthday",
      message: birthdayMessage(
        person.name,
        days,
        s.available.filter((g) => recipientId(g) === person.id && readers(g).includes(uid)).length,
      ),
      target: { type: "person", id: person.id, personType: person.type },
    }, "reminders"));
  });
  await Promise.all(jobs);
};

const christmasReminders = async (s: Sources) => {
  const days = daysUntil(CHRISTMAS.month, CHRISTMAS.day, s.today);
  if (!isReminderDay(days)) return;
  await Promise.all(s.groups.flatMap((group) =>
    asStringList(group.get("memberIds")).map((uid) => notify([uid], {
      kind: "christmas",
      message: christmasMessage(
        days,
        s.available.filter((g) =>
          asStringList(g.get("groupIds")).includes(group.id) &&
          readers(g).includes(uid) &&
          recipientId(g) !== uid).length,
        String(group.get("name") ?? ""),
      ),
      target: { type: "none" },
    }, "reminders"))));
};

const unboughtReminders = async (s: Sources) => {
  await Promise.all(s.reservations.map(async (reservation) => {
    const reservedOn = dayOf(reservation.get("reservedAt"));
    const gift = s.gifts.get(reservation.id);
    const days = reservedOn ? daysBetween(reservedOn, s.today) : 0;
    if (
      reservation.get("status") !== "reserved" ||
      reservation.get("remindedAt") !== undefined ||
      days < UNBOUGHT_DAYS ||
      !gift
    ) return;
    await notify([String(reservation.get("reservedBy"))], {
      kind: "unbought",
      message: unboughtMessage(
        String(gift.get("title") ?? ""),
        s.people.get(recipientId(gift))?.name ?? "",
        days,
      ),
      target: { type: "gift", id: gift.id },
    }, "always");
    await reservation.ref.update({ remindedAt: FieldValue.serverTimestamp() });
  }));
};

const occasionOf = (gift: Doc, people: Map<string, Person>): MonthDay | null =>
  gift.get("occasion") === "christmas"
    ? CHRISTMAS
    : gift.get("occasion") === "birthday"
      ? people.get(recipientId(gift))?.birthday ?? null
      : null;

const autoGive = async (s: Sources) => {
  await Promise.all(s.reservations.map(async (reservation) => {
    const boughtOn = dayOf(reservation.get("boughtAt"));
    const gift = s.gifts.get(reservation.id);
    if (
      reservation.get("status") === "bought" &&
      boughtOn &&
      gift &&
      occasionPassed(occasionOf(gift, s.people), boughtOn, s.today)
    ) await reservation.ref.update({ status: "given" });
  }));
};

const purgeNotifications = async (users: Doc[]) => {
  const cutoff = Timestamp.fromMillis(
    Date.now() - NOTIFICATION_LIFETIME_DAYS * 24 * 60 * 60 * 1000);
  await Promise.all(users.map(async (user) => {
    const old = await user.ref.collection("notifications")
      .where("createdAt", "<", cutoff).get();
    const batch = db.batch();
    old.docs.forEach((doc) => batch.delete(doc.ref));
    if (!old.empty) await batch.commit();
  }));
};

const loadSources = async (): Promise<Sources> => {
  const [users, children, groups, gifts, reservations] = await Promise.all(
    ["users", "children", "groups", "gifts", "reservations"]
      .map((name) => db.collection(name).get()));
  const reserved = new Set(reservations.docs.map((doc) => doc.id));
  const live = gifts.docs.filter((gift) => gift.get("archived") !== true);
  return {
    today: parisDay(new Date()),
    people: new Map([
      ...users.docs.map((doc) => personOf(doc, "user")),
      ...children.docs.map((doc) => personOf(doc, "child")),
    ].map((person) => [person.id, person])),
    groups: groups.docs,
    gifts: new Map(live.map((gift) => [gift.id, gift])),
    available: live.filter((gift) => !reserved.has(gift.id)),
    reservations: reservations.docs,
    users: users.docs,
  };
};

export const dailyReminders = onSchedule(
  { schedule: "0 9 * * *", timeZone: "Europe/Paris" },
  async () => {
    const sources = await loadSources();
    const results = await Promise.allSettled([
      birthdayReminders(sources),
      christmasReminders(sources),
      unboughtReminders(sources),
      autoGive(sources),
      purgeNotifications(sources.users),
    ]);
    results.forEach((result) =>
      result.status === "rejected" ? logger.error(result.reason) : undefined);
  },
);

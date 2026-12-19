import { FieldValue } from "firebase-admin/firestore";
import { getMessaging } from "firebase-admin/messaging";
import { db } from "./config.js";
import { asStringList } from "./helpers.js";
import { Message } from "./messages.js";

export type Kind =
  | "reserved"
  | "released"
  | "unbought"
  | "birthday"
  | "christmas"
  | "memberJoined";

export type Preference = "reminders" | "reservations" | "newMembers" | "always";

export type Target =
  | { type: "gift"; id: string }
  | { type: "person"; id: string; personType: "user" | "child" }
  | { type: "none" };

export type Notification = { kind: Kind; message: Message; target: Target };

const PREFERENCE_FIELDS: Record<Exclude<Preference, "always">, [string, boolean]> = {
  reminders: ["remindersEnabled", true],
  reservations: ["reservationAlertsEnabled", true],
  newMembers: ["newMemberAlertsEnabled", false],
};

const STALE_FID_CODES = [
  "messaging/installation-id-not-registered",
  "messaging/registration-token-not-registered",
  "messaging/invalid-registration-token",
  "messaging/invalid-argument",
];

const wants = (
  data: FirebaseFirestore.DocumentData,
  preference: Preference,
): boolean => {
  if (preference === "always") return true;
  const [field, fallback] = PREFERENCE_FIELDS[preference];
  return typeof data[field] === "boolean" ? data[field] : fallback;
};

const targetData = (target: Target): Record<string, string> =>
  target.type === "gift"
    ? { targetType: "gift", targetId: target.id }
    : target.type === "person"
      ? { targetType: "person", targetId: target.id, personType: target.personType }
      : { targetType: "none" };

export const notify = async (
  uids: string[],
  notification: Notification,
  preference: Preference,
): Promise<void> => {
  const ids = [...new Set(uids)];
  if (ids.length === 0) return;
  const snaps = await db.getAll(...ids.map((id) => db.collection("users").doc(id)));
  const recipients = snaps.filter((snap) => snap.exists && wants(snap.data() ?? {}, preference));
  if (recipients.length === 0) return;
  const batch = db.batch();
  recipients.forEach((snap) =>
    batch.set(snap.ref.collection("notifications").doc(), {
      kind: notification.kind,
      title: notification.message.title,
      body: notification.message.body,
      target: notification.target,
      read: false,
      createdAt: FieldValue.serverTimestamp(),
    }));
  await batch.commit();
  const targets = recipients.flatMap((snap) =>
    asStringList(snap.get("fcmTokens")).map((fid) => ({ uid: snap.id, fid })));
  if (targets.length === 0) return;
  const response = await getMessaging().sendEachForMulticast({
    fids: targets.map((t) => t.fid),
    notification: notification.message,
    data: { kind: notification.kind, ...targetData(notification.target) },
    android: { priority: "high", notification: { color: "#6A3DE8" } },
  });
  const stale = response.responses.flatMap((result, index) =>
    !result.success && STALE_FID_CODES.includes(result.error?.code ?? "")
      ? [targets[index]]
      : []);
  await Promise.all(stale.map(({ uid, fid }) =>
    db.collection("users").doc(uid).update({
      fcmTokens: FieldValue.arrayRemove(fid),
    })));
};

export const displayName = async (
  type: "user" | "child",
  id: string,
): Promise<string> => {
  const snap = await db.collection(type === "user" ? "users" : "children").doc(id).get();
  const name = snap.get("displayName");
  return typeof name === "string" && name.trim().length > 0 ? name.trim() : "Quelqu'un";
};

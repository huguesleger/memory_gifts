import { FieldValue } from "firebase-admin/firestore";
import { getStorage } from "firebase-admin/storage";
import { onCall } from "firebase-functions/v2/https";
import { db } from "./config.js";
import { readersFor } from "./gift_readers.js";
import {
  asOptionalString,
  asString,
  asStringList,
  childGroupIds,
  fail,
  requireUid,
  userGroupIds,
} from "./helpers.js";
import { computeReservationReaderIds, GiftAccess, Recipient } from "./readers.js";

const OCCASIONS = ["birthday", "christmas", "other"];
const LOCKED_STATUSES = ["bought", "given"];

const parseRecipient = (value: unknown): Recipient => {
  const raw = (value ?? {}) as { type?: unknown; id?: unknown };
  return raw.type === "user" || raw.type === "child"
    ? { type: raw.type, id: asString(raw.id, "destinataire") }
    : fail("Destinataire invalide.");
};

const parseDetails = (data: Record<string, unknown>) => ({
  title: asString(data.title, "titre"),
  url: asOptionalString(data.url),
  price: typeof data.price === "number" && data.price >= 0 ? data.price : null,
  imageUrl: asOptionalString(data.imageUrl),
  note: asOptionalString(data.note),
  occasion: OCCASIONS.includes(data.occasion as string) ? data.occasion : null,
});

const validatedAccess = async (
  authorId: string,
  recipient: Recipient,
  data: Record<string, unknown>,
): Promise<GiftAccess> => {
  const kind = recipient.type === "user" && recipient.id === authorId
    ? "wish"
    : "idea";
  const authorGroups = await userGroupIds(authorId);
  const recipientGroups = recipient.type === "user"
    ? await userGroupIds(recipient.id)
    : await childGroupIds(recipient.id);
  const commonGroups = authorGroups.filter((id) => recipientGroups.includes(id));
  const visibility = data.visibility === "private" ? "private" : "groups";
  const groupIds = visibility === "groups" ? asStringList(data.groupIds) : [];
  const invitedIds = visibility === "private"
    ? asStringList(data.invitedIds).filter((id) => id !== recipient.id)
    : [];
  return commonGroups.length === 0
    ? fail("Ce destinataire n'est dans aucun de tes groupes.")
    : visibility === "groups" &&
        (groupIds.length === 0 ||
          !groupIds.every((id) => commonGroups.includes(id)))
      ? fail("Groupes de partage invalides.")
      : { kind, authorId, recipient, visibility, groupIds, invitedIds };
};

const reservationStatus = async (giftId: string): Promise<string | null> => {
  const snap = await db.collection("reservations").doc(giftId).get();
  return snap.exists ? (snap.get("status") as string) : null;
};

const ownedGift = async (uid: string, giftId: string) => {
  const ref = db.collection("gifts").doc(giftId);
  const snap = await ref.get();
  const status = await reservationStatus(giftId);
  return !snap.exists || snap.get("authorId") !== uid
    ? fail("Cadeau introuvable.")
    : LOCKED_STATUSES.includes(status ?? "")
      ? fail("Ce cadeau est déjà acheté, il ne peut plus être modifié.")
      : { ref, snap };
};

export const createGift = onCall(async (request) => {
  const uid = requireUid(request);
  const data = (request.data ?? {}) as Record<string, unknown>;
  const access = await validatedAccess(uid, parseRecipient(data.recipient), data);
  const ref = db.collection("gifts").doc();
  await ref.set({
    ...parseDetails(data),
    ...access,
    readerIds: await readersFor(access),
    archived: false,
    createdAt: FieldValue.serverTimestamp(),
    updatedAt: FieldValue.serverTimestamp(),
  });
  return { giftId: ref.id };
});

export const updateGift = onCall(async (request) => {
  const uid = requireUid(request);
  const data = (request.data ?? {}) as Record<string, unknown>;
  const { ref, snap } = await ownedGift(uid, asString(data.giftId, "giftId"));
  const recipient = snap.get("recipient") as Recipient;
  const access = await validatedAccess(uid, recipient, data);
  const readerIds = await readersFor(access);
  const reservationRef = db.collection("reservations").doc(ref.id);
  const reservation = await reservationRef.get();
  const batch = db.batch();
  batch.update(ref, {
    ...parseDetails(data),
    visibility: access.visibility,
    groupIds: access.groupIds,
    invitedIds: access.invitedIds,
    readerIds,
    updatedAt: FieldValue.serverTimestamp(),
  });
  if (reservation.exists) {
    batch.update(reservationRef, {
      readerIds: computeReservationReaderIds(readerIds, recipient),
    });
  }
  await batch.commit();
  return { giftId: ref.id };
});

export const deleteGift = onCall(async (request) => {
  const uid = requireUid(request);
  const data = (request.data ?? {}) as Record<string, unknown>;
  const { ref } = await ownedGift(uid, asString(data.giftId, "giftId"));
  await getStorage().bucket().deleteFiles({ prefix: `gifts/${ref.id}/` });
  const batch = db.batch();
  batch.delete(db.collection("reservations").doc(ref.id));
  batch.delete(ref);
  await batch.commit();
  return { giftId: ref.id };
});

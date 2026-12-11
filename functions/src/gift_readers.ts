import { DocumentReference } from "firebase-admin/firestore";
import { db } from "./config.js";
import { asStringList, membersByGroup, userGroupIds } from "./helpers.js";
import {
  computeGiftReaderIds,
  computeReservationReaderIds,
  GiftAccess,
} from "./readers.js";

export const readersFor = async (gift: GiftAccess): Promise<string[]> => {
  const groups = await membersByGroup(await userGroupIds(gift.authorId));
  const coMembers = new Set([...groups.values()].flat());
  return computeGiftReaderIds(gift, groups, coMembers);
};

export const toAccess = (data: FirebaseFirestore.DocumentData): GiftAccess => ({
  kind: data.kind,
  authorId: data.authorId,
  recipient: data.recipient,
  visibility: data.visibility,
  groupIds: asStringList(data.groupIds),
  invitedIds: asStringList(data.invitedIds),
});

export const recomputeGift = async (giftRef: DocumentReference) => {
  const gift = await giftRef.get();
  if (!gift.exists) return;
  const access = toAccess(gift.data() ?? {});
  const readerIds = await readersFor(access);
  const reservationRef = db.collection("reservations").doc(giftRef.id);
  const reservation = await reservationRef.get();
  const batch = db.batch();
  batch.update(giftRef, { readerIds });
  if (reservation.exists) {
    batch.update(reservationRef, {
      readerIds: computeReservationReaderIds(readerIds, access.recipient),
    });
  }
  await batch.commit();
};

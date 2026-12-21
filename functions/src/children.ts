import { FieldValue } from "firebase-admin/firestore";
import { getStorage } from "firebase-admin/storage";
import { onDocumentWritten } from "firebase-functions/v2/firestore";
import { db } from "./config.js";
import { asStringList, userGroupIds } from "./helpers.js";

const parentsGroupIds = async (parentIds: string[]): Promise<string[]> =>
  [...new Set((await Promise.all(parentIds.map(userGroupIds))).flat())];

const deleteChildData = async (childId: string): Promise<void> => {
  const gifts = await db.collection("gifts")
    .where("recipient.type", "==", "child")
    .where("recipient.id", "==", childId)
    .get();
  const bucket = getStorage().bucket();
  await Promise.all([
    bucket.deleteFiles({ prefix: `children/${childId}/` }),
    ...gifts.docs.map((gift) => bucket.deleteFiles({ prefix: `gifts/${gift.id}/` })),
  ]);
  const writer = db.bulkWriter();
  gifts.docs.forEach((gift) => {
    writer.delete(db.collection("reservations").doc(gift.id));
    writer.delete(gift.ref);
  });
  await writer.close();
};

const existingGroupIds = async (ids: string[]): Promise<string[]> =>
  ids.length === 0
    ? []
    : (await db.getAll(...ids.map((id) => db.collection("groups").doc(id))))
      .filter((snap) => snap.exists)
      .map((snap) => snap.id);

export const onChildWrite = onDocumentWritten(
  "children/{childId}",
  async (event) => {
    const childId = event.params.childId;
    const before = asStringList(event.data?.before.get("groupIds"));
    const after = event.data?.after;
    const requested = asStringList(after?.get("groupIds"));
    const allowed = after?.exists
      ? await parentsGroupIds(asStringList(after.get("parentIds")))
      : [];
    const groupIds = requested.filter((id) => allowed.includes(id));
    const removed = before.filter((id) => !groupIds.includes(id));
    const added = groupIds.filter((id) => !before.includes(id));
    const existing = await existingGroupIds([...removed, ...added]);
    const batch = db.batch();
    removed.filter((id) => existing.includes(id)).forEach((id) =>
      batch.update(db.collection("groups").doc(id), {
        childIds: FieldValue.arrayRemove(childId),
      }));
    added.filter((id) => existing.includes(id)).forEach((id) =>
      batch.update(db.collection("groups").doc(id), {
        childIds: FieldValue.arrayUnion(childId),
      }));
    if (after?.exists && groupIds.length !== requested.length) {
      batch.update(after.ref, { groupIds });
    }
    await batch.commit();
    if (!after?.exists) await deleteChildData(childId);
  },
);

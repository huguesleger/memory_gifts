import { randomInt } from "node:crypto";
import { FieldValue } from "firebase-admin/firestore";
import { onDocumentWritten } from "firebase-functions/v2/firestore";
import { onCall } from "firebase-functions/v2/https";
import { db } from "./config.js";
import { recomputeGift } from "./gift_readers.js";
import { asString, asStringList, fail, requireUid } from "./helpers.js";

const CODE_ALPHABET = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
const CODE_LENGTH = 6;

const randomCode = (): string =>
  Array.from(
    { length: CODE_LENGTH },
    () => CODE_ALPHABET[randomInt(CODE_ALPHABET.length)],
  ).join("");

const uniqueCode = async (): Promise<string> => {
  const code = randomCode();
  const taken = await db.collection("groups").where("code", "==", code)
    .limit(1).get();
  return taken.empty ? code : uniqueCode();
};

const NAME_MAX_LENGTH = 30;

const normalizeCode = (value: unknown): string =>
  asString(value, "code").toUpperCase().replace(/\s/g, "");

const groupName = (value: unknown): string => {
  const name = asString(value, "nom");
  return name.length <= NAME_MAX_LENGTH
    ? name
    : fail(`Le nom du groupe ne doit pas dépasser ${NAME_MAX_LENGTH} caractères.`);
};

const groupByCode = async (code: string) => {
  const found = await db.collection("groups").where("code", "==", code)
    .limit(1).get();
  return found.empty ? fail("Code de groupe inconnu.") : found.docs[0];
};

export const createGroup = onCall(async (request) => {
  const uid = requireUid(request);
  const name = groupName(request.data?.name);
  const ref = db.collection("groups").doc();
  const batch = db.batch();
  batch.set(ref, {
    name,
    code: await uniqueCode(),
    adminIds: [uid],
    memberIds: [uid],
    childIds: [],
    createdAt: FieldValue.serverTimestamp(),
  });
  batch.update(db.collection("users").doc(uid), {
    groupIds: FieldValue.arrayUnion(ref.id),
  });
  await batch.commit();
  return { groupId: ref.id };
});

export const joinGroup = onCall(async (request) => {
  const uid = requireUid(request);
  const group = await groupByCode(normalizeCode(request.data?.code));
  const batch = db.batch();
  batch.update(group.ref, { memberIds: FieldValue.arrayUnion(uid) });
  batch.update(db.collection("users").doc(uid), {
    groupIds: FieldValue.arrayUnion(group.id),
  });
  await batch.commit();
  return { groupId: group.id };
});

export const previewGroup = onCall(async (request) => {
  requireUid(request);
  const group = await groupByCode(normalizeCode(request.data?.code));
  return { name: asString(group.get("name"), "nom") };
});

const adminGroup = async (uid: string, groupId: string) => {
  const snap = await db.collection("groups").doc(groupId).get();
  return snap.exists && asStringList(snap.get("adminIds")).includes(uid)
    ? snap
    : fail("Action réservée à l'administrateur du groupe.");
};

export const regenerateGroupCode = onCall(async (request) => {
  const uid = requireUid(request);
  const group = await adminGroup(uid, asString(request.data?.groupId, "groupId"));
  const code = await uniqueCode();
  await group.ref.update({ code });
  return { code };
});

export const removeGroupMember = onCall(async (request) => {
  const uid = requireUid(request);
  const groupId = asString(request.data?.groupId, "groupId");
  const memberId = asString(request.data?.memberId, "memberId");
  const group = memberId === uid
    ? await db.collection("groups").doc(groupId).get()
    : await adminGroup(uid, groupId);
  const members = asStringList(group.get("memberIds"));
  const remaining = members.filter((id) => id !== memberId);
  const admins = asStringList(group.get("adminIds"))
    .filter((id) => id !== memberId);
  const batch = db.batch();
  if (remaining.length === 0) {
    batch.delete(group.ref);
  } else {
    batch.update(group.ref, {
      memberIds: remaining,
      adminIds: admins.length > 0 ? admins : [remaining[0]],
    });
  }
  batch.update(db.collection("users").doc(memberId), {
    groupIds: FieldValue.arrayRemove(groupId),
  });
  await batch.commit();
  return { groupId };
});

const sameMembers = (a: string[], b: string[]): boolean =>
  a.length === b.length && a.every((id) => b.includes(id));

const affectedGiftRefs = async (
  groupId: string,
  changedMembers: string[],
) => {
  const byGroup = await db.collection("gifts")
    .where("groupIds", "array-contains", groupId).get();
  const byMember = await Promise.all(
    changedMembers.flatMap((uid) => [
      db.collection("gifts").where("authorId", "==", uid).get(),
      db.collection("gifts").where("invitedIds", "array-contains", uid).get(),
    ]),
  );
  const docs = [byGroup, ...byMember].flatMap((snap) => snap.docs);
  return [...new Map(docs.map((doc) => [doc.id, doc.ref])).values()];
};

export const onGroupMembersChange = onDocumentWritten(
  "groups/{groupId}",
  async (event) => {
    const before = asStringList(event.data?.before.get("memberIds"));
    const after = asStringList(event.data?.after.get("memberIds"));
    if (sameMembers(before, after)) return;
    const changed = [
      ...before.filter((id) => !after.includes(id)),
      ...after.filter((id) => !before.includes(id)),
    ];
    const refs = await affectedGiftRefs(event.params.groupId, changed);
    await Promise.all(refs.map(recomputeGift));
  },
);

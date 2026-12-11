import { CallableRequest, HttpsError } from "firebase-functions/v2/https";
import { db } from "./config.js";

export const fail = (message: string): never => {
  throw new HttpsError("failed-precondition", message);
};

export const requireUid = (request: CallableRequest): string =>
  request.auth?.uid ?? fail("Connexion requise.");

export const asString = (value: unknown, field: string): string =>
  typeof value === "string" && value.trim().length > 0
    ? value.trim()
    : fail(`Champ invalide : ${field}.`);

export const asOptionalString = (value: unknown): string | null =>
  typeof value === "string" && value.trim().length > 0 ? value.trim() : null;

export const asStringList = (value: unknown): string[] =>
  Array.isArray(value) && value.every((v) => typeof v === "string")
    ? [...new Set(value as string[])]
    : [];

export const userGroupIds = async (uid: string): Promise<string[]> => {
  const snap = await db.collection("users").doc(uid).get();
  return snap.exists ? asStringList(snap.get("groupIds")) : [];
};

export const childGroupIds = async (childId: string): Promise<string[]> => {
  const snap = await db.collection("children").doc(childId).get();
  return snap.exists ? asStringList(snap.get("groupIds")) : [];
};

export const membersByGroup = async (
  groupIds: string[],
): Promise<Map<string, string[]>> => {
  const snaps = groupIds.length === 0
    ? []
    : await db.getAll(...groupIds.map((id) => db.collection("groups").doc(id)));
  return new Map(
    snaps
      .filter((snap) => snap.exists)
      .map((snap) => [snap.id, asStringList(snap.get("memberIds"))]),
  );
};

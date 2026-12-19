export type Removal =
  | { kind: "delete" }
  | { kind: "update"; memberIds: string[]; adminIds: string[] }
  | { kind: "refused"; reason: string };

export const SOLE_ADMIN =
  "Tu es le seul administrateur : nomme quelqu'un d'autre avant de quitter le groupe.";

export const removeMember = (
  memberIds: string[],
  adminIds: string[],
  memberId: string,
): Removal => {
  const remaining = memberIds.filter((id) => id !== memberId);
  const admins = adminIds.filter((id) => id !== memberId);
  return remaining.length === 0
    ? { kind: "delete" }
    : admins.length === 0
      ? { kind: "refused", reason: SOLE_ADMIN }
      : { kind: "update", memberIds: remaining, adminIds: admins };
};

export const promoteMember = (
  memberIds: string[],
  adminIds: string[],
  memberId: string,
): string[] | null =>
  memberIds.includes(memberId)
    ? [...new Set([...adminIds, memberId])]
    : null;

export type ChildLink = { id: string; parentIds: string[] };

export const childrenToDetach = (
  children: ChildLink[],
  remainingMemberIds: string[],
): string[] =>
  children
    .filter((child) =>
      !child.parentIds.some((id) => remainingMemberIds.includes(id)))
    .map((child) => child.id);

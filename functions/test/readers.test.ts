import { describe, expect, it } from "vitest";
import {
  computeGiftReaderIds,
  computeReservationReaderIds,
  GiftAccess,
} from "../src/readers";

const groups = new Map([
  ["hugues", ["hugues", "ludmila", "papa", "mamie"]],
  ["ludmila", ["hugues", "ludmila", "marie"]],
]);
const coMembers = new Set(["hugues", "ludmila", "papa", "mamie", "marie"]);

const idea = (overrides: Partial<GiftAccess> = {}): GiftAccess => ({
  kind: "idea",
  authorId: "papa",
  recipient: { type: "user", id: "ludmila" },
  visibility: "groups",
  groupIds: ["hugues"],
  invitedIds: [],
  ...overrides,
});

describe("computeGiftReaderIds", () => {
  it("exclut le destinataire d'une idée partagée en groupe", () => {
    expect(computeGiftReaderIds(idea(), groups, coMembers)).toEqual([
      "hugues",
      "mamie",
      "papa",
    ]);
  });

  it("fusionne plusieurs groupes sans doublon", () => {
    const gift = idea({ authorId: "hugues", groupIds: ["hugues", "ludmila"] });
    expect(computeGiftReaderIds(gift, groups, coMembers)).toEqual([
      "hugues",
      "mamie",
      "marie",
      "papa",
    ]);
  });

  it("limite une idée privée à l'auteur et aux invités", () => {
    const gift = idea({
      visibility: "private",
      groupIds: [],
      invitedIds: ["mamie", "ludmila", "inconnu"],
    });
    expect(computeGiftReaderIds(gift, groups, coMembers)).toEqual([
      "mamie",
      "papa",
    ]);
  });

  it("garde le destinataire d'un souhait", () => {
    const wish = idea({
      kind: "wish",
      authorId: "ludmila",
      groupIds: ["ludmila"],
    });
    expect(computeGiftReaderIds(wish, groups, coMembers)).toEqual([
      "hugues",
      "ludmila",
      "marie",
    ]);
  });

  it("garde un enfant hors des lecteurs et ses parents dedans", () => {
    const gift = idea({ recipient: { type: "child", id: "sacha" } });
    expect(computeGiftReaderIds(gift, groups, coMembers)).toContain("hugues");
  });
});

describe("computeReservationReaderIds", () => {
  it("retire le destinataire d'un souhait", () => {
    expect(
      computeReservationReaderIds(["hugues", "ludmila", "marie"], {
        type: "user",
        id: "ludmila",
      }),
    ).toEqual(["hugues", "marie"]);
  });
});

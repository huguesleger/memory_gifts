import { describe, expect, it } from "vitest";
import {
  childrenToDetach,
  promoteMember,
  removeMember,
  SOLE_ADMIN,
} from "../src/membership.js";

describe("removeMember", () => {
  it("deletes the group when the last member leaves", () => {
    expect(removeMember(["a"], ["a"], "a")).toEqual({ kind: "delete" });
  });

  it("refuses when the only admin leaves other members behind", () => {
    expect(removeMember(["a", "b"], ["a"], "a")).toEqual({
      kind: "refused",
      reason: SOLE_ADMIN,
    });
  });

  it("lets an admin leave when another admin stays", () => {
    expect(removeMember(["a", "b"], ["a", "b"], "a")).toEqual({
      kind: "update",
      memberIds: ["b"],
      adminIds: ["b"],
    });
  });

  it("removes a plain member and keeps the admins", () => {
    expect(removeMember(["a", "b", "c"], ["a"], "c")).toEqual({
      kind: "update",
      memberIds: ["a", "b"],
      adminIds: ["a"],
    });
  });
});

describe("promoteMember", () => {
  it("adds a member to the admins once", () => {
    expect(promoteMember(["a", "b"], ["a"], "b")).toEqual(["a", "b"]);
    expect(promoteMember(["a", "b"], ["a", "b"], "b")).toEqual(["a", "b"]);
  });

  it("refuses someone outside the group", () => {
    expect(promoteMember(["a"], ["a"], "z")).toBeNull();
  });
});

describe("childrenToDetach", () => {
  const children = [
    { id: "solo", parentIds: ["a"] },
    { id: "shared", parentIds: ["a", "b"] },
    { id: "other", parentIds: ["c"] },
  ];

  it("detaches children whose parents all left", () => {
    expect(childrenToDetach(children, ["b", "c"])).toEqual(["solo"]);
  });

  it("detaches every child when the group is empty", () => {
    expect(childrenToDetach(children, [])).toEqual(["solo", "shared", "other"]);
  });
});

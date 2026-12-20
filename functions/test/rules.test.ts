import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
  RulesTestEnvironment,
} from "@firebase/rules-unit-testing";
import {
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  query,
  deleteField,
  serverTimestamp,
  setDoc,
  updateDoc,
  where,
} from "firebase/firestore";
import { getBytes, ref, uploadString } from "firebase/storage";
import { afterAll, beforeAll, beforeEach, describe, it } from "vitest";

let env: RulesTestEnvironment;

const users = {
  hugues: ["gH", "gL"],
  ludmila: ["gH", "gL"],
  papa: ["gH"],
  marie: ["gL"],
  outsider: ["gX"],
};

const idea = {
  kind: "idea",
  title: "Liseuse",
  authorId: "papa",
  recipient: { type: "user", id: "ludmila" },
  visibility: "groups",
  groupIds: ["gH"],
  invitedIds: [],
  readerIds: ["hugues", "papa"],
  archived: false,
};

const wish = {
  ...idea,
  kind: "wish",
  title: "Plaid",
  authorId: "ludmila",
  groupIds: ["gL"],
  readerIds: ["hugues", "ludmila", "marie"],
};

const db = (uid: string) => env.authenticatedContext(uid).firestore();
const storage = (uid: string) => env.authenticatedContext(uid).storage();

const reservation = (uid: string, readerIds: string[]) => ({
  status: "reserved",
  reservedBy: uid,
  reservedAt: serverTimestamp(),
  readerIds,
});

beforeAll(async () => {
  env = await initializeTestEnvironment({
    projectId: "demo-memory-gifts",
    firestore: { rules: readFileSync(resolve(__dirname, "../../firestore.rules"), "utf8") },
    storage: { rules: readFileSync(resolve(__dirname, "../../storage.rules"), "utf8") },
  });
});

afterAll(async () => env.cleanup());

beforeEach(async () => {
  await env.clearFirestore();
  await env.withSecurityRulesDisabled(async (context) => {
    const admin = context.firestore();
    await Promise.all(Object.entries(users).map(([uid, groupIds]) =>
      setDoc(doc(admin, "users", uid), { displayName: uid, groupIds })));
    await setDoc(doc(admin, "groups", "gH"), {
      name: "Famille Hugues", code: "ABC234", adminIds: ["hugues"],
      memberIds: ["hugues", "ludmila", "papa"], childIds: [],
    });
    await setDoc(doc(admin, "groups", "gL"), {
      name: "Famille Ludmila", code: "XYZ789", adminIds: ["ludmila"],
      memberIds: ["hugues", "ludmila", "marie"], childIds: [],
    });
    await setDoc(doc(admin, "gifts", "idea"), idea);
    await setDoc(doc(admin, "gifts", "wish"), wish);
    await setDoc(doc(admin, "reservations", "wish"), {
      status: "reserved", reservedBy: "marie", readerIds: ["hugues", "marie"],
    });
    await setDoc(doc(admin, "users", "hugues", "notifications", "n1"), {
      kind: "reserved", title: "Papa a réservé un cadeau", body: "Liseuse pour Ludmila",
      target: { type: "gift", id: "idea" }, read: false,
    });
    await uploadString(ref(context.storage(), "gifts/idea/photo.jpg"), "img",
      "raw", { contentType: "image/jpeg" });
  });
});

describe("secret des idées", () => {
  it("Ludmila ne lit pas une idée pour elle", async () => {
    await assertFails(getDoc(doc(db("ludmila"), "gifts", "idea")));
  });

  it("Ludmila ne liste pas les cadeaux qui la concernent sans filtre readerIds", async () => {
    await assertFails(getDocs(query(collection(db("ludmila"), "gifts"),
      where("recipient.id", "==", "ludmila"))));
  });

  it("Ludmila ne voit que son souhait via readerIds", async () => {
    await assertSucceeds(getDocs(query(collection(db("ludmila"), "gifts"),
      where("readerIds", "array-contains", "ludmila"),
      where("recipient.id", "==", "ludmila"))));
  });

  it("un membre du groupe lit l'idée", async () => {
    await assertSucceeds(getDoc(doc(db("hugues"), "gifts", "idea")));
  });

  it("un membre d'un autre groupe ne lit pas l'idée", async () => {
    await assertFails(getDoc(doc(db("outsider"), "gifts", "idea")));
    await assertFails(getDoc(doc(db("marie"), "gifts", "idea")));
  });

  it("aucun client n'écrit un cadeau directement", async () => {
    await assertFails(setDoc(doc(db("papa"), "gifts", "forged"), idea));
    await assertFails(updateDoc(doc(db("papa"), "gifts", "idea"), {
      readerIds: ["hugues", "papa", "ludmila"],
    }));
  });

  it("Ludmila ne lit pas la photo d'une idée pour elle", async () => {
    await assertFails(getBytes(ref(storage("ludmila"), "gifts/idea/photo.jpg")));
    await assertSucceeds(getBytes(ref(storage("hugues"), "gifts/idea/photo.jpg")));
  });

  it("seul l'auteur dépose une photo", async () => {
    await assertFails(uploadString(ref(storage("hugues"), "gifts/idea/x.jpg"),
      "img", "raw", { contentType: "image/jpeg" }));
    await assertSucceeds(uploadString(ref(storage("papa"), "gifts/idea/x.jpg"),
      "img", "raw", { contentType: "image/jpeg" }));
  });
});

describe("réservations", () => {
  it("Ludmila voit son souhait mais pas sa réservation", async () => {
    await assertSucceeds(getDoc(doc(db("ludmila"), "gifts", "wish")));
    await assertFails(getDoc(doc(db("ludmila"), "reservations", "wish")));
  });

  it("Ludmila ne réserve pas son propre souhait", async () => {
    await env.withSecurityRulesDisabled((c) =>
      deleteDoc(doc(c.firestore(), "reservations", "wish")));
    await assertFails(setDoc(doc(db("ludmila"), "reservations", "wish"),
      reservation("ludmila", ["hugues", "marie"])));
  });

  it("une réservation est unique", async () => {
    await assertSucceeds(setDoc(doc(db("hugues"), "reservations", "idea"),
      reservation("hugues", ["hugues", "papa"])));
    await assertFails(setDoc(doc(db("papa"), "reservations", "idea"),
      reservation("papa", ["hugues", "papa"])));
  });

  it("refuse des readerIds de réservation qui exposent le destinataire", async () => {
    await env.withSecurityRulesDisabled((c) =>
      deleteDoc(doc(c.firestore(), "reservations", "wish")));
    await assertFails(setDoc(doc(db("hugues"), "reservations", "wish"),
      reservation("hugues", ["hugues", "ludmila", "marie"])));
    await assertSucceeds(setDoc(doc(db("hugues"), "reservations", "wish"),
      reservation("hugues", ["hugues", "marie"])));
  });

  it("seul celui qui a réservé annule ou avance", async () => {
    const asHugues = doc(db("hugues"), "reservations", "wish");
    const asMarie = doc(db("marie"), "reservations", "wish");
    await assertFails(deleteDoc(asHugues));
    await assertFails(updateDoc(asHugues, { status: "bought", boughtAt: serverTimestamp() }));
    await assertFails(updateDoc(asMarie, { status: "given" }));
    await assertSucceeds(updateDoc(asMarie, { status: "bought", boughtAt: serverTimestamp() }));
    await assertFails(deleteDoc(asMarie));
    await assertFails(updateDoc(asMarie, { status: "reserved" }));
    await assertFails(updateDoc(asHugues, { status: "reserved", boughtAt: deleteField() }));
    await assertSucceeds(updateDoc(asMarie, { status: "reserved", boughtAt: deleteField() }));
    await assertSucceeds(updateDoc(asMarie, { status: "bought", boughtAt: serverTimestamp() }));
    await assertSucceeds(updateDoc(asMarie, { status: "given" }));
    await assertFails(updateDoc(asMarie, { status: "bought" }));
  });
});

describe("utilisateurs et groupes", () => {
  it("on lit les profils de ses groupes seulement", async () => {
    await assertSucceeds(getDoc(doc(db("papa"), "users", "ludmila")));
    await assertFails(getDoc(doc(db("outsider"), "users", "ludmila")));
    await assertFails(getDoc(doc(db("papa"), "users", "marie")));
  });

  it("on ne modifie pas ses groupes soi-même", async () => {
    await assertSucceeds(updateDoc(doc(db("papa"), "users", "papa"), { displayName: "Papa" }));
    await assertFails(updateDoc(doc(db("papa"), "users", "papa"), { groupIds: ["gH", "gL"] }));
  });

  it("seuls les membres lisent un groupe et seul l'admin le renomme", async () => {
    await assertFails(getDoc(doc(db("marie"), "groups", "gH")));
    await assertSucceeds(updateDoc(doc(db("hugues"), "groups", "gH"), { name: "Les Léger" }));
    await assertFails(updateDoc(doc(db("papa"), "groups", "gH"), { name: "Autre" }));
    await assertFails(updateDoc(doc(db("hugues"), "groups", "gH"), { memberIds: ["hugues"] }));
  });
});

describe("notifications", () => {
  const mine = (uid: string) => doc(db(uid), "users", "hugues", "notifications", "n1");

  it("chacun lit seulement ses notifications", async () => {
    await assertSucceeds(getDoc(mine("hugues")));
    await assertSucceeds(getDocs(collection(db("hugues"), "users", "hugues", "notifications")));
    await assertFails(getDoc(mine("ludmila")));
  });

  it("on marque une notification lue, sans rien changer d'autre", async () => {
    await assertFails(updateDoc(mine("hugues"), { read: true, title: "Faux" }));
    await assertFails(updateDoc(mine("ludmila"), { read: true }));
    await assertSucceeds(updateDoc(mine("hugues"), { read: true }));
  });

  it("aucun client ne crée ni ne supprime une notification", async () => {
    await assertFails(setDoc(doc(db("hugues"), "users", "hugues", "notifications", "n2"), {
      kind: "reserved", title: "x", body: "y", read: false,
    }));
    await assertFails(deleteDoc(mine("hugues")));
  });
});

describe("configuration de l'app", () => {
  it("tout le monde lit la version, personne ne l'écrit", async () => {
    await env.withSecurityRulesDisabled(async (context) => {
      await setDoc(doc(context.firestore(), "config", "app"), { latestBuild: 2 });
    });
    const anonymous = env.unauthenticatedContext().firestore();
    await assertSucceeds(getDoc(doc(anonymous, "config", "app")));
    await assertSucceeds(getDoc(doc(db("hugues"), "config", "app")));
    await assertFails(setDoc(doc(db("hugues"), "config", "app"), { latestBuild: 9 }));
  });
});

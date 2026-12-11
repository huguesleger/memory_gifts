import { initializeApp } from "firebase-admin/app";
import { getFirestore } from "firebase-admin/firestore";
import { setGlobalOptions } from "firebase-functions/v2";

export const REGION = "europe-west9";

setGlobalOptions({ region: REGION, maxInstances: 5 });

initializeApp();

export const db = getFirestore();

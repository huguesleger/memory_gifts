# MemoryGifts

Application Flutter (Android) pour noter des idées de cadeaux pour ses proches et les partager en secret avec sa famille. Quand quelqu'un réserve un cadeau, les autres sont prévenus et ne peuvent plus le prendre.

## Stack

- Flutter, `flutter_bloc` (Cubit), `fpdart`, `slang` pour l'i18n.
- Firebase : Authentication, Firestore, Storage, Cloud Messaging, Cloud Functions (TypeScript, région `europe-west9`).

## Installation

1. `flutter pub get`
2. Générer la configuration Firebase (fichiers non versionnés) :
   `flutterfire configure --project=<projet-firebase> --platforms=android`
3. `dart run slang`
4. `npm --prefix functions install`

## Backend

- Règles : `firestore.rules`, `storage.rules`, index : `firestore.indexes.json`.
- Tests (calcul des lecteurs + règles dans l'émulateur) : `npm --prefix functions test`
- Déploiement : `firebase deploy --only firestore,storage,functions`

# MemoryGift

Application Flutter (Android uniquement, distribuée en APK). Gestion d'état avec `flutter_bloc` (Cubit), programmation fonctionnelle avec `fpdart`, backend Firebase.

## Commandes

- Flutter est épinglé avec FVM (`.fvmrc`, Flutter 3.41.4) : toujours passer par `fvm flutter` / `fvm dart`.

- Analyse : `fvm flutter analyze --no-pub <chemins>` (`--no-pub` évite de modifier `pubspec.lock`).
- i18n : les textes sont dans `lib/features/<feature>/<feature>_fr.i18n.json`. Après modification, lancer `fvm dart run slang` pour régénérer `lib/core/i18n/translations*.g.dart`. Ne jamais éditer les fichiers `.g.dart` à la main.

- Backend : projet Firebase `memory-gifts-fr`, région `europe-west9` (Paris). Cloud Functions TypeScript dans `functions/`.
- Tests backend : `npm --prefix functions test` (calcul des `readerIds` + règles Firestore/Storage dans l'émulateur). À relancer après toute modification de `firestore.rules`, `storage.rules` ou `functions/src/readers.ts`.

- Lancer l'app sur les émulateurs Firebase locaux : `firebase emulators:start` puis `flutter run --dart-define=USE_EMULATORS=true` (hôte `10.0.2.2` sur émulateur Android, `127.0.0.1` sur simulateur iOS, ou `--dart-define=EMULATOR_HOST=<ip>` pour un vrai téléphone).

## Architecture

- Chaque fonctionnalité vit dans `lib/features/<feature>/`, découpée en trois couches :
  - `data/` : sources de données, mappers, implémentations des repositories.
  - `domain/` : entités et interfaces des repositories. Pas de `use_cases` sauf demande explicite.
  - `presentation/` : widgets Flutter et Cubits.

## Couche présentation

- Gestion d'état : toujours un `Cubit` (pas de `Bloc` à événements).
- Découpage d'une page :
  - `<feature>_page_route.dart` : la route de la feature.
  - `<feature>_screen.dart` : l'écran, qui définit uniquement la structure globale et délègue header, contenu, footer, etc. à des widgets dédiés.
- Un widget ne dépasse pas 100 lignes.
- Construire l'écran à partir de l'état du Cubit avec `BlocBuilder`.
- Erreurs : un état d'échec de chargement dans un `BlocBuilder` affiche `ErrorView` (dans un onglet) ou `ErrorPage` (écran poussé) de `lib/core/widgets/error/` ; une action ratée ou réussie dans un `BlocListener` affiche un toast (`showFailure` / `showSuccess`).
- Chargement : un écran qui affiche des données du back dessine son état de chargement avec de fausses données (`presentation/model/…_bones.dart`) et entoure seulement les blocs de données d'`AppSkeletonizer` (`lib/core/widgets/skeleton/`), jamais les titres ni les pictos fixes ; son Cubit utilise le mixin `SkeletonLoading`. Les dots `AppLoader` restent pour le démarrage, les formulaires et les petits chargements.

## Programmation fonctionnelle (fpdart)

- Jamais de `null` : utiliser `Option<T>`.
- Erreurs : `Either`, et `TaskEither` pour l'asynchrone.
- Retour sans valeur d'un `TaskEither` : `Unit`, jamais `void`.
- `match` plutôt que `fold`.
- Composer les opérations simplement. C'est le Cubit qui appelle `run()`, en bout de chaîne.

### Émission des états dans un Cubit

Le `match` produit l'état, `emit` est appelé une seule fois via `map` :

```dart
// À faire
someRepo
  .loadSomething()
  .match(
    (failure) => ErrorState(failure.message),
    (success) => SuccessState(success),
  )
  .map(emit)
  .run();

// À ne pas faire
someRepo
  .loadSomething()
  .match(
    (failure) => emit(ErrorState(failure.message)),
    (success) => emit(SuccessState(success)),
  )
  .run();
```

## Style de code

- États immuables.
- Types somme plutôt que types produit : `sealed class` plutôt qu'`enum`.
- Jamais de `default` dans un `switch` sur une `sealed class`, pour garder l'exhaustivité.
- Expressions plutôt qu'instructions ; ternaire plutôt que `if`/`else`.
- **Aucun commentaire** a part les TODO dans le code créé ou modifié : le code doit se suffire à lui-même.

## Git

- Ne jamais commit, ni proposer de commit : l'utilisateur commit lui-même (GitKraken).

## Spécification

- La spec fonctionnelle V1 est la référence : visibilité et secret des cadeaux garantis par les règles Firestore/Storage et les Cloud Functions, jamais seulement par l'interface.
- Charte : violet profond et abricot, Outfit pour les titres, Inter pour le texte, rayons via `AppRadius` uniquement, jamais de valeur en dur : `hero` 28 (cartes héros, feuilles du bas, barre de navigation), `card` 24 (cartes), `field` 14 (boutons, champs, boutons-icônes, filtres, vignettes et images dans une carte), `chip` 10 (pastilles et étiquettes non cliquables), `pill` seulement pour les barres de progression et les indicateurs. Boutons à coins arrondis (14), sans ombre, jamais en pilule : toujours passer par `AppButton` (`lib/core/theme/app_button.dart`) et ses factories (`primary`, `danger`, `tonal`, `outline`, `outlineAccent`, `outlineDanger`, `light`, `outlineLight`).

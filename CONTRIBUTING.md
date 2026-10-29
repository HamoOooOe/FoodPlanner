# Contributing to Food Planner

## Branches
- `main`: releases only. `develop`: integration branch. Both are protected (PR + review + green CI, no force-push).
- Work on `feature/<ID>-<slug>` branched from the latest `develop`, e.g. `feature/MI-03-themealdb-client`.

## Every task
1. Move the issue to In Progress and branch from `develop`.
2. Push on day one and open a **draft PR** titled `[ID] short title`. Push every working day.
3. Code against the contracts in `lib/domain/` and the fakes in `lib/data/fakes/`; do not wait for other people.
4. Write tests with the code. Run `dart format .`, `flutter analyze`, `flutter test`.
5. Mark the PR ready, add screenshots for UI. Buddy + Mohamed review within 24 h. CI must be green.
6. Squash-merge into `develop`, announce it if it is a handoff, move the issue to Done.

Reviewer buddies: Abd Alrahman <-> Mina, Youssef <-> Amr. Mohamed reviews everything.

## Commits
Conventional Commits: `feat(auth): ...`, `fix(favorites): ...`, `test:`, `docs:`, `chore:`, `refactor:`.

## Architecture rules
See [AGENTS.md](AGENTS.md) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md). In short: screens talk only to Notifiers; repositories are injected via Riverpod providers in `lib/core/di/providers.dart`; `lib/domain/` is pure Dart.

## Shared files
| File | Rule |
|---|---|
| `pubspec.yaml` | Add a package in a tiny PR of its own and merge the same day; everyone then pulls `develop`. |
| `lib/core/router/` | Mohamed owns it. Swap only the placeholder of your own route. |
| `lib/core/di/providers.dart` | Replace only the provider of the repository you own, when the real one is ready. |
| `lib/domain/**` | Change only through a `contract-change` issue; Mohamed edits. |
| `lib/data/local/**` | Mina only. Ask her for a column or table. |
| `lib/core/theme/**` | Mohamed. Tokens only. |
| `lib/core/widgets/**` | Youssef (UI kit). Ask for a new widget or variant. |

## Secrets
Never commit keystores, passwords or API keys. `google-services.json` and `key.properties` stay out of Git unless the team agrees otherwise.

# Contributing to ArthaLearn

These are the org-wide defaults. A repo's own `CONTRIBUTING.md` adds to them and wins where they differ.

## Branches
- `main` is always releasable. Never push to it directly; every change goes through a pull request.
- Branch names: `<type>/<short-topic>`, e.g. `feat/lesson-done-panel`, `fix/pricing-cls`, `chore/deps`, `docs/runbook-rollback`.
- Releases: `release/vX.Y.Z`. Hotfixes: `hotfix/<topic>`, cut from the live tag.

## Commits: Conventional Commits
`type(scope): summary`, in the imperative, under ~72 characters.

Types: `feat`, `fix`, `perf`, `refactor`, `chore`, `docs`, `test`, `build`, `ci`. A breaking change adds `!` (`feat(api)!: …`) and a `BREAKING CHANGE:` footer.

## Pull requests
- One concern per PR; keep it small enough to review in one sitting.
- Title in Conventional Commits form; it becomes the squash commit.
- Fill in the template: summary, linked issue (`Closes #N`), test plan, migrations and flags.
- CI green and one approving review before merge. Prefer **squash merge** for feature branches; delete the branch after merge.
- Move the linked issue on the project board: In Progress → In Review (PR open) → Done (merged).

## Issues and the board
- Every task is an issue on the org project board, with labels (`bug`, `enhancement`, `chore`, `area:*`), a milestone for the release it ships in, and the board fields Status, Release, Priority, Area and Work type.
- `founder-decision` marks anything waiting on a product or business call.

## Releases
SemVer tags `vX.Y.Z` (pre-releases `vX.Y.Z-rc.N`). Each release gets a release-checklist issue, a CHANGELOG entry (Keep a Changelog) and a GitHub Release with user-facing changes, fixes, migrations, flags, known issues and rollback points. Deploys happen only with the owner's go. Detailed steps live in the team's private engineering handbook.

## Never
- Commit secrets, `.env` files, keys or personal data. Use the secret manager.
- Force-push to `main` or a release branch, or rewrite published history.
- Make a repository public. Only this `.github` repo is public, by design.

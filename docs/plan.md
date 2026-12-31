# Build plan

## Current stage
Stage 2. Stage 1 is done: README, `SECURITY.md`, the Gitleaks commit check, the GitHub secret scan and Dependabot are in place, the repo is public, and `main` is protected. No app code yet.

## Stack
Next.js with TypeScript, PostgreSQL, Drizzle, Docker and GitHub Actions. On AWS: Lambda, CloudFront, Aurora PostgreSQL Serverless, Cognito, private S3 and SES, all set up with Terraform.

On a laptop, Docker runs the database, a stand-in login, file storage and a fake inbox. That is free and needs no AWS account. Check for current security releases of Next.js before installing it: this plan was written when 16.5.2 was the newest fixed version.

## Stages
1. **Safety setup:** README, `SECURITY.md`, a key scan before each commit, and automatic checks on GitHub. Then the repo becomes public with `main` protected.
2. **Practice:** The owner changes one README sentence on a branch and merges it.
3. **Empty app:** A page that opens, and the database running in Docker. Fill in Commands in `CLAUDE.md`.
4. **People and permissions:** Sample people, stand-in login, account switcher, permission rules and their tests.
5. **First full loop:** A nonprofit signs up and is approved, posts a shift, a student signs up and logs hours, the nonprofit approves them, and the club sees the progress.
6. **Test site on AWS:** Terraform, real login, file storage, email and automatic deploys.
7. **Rest of version one:** Projects, chat with reporting, club rules, internal hours, reports, the printed record and the full Scout admin side.
8. **Launch checks:** Everything in the list at the end of `docs/security.md`, a privacy policy, backups and alerts.
9. **Pilot:** One club and a few reviewed nonprofits. The database moves to a private network first.
10. **After the pilot starts:** Public pages, leaderboard and badges.

Each stage is several small branches. From stage 6, merging to `main` updates the private test site. The live site changes only when the owner approves a release.

## Planned folders
`src/app/` pages, `src/components/` shared parts, `src/server/` permission checks and all data access, `src/db/` tables and migrations, `tests/`, `infra/` Terraform, `docs/`.

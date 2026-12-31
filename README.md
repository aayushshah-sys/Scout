# Scout

Scout matches volunteers with nonprofits and keeps a verified record of volunteer hours for school clubs.

- Students find shifts and projects, log their hours and send approved hours to their clubs.
- Nonprofits are reviewed by hand, post opportunities and approve hours.
- Clubs set hour goals and rules, and track their members' progress.

Many users are minors, so safety comes first. See [docs/security.md](docs/security.md).

## Status
Early. No app yet. The build plan and current stage are in [docs/plan.md](docs/plan.md).

## Docs
- [docs/product.md](docs/product.md): what each kind of user can do, and the rules
- [docs/security.md](docs/security.md): rules every feature must pass
- [docs/plan.md](docs/plan.md): tech stack and build order
- [docs/lessons.md](docs/lessons.md): past mistakes and what to do instead

## How changes are made
Every change happens on its own branch and reaches `main` through a pull request that the owner reviews and merges. Nobody commits to `main` directly.

## Set up on a new computer
1. Install [Gitleaks](https://github.com/gitleaks/gitleaks/releases). It stops a commit that contains something that looks like a password or key.
2. In this folder, turn on the project's commit check:

       git config core.hooksPath .githooks

## Reporting a security problem
Please don't open a public issue. See [SECURITY.md](SECURITY.md).

## Sample data
Every person, school and number in this repo is made up.

# Scout

[![Checks](https://github.com/aayushshah-sys/Scout/actions/workflows/checks.yml/badge.svg)](https://github.com/aayushshah-sys/Scout/actions/workflows/checks.yml)

Scout matches volunteers with nonprofits and keeps a verified record of volunteer hours for school clubs, and later for companies.

## Why Scout exists
Many high school students need volunteer hours for service clubs, honor societies and graduation. Today those hours usually live on paper logs and signature sheets:

- **Students** have trouble finding opportunities that welcome teenagers, and lose track of forms.
- **Club advisers** chase signatures, retype hours into spreadsheets, and can't easily tell real hours from made-up ones.
- **Nonprofits** have trouble finding regular volunteers, especially for tasks that need specific skills.

Scout puts all three in one place. Students find shifts and projects, nonprofits approve hours right after the work is done, and clubs see each member's progress against their own rules. The record a student ends up with is one that a club, a college or an employer can trust.

## How it works
- **Volunteers** browse opportunities, sign up, log their hours, and choose which approved hours to send to each of their clubs. They can also list their skills on their profile.
- **Nonprofits** are reviewed by hand before they appear. They post opportunities and approve hours. They can also create projects that ask for specific skills, for example accounting help.
- **Clubs** set hour goals and rules for which hours count, approve their own internal hours, and export reports.

## Built for students' safety
Many Scout users are minors, so privacy comes first:

- No ads, and student data is never sold.
- Scout never asks for a home address, an ID number or health information, and never stores a minor's exact location.
- Minors' profiles start private. Nonprofits see a volunteer's first name, never their last name or birth date.
- Every request is checked on the server, and the database checks it a second time.

The full rules are in [docs/security.md](docs/security.md).

## Retention
- Volunteer hours are tracked with milestones.
- Badges are given for each new nonprofit, exemplary work and consistent volunteering.
- ZIP codes and clubs have optional leaderboards for volunteer hours.

## Tech
Next.js and TypeScript, PostgreSQL with Drizzle, and Docker for local development. It will be hosted on AWS (Lambda, Aurora, Cognito, S3, SES), set up with Terraform. Automatic checks run on GitHub Actions.

## Status
Early: the app opens to a single starter page, and the features come next. The build plan and current stage are in [docs/plan.md](docs/plan.md).

## Docs
- [docs/product.md](docs/product.md): what each kind of user can do, and the rules
- [docs/security.md](docs/security.md): rules every feature must pass
- [docs/plan.md](docs/plan.md): tech stack and build order
- [docs/lessons.md](docs/lessons.md): past mistakes and what to do instead

## How changes are made
Every change happens on its own branch and reaches `main` through a pull request that the owner reviews and merges. Small updates to process notes are the only exception.

Scout is built with the help of Claude Code, an AI coding assistant. [CLAUDE.md](CLAUDE.md) and the [.claude](.claude) folder hold the rules it follows in this project.

## Set up on a new computer
1. Install [Gitleaks](https://github.com/gitleaks/gitleaks/releases). It stops a commit that contains something that looks like a password or key.
2. In this folder, turn on the project's commit check:

       git config core.hooksPath .githooks

3. Install [Node.js](https://nodejs.org) 24 and [Docker Desktop](https://www.docker.com/products/docker-desktop/), and open Docker Desktop.
4. Copy `.env.example` to a new file named `.env`.
5. Install the packages, start the database, then start the app:

       npm ci
       docker compose up -d --wait
       npm run dev

6. Open http://localhost:3000.

## Reporting a security problem
Please don't open a public issue. See [SECURITY.md](SECURITY.md).

## Sample data
Every person, school and number in this repo is made up.

## License
Copyright © 2026 Aayush Shah. All rights reserved. The code is public to read, but it is not licensed for reuse.

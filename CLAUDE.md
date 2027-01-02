# Scout

Scout matches volunteers with nonprofits and keeps a verified record of volunteer hours for school clubs. Many users are minors. The repo is private until the end of stage 1, then public, so write everything as if it is already public.

Before planning a feature, read the parts of these that apply:
- `docs/product.md`: what each kind of user can do, and the rules
- `docs/security.md`: rules every feature must pass
- `docs/plan.md`: tech stack, build order and the current stage
- `docs/lessons.md`: past mistakes and what to do instead
- `docs/design/mockup.html`: the clickable mockup's source, for look and layout. Its names and numbers are samples. If it disagrees with `docs/product.md`, `docs/product.md` wins.

## How we work
- Build one small feature at a time, on its own branch such as `feature/cancel-shift`.
- Small updates to process files may go straight to `main` after my review: `docs/lessons.md`, "Current stage" in `docs/plan.md`, `CLAUDE.md` and files in `.claude/`. Everything else, including `README.md` and `docs/product.md`, goes on a branch with a pull request.
- The owner tries every branch and merges the pull request on GitHub. Never merge for them.
- After each small piece passes its checks, stop. The owner reviews it with `git status` and `git diff` and gives the commit message. Never stage, commit or push before that. No filler commits.
- Commits and pull requests carry no Claude attribution: no co-author line, footer or session link.
- Ask before adding a package, and confirm on the npm registry that it exists and is maintained.
- When a product decision is made in a session, update `docs/product.md` in the same branch.
- When something goes wrong and could happen again, or I correct the same thing twice, add it to `docs/lessons.md`.
- When a stage or feature is finished, update "Current stage" in `docs/plan.md`.

## Status notes
`STATUS.local.md` is how the next session knows where we are, because I may type `/clear` at any time. It is private to this folder and loads by itself when a session starts.
- Update it when a plan is approved, a step is finished, a helper agent starts or finishes, or we get stuck. Don't wait until the end.
- Rewrite it each time, under 30 lines: feature and branch, approved plan with done steps marked, what is happening now, helper agents running and what each is doing, what you are waiting on me for, next step.
- After a `/clear`, tell me in two sentences where we are. Check that helpers in the notes are really still running before relying on them.
- Only edit the notes in your own folder. Lasting decisions go in `docs/`, not here.

## Never in this repo
- Real people, schools, hours, photos or emails. Use made-up people in tests and samples.
- Keys, passwords or `.env` files. New setting names go in `.env.example` with fake values.
- Descriptions of security problems that are not fixed yet.

## Commands
- Install packages exactly as locked: `npm ci`
- Start the database (Docker Desktop must be open): `docker compose up -d --wait`
- Stop the database and keep its data: `docker compose down`
- Run the app at http://localhost:3000: `npm run dev`
- Run all tests: `npm test`
- Run one test file: `npm test -- tests/home.test.tsx`
- Check types: `npm run typecheck`
- Lint: `npm run lint`
- Build the live version: `npm run build`

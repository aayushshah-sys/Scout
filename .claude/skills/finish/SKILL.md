---
name: finish
description: Check the current Scout branch and open its pull request, after I have tried the feature.
disable-model-invocation: true
---
1. Confirm we are on a feature branch and everything is committed. If we are on `main`, stop.
2. Run every check listed under Commands in `CLAUDE.md`. If one fails, fix the cause. Never skip or weaken a test.
3. Have the `permission-reviewer` agent review the branch. Fix real problems, and rerun the checks if anything changed.
4. Look through the full diff against `main` for keys, real names and real emails.
5. If something went wrong while building this that could happen again, add it to `docs/lessons.md`. Stop so I can review it and give you the commit message.
6. Push the branch and open a pull request: what changed for users, how to try it, and which checks passed.
7. Explain in plain words how the feature works and what the reviewer found. I merge it on GitHub.
8. Update `STATUS.local.md`: the pull request link, that it is waiting for me to merge, and what comes next.

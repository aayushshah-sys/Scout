---
name: feature
description: Plan and build one Scout feature on its own branch, starting with an interview and permission tests.
argument-hint: "[what the feature should do]"
disable-model-invocation: true
---
Build this feature: $ARGUMENTS

1. Check that the working tree is clean. If there is unsaved work, stop and ask. If this folder is a separate worktree already on a new branch for this feature, stay on that branch. Otherwise switch to `main`, pull, and create `feature/<short-name>`.
2. Read `docs/lessons.md` and the parts of `docs/product.md` and `docs/security.md` that apply. Ask me about anything they leave open that changes what a user sees or who can see data.
3. Show me a short plan: what each kind of user will be able to do, who must be refused, what changes in the database, and how we will know it works. Wait for my yes before writing code, then save the plan in `STATUS.local.md`.
4. Write the tests first, including one for each person who must be refused. Run them and confirm they fail for the right reason.
5. Build the smallest version that passes. After each finished piece, stop: I review it with `git status` and `git diff` and give you the commit message. Don't stage, commit or push before that.
6. Run the feature in the browser yourself and compare it with the mockup, including at phone width.
7. Tell me what you ran and what it printed, then give me numbered steps to try it. Don't open a pull request yet.

# DEVOPS.md

How changes to Fitness tracker reach `main`. Claude follows this file. Having it at the root also turns on the git-guard hook here, which blocks pushes to `main`, force-pushes and `--no-verify`.

The full process and its master copy live in Agent Hub (`jmysterio/agent-hub`): `devops/template/DEVOPS.md`. This file only says how this repo uses it.

## Same rules as every app

Branches, pull requests and merges follow the template's **Branches** and **Releases and deploys** sections. In short:

- Release branches are cut to order by the release manager (Agent Hub `agents/release-manager.md`), from `main`, when work needs one: `release/YYYY-MM-DD`.
- Small fixes and tweaks go straight onto the release branch.
- A feature I discuss with Claude, and each parallel agent's work, gets its own `feature/<name>` branch off the release branch, with a pull request into it.
- Claude merges a feature pull request into the release branch only when I ask. The release pull request into `main` is always mine to review and merge.
- Merge commits only. Never squash unless I say so for that pull request.
- Never push to `main`, force-push, or use `--no-verify`.

If this summary and the template disagree, the template wins; fix this summary.

## Features

- New features start as a user story with the solution architect (Agent Hub `agents/solution-architect.md`): my intent, then a Gherkin story and a test script, then my yes. Nothing gets built before that yes.
- Stories live in this repo: `docs/requirements/features/<short-name>.feature`, listed in `docs/requirements/stories.md`. `/start-feature` builds an approved one from there.
- Small fixes, tweaks and plan edits skip the story.

## What's different here

- No app yet, so no CI checks, `/deploy`, `ARCHITECTURE.md` or `scripts/`. A merge into `main` is the release.
- No release gate here: it needs CI to judge a pull request. Feature pull requests into the release branch are merged by hand until this repo has CI.
- When this becomes an app, run `/adopt-devops` to add the rest of the baseline (CI, git hooks, deploy script, `ARCHITECTURE.md`).
- Ask me before adding `.github/` workflows, git hooks, or changing this file, as the template's sensitive list says.

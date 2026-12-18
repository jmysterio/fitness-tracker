# DEVOPS.md

How changes to Fitness tracker reach `main`. Having this file at the root keeps the git-guard hook on here, which blocks pushes to `main`, force-pushes and `--no-verify`.

This repo follows Agent Hub (`jmysterio/agent-hub`); `AGENT-HUB.md` names the version it uses. Branches, features, releases and deploys: Agent Hub's `devops/template/DEVOPS.md`. Stories and agents: Agent Hub's `AGILE-PROCESS.md`. Only this repo's own rules are below; anything else goes into Agent Hub, not here.

## What's different here

- No app yet, so no CI checks, `/deploy`, `ARCHITECTURE.md` or `scripts/`. A merge into `main` is the release.
- No release gate here: it needs CI to judge a pull request. Feature pull requests into the release branch are merged by hand until this repo has CI.
- When this becomes an app, run `/adopt-devops` to add the rest of the baseline (CI, git hooks, deploy script, `ARCHITECTURE.md`).
- Ask me before adding `.github/` workflows, git hooks, or changing this file, as the template's sensitive list says.

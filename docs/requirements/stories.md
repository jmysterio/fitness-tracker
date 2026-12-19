# Stories: fitness-tracker

The solution architect (Agent Hub `agents/solution-architect.md`) adds a row for each story. Status: Backlog, Ready to build, In progress, Review ready, Done.

Epic **Voice trainer v1**: I talk to the trainer through Claude Duet on my phone. It tells me today's workout, I say each set as I finish it, it saves the set to my Google Sheet (a Plan tab and a Log tab, one row per set: date, workout, exercise, weight, reps), then it tells me the next exercise and what I did on it last time. Build order: the rows below, top to bottom.

Answered (2026-12-14):
1. Stopping partway: the workout ends when I say "my workout is done". Any exercise I didn't do gets one row on the Log tab with weight and reps left empty, which means not done. The next session starts the next workout.
2. No set count and nothing timed. The trainer moves on only when I say I'm done with an exercise.
3. Fixing a misheard set: as it saves each set, the trainer shows me the exact row it's writing. When the workout ends it shows a summary of every row, and I ask for corrections then.

| Story | Epic | File | Status | Updated |
|---|---|---|---|---|
| Today's workout | Voice trainer v1 | docs/requirements/features/todays-workout.feature | Backlog | 2026-12-14 |
| Log a set by voice | Voice trainer v1 | docs/requirements/features/log-a-set-by-voice.feature | Backlog | 2026-12-14 |
| Next exercise with last time's numbers | Voice trainer v1 | docs/requirements/features/next-exercise-reminder.feature | Backlog | 2026-12-14 |
| Workout screen | Voice trainer v1 | docs/requirements/features/workout-screen.feature | Backlog | 2026-12-14 |
| Workout history | Voice trainer v1 | docs/requirements/features/workout-history.feature | Backlog | 2026-12-14 |
| Story file check | none | docs/requirements/features/story-file-check.feature | Ready to build | 2026-12-19 |

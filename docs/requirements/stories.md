# Stories: fitness-tracker

The solution architect (Agent Hub `agents/solution-architect.md`) adds a row for each story. Status: Draft, Ready to build, Building, Done.

Epic **Voice trainer v1**: I talk to the trainer through Claude Duet on my phone. It tells me today's workout, I say each set as I finish it, it saves the set to my Google Sheet (a Plan tab and a Log tab, one row per set: date, workout, exercise, weight, reps), then it tells me the next exercise and what I did on it last time. Build order: the rows below, top to bottom.

Open questions (asked one at a time):
1. If I stop partway through a workout, does the next session start the next workout, or finish the lifts I missed?
2. Should the Plan tab have a set count per exercise, so the trainer moves on by itself?
3. If the trainer mishears a set, how do I fix it?

| Story | Epic | File | Status | Updated |
|---|---|---|---|---|
| Today's workout | Voice trainer v1 | docs/requirements/features/todays-workout.feature | Draft | 2026-12-14 |
| Log a set by voice | Voice trainer v1 | docs/requirements/features/log-a-set-by-voice.feature | Draft | 2026-12-14 |
| Next exercise with last time's numbers | Voice trainer v1 | docs/requirements/features/next-exercise-reminder.feature | Draft | 2026-12-14 |

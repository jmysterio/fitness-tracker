# Status: draft
# Epic: Voice trainer v1
# Out of scope: graphs and progress over time (a later story), logging or editing sets by tapping (voice is the main input; the screen is secondary), timers per exercise or set
# Sensitive (DEVOPS.md list): reads my workout Google Sheet through the Google Sheets connector (connector access to personal data)
# Branch: feature/workout-screen off the open release branch (fitness-tracker DEVOPS.md)
# Definition of done: see "Definition of done" in Agent Hub agents/solution-architect.md. Until fitness-tracker adopts the app baseline (its DEVOPS.md), there is no CI or /deploy, so the CI and deploy lines are skipped.
# Look: a medium background (not dark, not light), high contrast and big text I can read from a few feet away. Works held upright or sideways.

Feature: Workout screen
  As the person lifting, with my phone mostly set down
  I want an easy-to-read screen I can glance at, mostly during cardio
  So that I can see where I am in today's workout without talking to the trainer

  Scenario: Today's checklist at a glance
    Given today's workout is "Chest and arms" with "Bench press", "Dumbbell curls" and "Tricep pushdowns"
    And I've finished "Bench press" and I'm on "Dumbbell curls"
    When I look at the workout screen
    Then "Bench press" shows a ticked checkbox
    And "Dumbbell curls" shows a spinning icon as the current exercise
    And "Tricep pushdowns" shows an empty checkbox

  Scenario: Finished exercises show what I did
    Given I logged "Bench press" as 200 pounds for 8, 200 pounds for 8 and 190 pounds for 6
    When I look at the workout screen
    Then beside "Bench press" it shows each set's weight and reps: "200 × 8, 200 × 8, 190 × 6"

  Scenario: The screen follows my voice
    Given the workout screen is open and I'm on "Bench press"
    When I log a set by voice
    Then the set appears on the screen without me touching the phone
    And when I say "Done with bench press", its box is ticked and the spinner moves to the next exercise

  Scenario: Readable upright or sideways
    Given today's workout has 6 exercises
    When I turn the phone from upright to sideways
    Then the whole checklist still fits without scrolling sideways
    And the text stays big enough to read from a few feet away

  Scenario: Summary when I end the workout
    Given I did "Bench press" and "Dumbbell curls" and skipped "Tricep pushdowns"
    When I say "My workout is done"
    Then the screen shows the total time from my first set to "done"
    And it shows 2 exercises completed and 1 skipped
    And it lists each exercise with the weight and reps of every set
    And it numbers every set, so I can ask the trainer to fix one by its number

  Scenario: Days I worked out
    Given I logged workouts on Monday and Wednesday this week
    When I open the history page
    Then it lists those days, newest first, with each day's workout name

  Scenario: One day's exercises
    Given the history page lists Wednesday
    When I tap Wednesday
    Then it lists the exercises I did that day, each with the weight and reps of every set
    And exercises I skipped that day are marked not done

# Test script
# 1. Today's checklist at a glance: automated test of that name (sample Plan and Log data).
#    Phone check: mid-workout, open the screen -> expect ticks for done, a spinner on the current exercise, empty boxes for the rest.
# 2. Finished exercises show what I did: automated test of that name. Phone check: finish an exercise -> expect each set's weight and reps beside it.
# 3. The screen follows my voice: automated test of that name. Phone check: leave the screen open, log a set by voice -> expect it to appear without a tap.
# 4. Readable upright or sideways: automated test of that name at 393 px upright and sideways.
#    Phone check: prop the phone a few feet away, both ways round -> expect to read every exercise name.
# 5. Summary when I end the workout: automated test of that name. Phone check: skip one exercise, say "My workout is done" -> expect total time, completed versus skipped, and numbered sets with weight and reps.
# 6. Days I worked out: automated test of that name. Manual: with test data on two days, open history -> expect both days, newest first.
# 7. One day's exercises: automated test of that name. Manual: tap a day -> expect its exercises with sets, skipped ones marked not done.

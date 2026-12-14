# Status: draft
# Epic: Voice trainer v1
# Out of scope: deleting a logged set by voice, fixing a set before the end-of-workout summary, cardio and stretching, bodyweight exercises with no weight
# Sensitive (DEVOPS.md list): stores new personal data (my lifts) in my Google Sheet through the Google Sheets connector (connector write access)
# Branch: feature/log-a-set-by-voice off the open release branch (fitness-tracker DEVOPS.md)
# Definition of done: see "Definition of done" in Agent Hub agents/solution-architect.md. Until fitness-tracker adopts the app baseline (its DEVOPS.md), there is no CI or /deploy, so the CI and deploy lines are skipped.

Feature: Log a set by voice
  As the person lifting at the gym
  I want to say what I just did and have the trainer save it
  So that my log stays current without typing between sets

  Scenario: Log a set I just did
    Given today's workout is "Chest and arms" and I'm on "Bench press"
    When I say "Bench press, 200 pounds, 8 reps"
    Then a new row on the Log tab shows today's date, "Chest and arms", "Bench press", 200 and 8
    And the trainer shows me that row as written: date, workout, exercise, weight and reps
    And the trainer says "Logged bench press: 200 pounds for 8 reps"

  Scenario: Each set gets its own row
    Given I'm on "Bench press"
    When I log three sets of "Bench press", one at a time
    Then the Log tab has three new rows for "Bench press", each with today's date and "Chest and arms"

  Scenario: Something is missing
    Given I'm on "Bench press"
    When I say "Bench press, 8 reps" without a weight
    Then the trainer asks me for the weight
    And no row is added to the Log tab until I answer

  Scenario: Summary at the end of the workout
    Given I logged 3 sets of "Bench press" and 3 sets of "Dumbbell curls" today
    When I say "My workout is done"
    Then the trainer shows a summary of today's rows on the Log tab, one line per set, numbered
    And it asks if anything needs fixing

  Scenario: Fix a misheard set from the summary
    Given the summary shows set 2 of "Bench press" as 290 pounds for 8 reps
    When I say "Bench press set 2 should be 190 for 8"
    Then that row on the Log tab changes to 190 and 8, and no new row is added
    And the trainer shows me the corrected row

# Test script
# 1. Log a set I just did: automated test of that name (test sheet).
#    Phone check: in Claude Duet, say a set -> expect the row shown on screen, the spoken confirmation, and the same row in the sheet.
# 2. Each set gets its own row: automated test of that name. Manual: log three sets -> expect three rows.
# 3. Something is missing: automated test of that name. Manual: leave out the weight -> expect a question and no new row.
# 4. Summary at the end of the workout: automated test of that name. Phone check: log a few sets, say "My workout is done" -> expect a numbered list matching the sheet.
# 5. Fix a misheard set from the summary: automated test of that name (test sheet).
#    Phone check: log a set with a wrong weight, end the workout, correct it -> expect the same row changed in the sheet and no extra row.

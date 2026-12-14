# Status: draft
# Epic: Voice trainer v1
# Out of scope: graphs and progress over time (a later story), editing past workouts from this page
# Sensitive (DEVOPS.md list): reads my workout Google Sheet through the Google Sheets connector (connector access to personal data)
# Branch: feature/workout-history off the open release branch (fitness-tracker DEVOPS.md)
# Definition of done: see "Definition of done" in Agent Hub agents/solution-architect.md. Until fitness-tracker adopts the app baseline (its DEVOPS.md), there is no CI or /deploy, so the CI and deploy lines are skipped.
# Look: same as workout-screen.feature (medium background, high contrast, big text).

Feature: Workout history
  As the person following my lifting plan
  I want a simple page of the days I worked out
  So that I can look back at what I did on any day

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
# 1. Days I worked out: automated test of that name. Manual: with test data on two days, open history -> expect both days, newest first.
# 2. One day's exercises: automated test of that name. Manual: tap a day -> expect its exercises with sets, skipped ones marked not done.

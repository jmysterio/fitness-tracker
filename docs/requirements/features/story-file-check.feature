# Status: approved 2026-12-19
# Epic: none
# Visual: no
# Out of scope: running the check in GitHub Actions (no CI here yet), checking what the scenarios say, fixing anything it finds
# Sensitive (DEVOPS.md list): none (a local script that only reads files in docs/requirements/; no CI, no dependencies)
# Branch: feature/story-file-check off the open release branch (fitness-tracker DEVOPS.md)
# Files: tests/story-file-check.sh, tests/story-file-check.test.sh, docs/requirements/README.md
# From: Boss's ask for a small test story to run Agent Hub's process in Fitness Tracker, 2026-12-19
# Why: a story row that points at a missing file, or a story with no status line, would quietly drop out of the build line.
# Definition of done: see "Definition of done" in Agent Hub agents/solution-architect.md. Until fitness-tracker adopts the app baseline (its DEVOPS.md), there is no CI or /deploy, so the CI and deploy lines are skipped.

Feature: Story file check
  As the owner of this repo's story list
  I want one command that checks every story row points at a real story file with a status line
  So that a broken row or file is caught before Jesse or Dan reads the list

  Scenario: Every story row points at a story file with a status line
    Given every row in docs/requirements/stories.md names a file that exists
    And each of those files starts with a "# Status:" line
    When I run tests/story-file-check.sh
    Then it prints how many stories it checked
    And it exits with success

  Scenario: A story row points at a missing file
    Given a row in the story list names a file that doesn't exist
    When I run tests/story-file-check.sh
    Then it prints the name of the missing file
    And it exits with failure

  Scenario: A story file has no status line
    Given a story file's first line is not a "# Status:" line
    When I run tests/story-file-check.sh
    Then it prints the name of that file
    And it exits with failure

# Test script
# 1. Every story row points at a story file with a status line: automated test "Every story row points at a story file with a status line" in tests/story-file-check.test.sh, and a run on the real story list -> expect a count and exit 0
# 2. A story row points at a missing file: automated test "A story row points at a missing file" -> expect the file name and a non-zero exit
# 3. A story file has no status line: automated test "A story file has no status line" -> expect the file name and a non-zero exit

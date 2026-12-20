---
name: verify
description: Check that a change really works before calling it done. Use when the user types /verify, asks "does it work", "test it" or "check it", and on your own before you report a task as finished. Runs the project's check script, then exercises the changed behaviour the way a user would, and reports evidence.
---

# /verify: prove the change works

Passing unit tests is not the goal. The goal is that the thing the user asked for works when someone uses it. Answer in the user's language.

## 1. Run the checks

`bash scripts/check.sh`

It runs every automated check the project has. If it fails, fix the cause and run it again. Do not change a check, a test or the script to get it green. If a check is wrong, say so and let the owner decide.

If the script still says no checks are configured, tell the user in one line and continue with step 2.

## 2. Use the change

Start the app with the commands from `CLAUDE.md` and exercise what you changed, from the outside:

- A user interface: open it, click through the changed flow, take a screenshot.
- An API or a CLI: call it with a real input and read the real output.
- A script or a job: run it on sample data and look at the result.
- A migration or a refactor: compare the output before and after on the same input.

Try one input that should fail and confirm it fails the way it should.

<!-- Project specific, filled in at kickoff:
- How to start the app:
- How to seed test data:
- Where the test account or sample data is:
-->

## 3. Report

- What you ran, with the exact commands
- What you saw (output, screenshot path, status code)
- What you could not verify, and why

"Could not run it" is a valid result. "It should work" is not.

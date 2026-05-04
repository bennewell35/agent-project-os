# Verification SOP

## Purpose

Prevent tickets from moving to review or done without evidence.

## Required Checks

- Run `./scripts/validate.sh`.
- Run the smallest relevant test suite.
- Capture manual QA notes if the work is UI or workflow related.
- Confirm no unrelated files changed.
- Document residual risk in the ticket.

## Review Evidence

Every ticket moved to review should include:

- Commands run
- Manual checks performed
- Expected result
- Actual result
- Remaining gaps, if any

## Failure Rule

If validation fails, the ticket stays in its current state.

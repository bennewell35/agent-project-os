# Incident Response SOP

## Purpose

Provide a safe path when production or customer-impacting behavior breaks.

## Steps

1. Stop unrelated work.
2. Capture impact, environment, timestamps, and affected users.
3. Identify recent deploys or config changes.
4. Reproduce with the smallest safe path.
5. Apply the smallest reversible fix.
6. Verify recovery.
7. Write a short retro and create follow-up tickets.

## Do Not

- Combine incident fixes with feature work.
- Rewrite logs.
- Delete evidence.
- Push broad refactors during mitigation.

# Runbook

## Rollback
Redeploy the previous image digest (kept in the last release record).
Database: no action needed if the release followed expand-and-contract;
the old code works against the expanded schema.

## Break-glass (CI platform down, production fix needed)
1. Named approvers only; a second person must be on the call.
2. Deploy the pre-built, already-scanned artifact by digest — never a
   laptop build.
3. Log every command; write the release record by hand if needed.
4. Review within one business day; rotate any credential touched.

## Secret committed to Git
1. Revoke and rotate first. Deleting the line does not un-expose it.
2. Check access logs for use since the commit time.
3. Purge history if required; record the incident.
4. Confirm secret scanning runs pre-push and in CI.

## Flaky pipeline
Track flaky-test rate weekly. Quarantine with an owner and a fix date;
never let "re-run until green" become the release process.

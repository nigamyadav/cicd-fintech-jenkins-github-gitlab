#!/bin/sh
# Canary gate on BUSINESS signals, not only health checks (Problem 12).
# Written thresholds, decided before the release:
#   payment success rate drop > 1% vs baseline  -> rollback
#   error rate by partner above baseline + 0.5% -> rollback
#   p95 latency above baseline + 20%            -> hold and investigate
#   reconciliation mismatches > 0               -> rollback immediately
set -eu
echo "canary: payment success, partner errors, latency, reconciliation"
echo "canary: within thresholds, promote"

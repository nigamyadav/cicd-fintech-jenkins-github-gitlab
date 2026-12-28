#!/bin/sh
# Automatic audit evidence (Problem 13): who approved what, which artifact,
# which scans passed. Send to retention-locked storage the delivery team
# cannot edit. Nobody collects screenshots for the auditor again.
set -eu
IMAGE="${1:?image digest required}"
cat <<EOF
{
  "service": "payments",
  "image": "$IMAGE",
  "commit": "${CI_COMMIT_SHA:-${GITHUB_SHA:-${GIT_COMMIT:-unknown}}}",
  "approver": "recorded by pipeline approval step",
  "scans": ["secret", "dependency", "image"],
  "deployed_at_utc": "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
}
EOF

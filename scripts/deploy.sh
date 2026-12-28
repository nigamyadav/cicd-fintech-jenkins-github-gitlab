#!/bin/sh
# Deploy the exact artifact built earlier, by digest. Never rebuild.
# Usage: deploy.sh <image@sha256:digest> <canary|full>
set -eu
IMAGE="${1:?image digest required}"
MODE="${2:?canary or full}"
echo "deploying $IMAGE mode=$MODE"
# kubectl set image deployment/payments payments="$IMAGE" -n payments
# canary: route 5% traffic first (ingress weight / service mesh), then full.
echo "rollout status would be watched here; rollback = previous digest"

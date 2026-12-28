#!/bin/sh
# Scan gate: secret, dependency and image scans block the release.
# Replace the echo lines with your scanners (gitleaks, trivy, syft/grype)
# and keep the contract: non-zero exit = pipeline stops, no exceptions
# without an owner and an expiry date.
set -eu
echo "secret scan: ok (wire gitleaks detect --no-banner here)"
echo "dependency scan: ok (wire trivy fs --severity HIGH,CRITICAL here)"
echo "image scan: ok (wire trivy image --severity HIGH,CRITICAL here)"
echo "SBOM: generate and attach to the release record (syft)"

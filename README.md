# CI/CD in Fintech: Jenkins, GitHub Actions and GitLab Runner

Companion project for the advanced eBook **CI/CD in Fintech** by Nigam Yadav.
One small payments service, three production-grade pipelines. Same logic,
same controls, three tools — so you can compare Jenkins, GitHub Actions and
GitLab CI on equal terms.

## What this project proves

- Build once, promote the same artifact by digest. Never rebuild for production.
- Production needs approval from someone other than the author.
- Cloud access uses short-lived OIDC credentials, never long-lived keys.
- Scans (secret, dependency, image) block the release by policy.
- Database changes use expand-and-contract, so rollback stays possible.
- Payments are idempotent: a retry can never charge twice.
- Every release writes an audit record automatically.
- Canary first, watch business signals, roll back on a written threshold.

## Layout

```
app/                  payments service (Python standard library only)
tests/                unit tests, including the idempotency proof
db/migrations/        expand-and-contract migration example
scripts/              release record, canary check, smoke test
k8s/                  Deployment, Service, canary analysis notes
Jenkinsfile           Jenkins declarative pipeline
.github/workflows/    GitHub Actions CI + protected production deploy
.gitlab-ci.yml        GitLab CI with protected runner tags
docs/                 architecture, runbook, interview questions
```

## Run it locally

```bash
python3 -m unittest discover -s tests -v
python3 app/payments.py        # serves on http://localhost:8080
curl -X POST localhost:8080/pay -H 'Idempotency-Key: demo-1' \
  -d '{"amount": 500, "currency": "INR"}'
# Send the exact same request again: same payment id, no double charge.
```

## The three pipelines

| Control | Jenkins | GitHub Actions | GitLab CI |
|---|---|---|---|
| Approval | `input` step, submitter group | `environment: production` reviewers | protected environment + manual job |
| Cloud auth | folder-scoped credential / OIDC | OIDC `id-token: write` | OIDC `id_tokens` |
| Runner isolation | ephemeral Kubernetes agents | hosted or ephemeral self-hosted | protected runner tags, k8s executor |
| Artifact | image digest promoted | image digest promoted | `$CI_REGISTRY_IMAGE:$CI_COMMIT_SHA` |
| Concurrency | `disableConcurrentBuilds` | `concurrency` group, no cancel | `resource_group: production` |

## Author

Nigam Yadav — Senior DevOps Engineer, 8+ years in fintech and insurance.
AWS, Kubernetes, CI/CD, Terraform, GitOps.

- LinkedIn: https://www.linkedin.com/in/nigam-yadav-a2b286146
- Instagram: https://www.instagram.com/nickk_cloud_devops/ (@nickk_cloud_devops)
- YouTube: https://www.youtube.com/@nigamyadav (Cloud With Nigam)
- GitHub: https://github.com/nigamyadav
- Website: https://nigam-yadav-devops.web.app

Follow on Instagram and subscribe on YouTube for one practical DevOps fix daily.
No prices are published here; for cloud migration consulting, message on
LinkedIn or Instagram.

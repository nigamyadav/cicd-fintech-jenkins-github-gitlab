# CI/CD in Fintech — Jenkins, GitHub Actions & GitLab CI

Advanced CI/CD for fintech, built around one problem: in payments, a green build is not enough. A bad deploy can duplicate a charge, break a migration, or ship an unscanned image. This project shows how to make every release provable, reversible, and boring — in the best way.

## What is included

Download and unzip `cicd-fintech-jenkins-github-gitlab.zip` to get the complete project with its original folder structure:

```text
.github/workflows/ci.yml   GitHub Actions pipeline
.gitlab-ci.yml             GitLab CI pipeline
Jenkinsfile                Jenkins pipeline
Dockerfile                 Container build
app/payments.py            Sample payments service
db/migrations/             001, 002, 003 migrations + README
docs/                      Architecture, interview notes, runbook
k8s/deployment.yaml        Kubernetes deployment
scripts/                   Canary, deploy, release, scan scripts
tests/                     Test suite
.gitignore / LICENSE / README.md
```

## Free ebook

`CI-CD-in-Fintech-Advanced-Nigam-Yadav.pdf` — a free 33-page ebook that walks through the thinking behind this project.

## Connect

- Instagram: https://www.instagram.com/nickk_cloud_devops
- YouTube (Cloud With Nigam): https://www.youtube.com/@nigamyadav
- LinkedIn: https://www.linkedin.com/in/nigam-yadav-a2b286146

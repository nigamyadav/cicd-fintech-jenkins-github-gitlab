# Architecture and control logic

```
commit -> PR review -> test -> scans -> build once -> sign + SBOM
       -> staging -> approval (not the author) -> canary 5%
       -> business-signal check -> full rollout -> release record
```

## Why each control exists

- **Segregation of duties** — one person cannot write, approve and release
  a change to a system that moves money.
- **Build once, promote by digest** — what was tested is what runs. A
  rebuild can silently pull a new dependency.
- **Short-lived credentials (OIDC)** — a leaked token expires in minutes;
  a leaked access key works until someone notices.
- **Isolated runners** — untrusted code never shares a machine or network
  with production credentials.
- **Expand-and-contract migrations** — schema and code roll back
  independently.
- **Idempotency keys** — retries are safe, so deploys and client retries
  cannot double-charge.
- **Canary on business signals** — health checks pass while a bank
  integration rejects every request. Payment success rate does not lie.
- **Automatic release record** — audit evidence is a by-product of the
  pipeline, not a screenshot hunt.

## Threat model in one paragraph

Assume a developer account is compromised, a third-party action is
hijacked, and a secret is committed by mistake — in the same quarter.
The pipeline must still make production change require a second human,
give the attacker no long-lived credential to steal, refuse untrusted
code on trusted runners, and leave evidence of everything that shipped.

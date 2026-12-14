# Week 11 Kickoff - Cybersecurity and Governance

## Business Problem
Harborlight Logistics needs reproducible security evidence
to support its upcoming customer contract renewal.

## Environment
- Ubuntu ARM64 virtual machine
- Single-node k3s cluster
- Web application and database
- Prometheus and Grafana monitoring

## Baseline Findings
- 16 security controls: 9 passed and 7 failed
- 63 HIGH and 0 CRITICAL Trivy findings
- 0 Gitleaks findings
- Checkov: 31 passed and 29 failed checks
- Lynis hardening index: 62
- 8 documented risks

## Remediation
Added ephemeral storage requests and limits to the
web deployment using a reusable Kubernetes patch.

The deployment rolled out successfully and the
application returned HTTP 200 OK.

Updated controls: 10 passed and 6 failed.

## Evidence Collection
Run from the repository root:

    ./capstone/cybersecurity-governance/collect-evidence.sh

The initial automated execution completed in 41 seconds
and generated timestamped security evidence.

## QA Verification

| Test | Expected | Actual |
|---|---|---|
| Kubernetes node | Ready | Pass |
| Application health | HTTP 200 | Pass |
| Prometheus query | Success | Pass |
| Default account reads secrets | Denied | Pass |
| Default account deletes deployments | Denied | Pass |
| Gitleaks scan | Zero findings | Pass |
| Evidence script runtime | Under 300 seconds | 41 seconds |
| Remediation rollout | Successful | Pass |

## Remaining Work
- Integrate the remediation patch into OpenTofu configuration
- Reduce container image vulnerabilities
- Configure repository protection
- Implement and verify network policies
- Address remaining security findings
- Complete final governance policies and runbook

Remaining risks will be evaluated through Week 14.

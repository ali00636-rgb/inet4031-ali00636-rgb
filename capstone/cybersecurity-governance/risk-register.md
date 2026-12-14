# Harborlight Logistics - Risk Register

## Purpose
Identify and track security risks affecting the statustracker
platform before the customer contract renewal.

## Risk Scoring
Likelihood: 1 (Rare) to 5 (Almost Certain)
Impact: 1 (Minimal) to 5 (Severe)
Risk Score = Likelihood x Impact

- Low: 1-4
- Medium: 5-9
- High: 10-16
- Critical: 17-25

## Risk Register

| ID | Risk | Baseline Evidence | Owner | Before (L x I = Score) | Mitigation Strategy | Projected After | Actual After |
|---|---|---|---|---|---|---|---|
| R-01 | Vulnerable container image | Trivy: 63 HIGH findings | Sam Whitfield | 4 x 5 = 20 | Update vulnerable packages and rebuild image | 2 x 5 = 10 | Pending |
| R-02 | Missing repository ruleset | GitHub: 0 rulesets | Sam Whitfield | 4 x 4 = 16 | Require pull requests and security checks | 1 x 4 = 4 | Pending |
| R-03 | Writable root filesystem | Kube-score finding | Sam Whitfield | 3 x 4 = 12 | Enable read-only root filesystem | 1 x 4 = 4 | Pending |
| R-04 | Missing storage limits | Kube-score finding | Sam Whitfield | 3 x 4 = 12 | Configure ephemeral storage limits | 1 x 4 = 4 | 2 x 4 = 8 (reassessed after verification) |
| R-05 | Missing database CPU limit | Kube-score finding | Sam Whitfield | 3 x 4 = 12 | Configure CPU requests and limits | 1 x 4 = 4 | Pending |
| R-06 | Unrestricted database network access | No NetworkPolicy in default namespace | Sam Whitfield | 4 x 5 = 20 | Implement and test db-clients NetworkPolicy | 1 x 5 = 5 | Pending |
| R-07 | Infrastructure misconfigurations | Checkov: 29 failed checks | Sam Whitfield | 4 x 4 = 16 | Review and remediate failed checks | 2 x 4 = 8 | Pending |
| R-08 | Host hardening weaknesses | Lynis: 62/100 and 37 suggestions | Marcus Reyes | 3 x 4 = 12 | Review and implement applicable hardening suggestions | 2 x 4 = 8 | Pending |

## Treatment Plan
All eight risks are assigned a mitigation treatment.
Elena Brandt will review the evidence and residual risks.
Any risk acceptance must be documented and approved.

## Remediation Status
The baseline findings were collected during Week 11.
Projected scores represent expected risk reduction.
Actual residual scores will be recorded after remediation
and repeat verification.

## Business Impact
Unresolved security weaknesses could affect platform
availability, customer data, audit readiness, and contract renewal.

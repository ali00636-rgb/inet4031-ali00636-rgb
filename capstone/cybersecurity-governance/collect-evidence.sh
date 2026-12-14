#!/usr/bin/env bash

set -uo pipefail
umask 077

START=$SECONDS
cd "$(git rev-parse --show-toplevel)" || exit 1

STAMP=$(date -u +%Y%m%d-%H%M%S)
OUT="$PWD/capstone/cybersecurity-governance/evidence/$STAMP"
mkdir -p "$OUT"

sudo -v || exit 1

run() {
    local name="$1"
    shift
    echo "Collecting: $name"
    "$@" > "$OUT/$name.txt" 2>&1
    local rc=$?
    echo "$name exit_code=$rc" | tee -a "$OUT/status.txt"
}

echo "Harborlight Logistics - Evidence Collection"
date -u > "$OUT/timestamp.txt"
git rev-parse HEAD > "$OUT/commit.txt"

# Kubernetes environment
run nodes sudo k3s kubectl get nodes
run pods sudo k3s kubectl get pods -A
run network sudo k3s kubectl get networkpolicy
run services sudo k3s kubectl get services

# Application health
WEB_IP=$(sudo k3s kubectl get svc web \
-o jsonpath='{.spec.clusterIP}')
run health curl -fsS --max-time 15 \
"http://$WEB_IP:8080/health"

# Prometheus monitoring
PROM_IP=$(sudo k3s kubectl get svc -n monitoring \
prometheus-kube-prometheus-prometheus \
-o jsonpath='{.spec.clusterIP}')

run prometheus curl -fsSG --max-time 15 \
"http://$PROM_IP:9090/api/v1/query" \
--data-urlencode 'query=up'

# Container vulnerability scanning
IMAGE=$(sudo k3s kubectl get deployment web \
-o jsonpath='{.spec.template.spec.containers[0].image}')

echo "$IMAGE" > "$OUT/image.txt"

run trivy trivy image --image-src docker \
--scanners vuln --severity HIGH,CRITICAL \
--format json --output "$OUT/trivy.json" "$IMAGE"

# Git secrets scanning
run gitleaks gitleaks git --redact=100 \
--log-opts="--all" --report-format json \
--report-path "$OUT/gitleaks.json" .

# Kubernetes configuration checks
run kube-score bash -o pipefail -c \
'sudo k3s kubectl get deploy,svc,networkpolicy,pdb -o yaml | kube-score score -'

# Infrastructure security checks
run checkov "$HOME/cybersecurity-governance-venv/bin/checkov" \
-d week-5 --framework terraform --compact

run trivy-config trivy config week-5

# Host security audit
run lynis lynis audit system --quick

# Repository governance
run rulesets gh api \
'repos/{owner}/{repo}/rulesets?includes_parents=true'

# RBAC verification
run rbac-secrets sudo k3s kubectl auth can-i get secrets \
--as=system:serviceaccount:default:default

run rbac-deployments sudo k3s kubectl auth can-i delete deployments \
--as=system:serviceaccount:default:default

# Evidence summary
echo
echo "Evidence collection finished."
echo "Elapsed time: $((SECONDS-START)) seconds"
echo "Evidence directory: $OUT"
echo "Review command exit codes and scan findings."
ls -lh "$OUT"

#!/usr/bin/env bash
# Limpieza del Lab: clúster EKS (nodos/LB) y, opcional, repos ECR.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REGION="${AWS_REGION:-us-east-1}"
CLUSTER="${CLUSTER_NAME:-doy0101-tienda}"
PROJECT="${PROJECT:-doy0101-tienda}"
OUT="$ROOT/infra/eks/cluster.generated.yaml"

echo "==> Borrando clúster EKS (elimina nodos y balanceadores asociados)"
if [[ -f "$OUT" ]]; then
  eksctl delete cluster -f "$OUT" --wait
else
  eksctl delete cluster --name "$CLUSTER" --region "$REGION" --wait
fi

echo "==> (Opcional) Borrar repositorios ECR"
read -r -p "¿Eliminar repos ECR ${PROJECT}/*? [y/N] " ans
if [[ "${ans:-N}" =~ ^[Yy]$ ]]; then
  for name in frontend backend reporting-service db; do
    repo="${PROJECT}/${name}"
    aws ecr delete-repository --repository-name "$repo" --region "$REGION" --force >/dev/null 2>&1 \
      && echo "Borrado $repo" \
      || echo "No se pudo borrar $repo (¿ya no existe?)"
  done
fi

echo "==> Verificación rápida (no deben quedar LB/nodos del clúster)"
aws eks describe-cluster --name "$CLUSTER" --region "$REGION" 2>&1 | head -5 || echo "Clúster eliminado OK"
aws elbv2 describe-load-balancers --region "$REGION" --query 'LoadBalancers[].LoadBalancerName' --output text || true
echo "Limpieza finalizada. Revisa también la consola EC2/VPC del Lab."

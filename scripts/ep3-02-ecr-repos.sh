#!/usr/bin/env bash
# Crea repositorios ECR con AWS CLI (LabRole). Sin roles IAM nuevos ni Terraform.
set -euo pipefail
REGION="${AWS_REGION:-us-east-1}"
PROJECT="${PROJECT:-doy0101-tienda}"

for name in frontend backend reporting-service db; do
  repo="${PROJECT}/${name}"
  if aws ecr describe-repositories --repository-names "$repo" --region "$REGION" >/dev/null 2>&1; then
    echo "OK ya existe: $repo"
  else
    echo "==> Creando $repo"
    aws ecr create-repository \
      --repository-name "$repo" \
      --region "$REGION" \
      --image-scanning-configuration scanOnPush=false \
      --image-tag-mutability MUTABLE >/dev/null
  fi
done

ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"
echo "REGISTRY=${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com"
echo "PROJECT=${PROJECT}"

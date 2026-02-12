#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f terraform/terraform.tfvars ]]; then
  echo "Missing terraform/terraform.tfvars. Copy from terraform/terraform.tfvars.example" >&2
  exit 1
fi

ACR_NAME="$(awk -F\" '/acr_name/{print $2}' terraform/terraform.tfvars | head -n1)"
if [[ -z "$ACR_NAME" ]]; then
  echo "Could not parse acr_name from terraform/terraform.tfvars" >&2
  exit 1
fi

az acr login --name "$ACR_NAME" >/dev/null

LOGIN_SERVER="$(az acr show --name "$ACR_NAME" --query loginServer -o tsv)"
IMAGE="$LOGIN_SERVER/remote-dev-workspace:latest"

docker build -t "$IMAGE" workspace-image
docker push "$IMAGE"

echo "Pushed: $IMAGE"

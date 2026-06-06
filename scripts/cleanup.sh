#!/usr/bin/env bash
set -euo pipefail

RESOURCE_GROUP_NAME="${1:-rg-azure-security-monitoring-lab}"

echo "This will delete resource group: ${RESOURCE_GROUP_NAME}"
read -r -p "Type DELETE to continue: " CONFIRM

if [[ "${CONFIRM}" != "DELETE" ]]; then
  echo "Cleanup cancelled."
  exit 0
fi

az group delete --name "${RESOURCE_GROUP_NAME}" --yes --no-wait

echo "Delete request submitted. Check Azure Portal for completion."

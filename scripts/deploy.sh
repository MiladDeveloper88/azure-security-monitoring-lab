#!/usr/bin/env bash
set -euo pipefail

RESOURCE_GROUP_NAME="${1:-rg-azure-security-monitoring-lab}"
LOCATION="${2:-canadacentral}"
WORKSPACE_NAME="${3:-law-sentinel-lab}"
RETENTION_DAYS="${4:-30}"
DAILY_QUOTA_GB="${5:-1}"

echo "== Azure Security Monitoring Lab deployment =="
echo "Resource group : ${RESOURCE_GROUP_NAME}"
echo "Location       : ${LOCATION}"
echo "Workspace      : ${WORKSPACE_NAME}"
echo "Retention days : ${RETENTION_DAYS}"
echo "Daily quota GB : ${DAILY_QUOTA_GB}"

echo "\nChecking Azure account..."
az account show --output table

echo "\nCreating resource group if needed..."
az group create \
  --name "${RESOURCE_GROUP_NAME}" \
  --location "${LOCATION}" \
  --output table

echo "\nDeploying Bicep template..."
az deployment group create \
  --resource-group "${RESOURCE_GROUP_NAME}" \
  --template-file "infra/main.bicep" \
  --parameters workspaceName="${WORKSPACE_NAME}" retentionInDays="${RETENTION_DAYS}" dailyQuotaGb="${DAILY_QUOTA_GB}" \
  --output table

echo "\nDeployment complete. Open Microsoft Sentinel and select workspace: ${WORKSPACE_NAME}"
echo "Next: follow docs/02-enable-data-sources.md"

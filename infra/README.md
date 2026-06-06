# Infrastructure

This folder contains Bicep templates for the Azure Security Monitoring Lab.

## Files

- `main.bicep`: deploys the base Log Analytics Workspace and onboards Microsoft Sentinel.
- `analytics-rule.bicep`: reusable example for deploying a Sentinel scheduled analytics rule.
- `subscription-activity-diagnostics.bicep`: optional subscription-scope diagnostic setting for Azure Activity logs.

## Base deployment

```bash
az group create --name rg-azure-security-monitoring-lab --location canadacentral
az deployment group create \
  --resource-group rg-azure-security-monitoring-lab \
  --template-file infra/main.bicep \
  --parameters workspaceName=law-sentinel-lab
```

## What-if preview

```bash
az deployment group create \
  --resource-group rg-azure-security-monitoring-lab \
  --template-file infra/main.bicep \
  --parameters workspaceName=law-sentinel-lab \
  --confirm-with-what-if
```

## Notes

- Review Azure pricing before deploying.
- Use short retention and daily quota settings for a personal portfolio lab.
- Delete the resource group when finished.

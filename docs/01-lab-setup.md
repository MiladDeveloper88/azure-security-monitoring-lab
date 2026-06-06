# 01 - Lab Setup

## Objective

Deploy the base cloud security monitoring environment:

- Azure Resource Group
- Log Analytics Workspace
- Microsoft Sentinel onboarding
- GitHub repository for detection-as-code

## Prerequisites

- Azure subscription.
- Azure CLI installed, or Azure Cloud Shell.
- Permission to create a Resource Group and Log Analytics Workspace.
- GitHub account.

## Recommended low-cost settings

- Region: `canadacentral` or the Azure region closest to you.
- Retention: `30` days.
- Daily cap: `1 GB` for a personal lab.
- Delete the Resource Group when finished.

## Deploy using Bash

```bash
az login
az account show

chmod +x scripts/deploy.sh
./scripts/deploy.sh rg-azure-security-monitoring-lab canadacentral law-sentinel-lab
```

## Deploy using PowerShell

```powershell
az login
az account show

.\scripts\deploy.ps1 -ResourceGroupName rg-azure-security-monitoring-lab -Location canadacentral -WorkspaceName law-sentinel-lab
```

## Verify deployment

1. Open Azure Portal.
2. Search for **Log Analytics workspaces**.
3. Open `law-sentinel-lab`.
4. Search for **Microsoft Sentinel**.
5. Open the same workspace in Sentinel.
6. Take screenshots and place them in `screenshots/`.

## Success criteria

- Resource Group exists.
- Log Analytics Workspace exists.
- Microsoft Sentinel opens against that workspace.
- You can open **Logs** and run a simple query:

```kql
Usage
| take 10
```

If the workspace is new, data may take time to appear.

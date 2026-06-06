# 05 - Cost Control and Cleanup

## Cost-control checklist

- Use a small daily ingestion cap.
- Keep retention at 30 days for a portfolio lab.
- Avoid deploying VMs unless you need live host telemetry.
- Stop or delete optional VMs after testing.
- Delete the Resource Group when finished.
- Check Azure Cost Management regularly.

## Cleanup using Bash

```bash
chmod +x scripts/cleanup.sh
./scripts/cleanup.sh rg-azure-security-monitoring-lab
```

## Manual cleanup

1. Open Azure Portal.
2. Go to **Resource groups**.
3. Select the lab resource group.
4. Confirm the resources are only lab resources.
5. Delete the resource group.

## What to keep in GitHub

Keep these files after Azure cleanup:

- README.md
- KQL files
- Bicep files
- Screenshots
- Findings reports
- Architecture diagram
- Resume/interview guide

The GitHub repo is your portfolio evidence even after the Azure resources are deleted.

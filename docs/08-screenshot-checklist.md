# 08 - Screenshot Checklist

Save screenshots in the `screenshots/` folder.

## Required screenshots

- `01-resource-group.png` - Azure Resource Group overview.
- `02-log-analytics-workspace.png` - Log Analytics Workspace overview.
- `03-sentinel-enabled.png` - Microsoft Sentinel workspace page.
- `04-azure-activity-connector.png` - Azure Activity connector status.
- `05-query-resource-deletion.png` - KQL query result for Azure Activity deletion/write event.
- `06-query-nsg-change.png` - KQL query result for NSG change or no-result proof.
- `07-analytics-rule.png` - Sentinel analytics rule page.
- `08-incident-or-alert.png` - Sentinel incident or alert, if available.
- `09-defender-for-cloud.png` - Defender for Cloud page, if used.
- `10-cost-control.png` - Daily cap, retention, or cleanup evidence.

## How to write captions

Use this format in README or findings:

```markdown
![Sentinel enabled](screenshots/03-sentinel-enabled.png)

The Microsoft Sentinel workspace was enabled for the lab Log Analytics Workspace.
```

## If you cannot generate an incident

Document it honestly:

> The detection rule was created and the KQL query was validated. No live incident was generated because the lab did not produce matching telemetry during the test window.

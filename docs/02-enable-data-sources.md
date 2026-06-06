# 02 - Enable Data Sources

## Objective

Connect data sources so the KQL detections have real tables to query.

## Data source 1: Azure Activity

Use Azure Activity first because it is simple and portfolio-friendly.

Expected table:

```kql
AzureActivity
| take 10
```

What to document:

- Screenshot of the connector page.
- Screenshot of `AzureActivity | take 10` results.
- Screenshot of a deletion, write, or policy-change event.

## Data source 2: Defender for Cloud alerts

Enable Defender for Cloud recommendations/alerts and send selected security data to Log Analytics when available in your subscription.

Expected table:

```kql
SecurityAlert
| take 10
```

What to document:

- Defender for Cloud overview.
- Continuous export configuration, if used.
- Example `SecurityAlert` query result, if available.

## Data source 3: Microsoft Entra sign-in and audit logs

These tables may require tenant permissions and license support.

Expected tables:

```kql
SigninLogs
| take 10
```

```kql
AuditLogs
| take 10
```

What to document:

- Connector status.
- A query screenshot.
- Any permission or licensing limitation.

## Data source 4: Windows Security Events

Expected table:

```kql
SecurityEvent
| take 10
```

For a personal lab, only collect from systems you own.

## Data source 5: Linux Syslog

Expected table:

```kql
Syslog
| take 10
```

For a personal lab, only collect from systems you own.

## If a table is empty

That is acceptable. Document it professionally:

> The query is included as detection-as-code. The table was not populated in my personal subscription at the time of testing because the connector/license/source was not enabled. I validated query intent, documented expected telemetry, and used available AzureActivity evidence for the live demo.

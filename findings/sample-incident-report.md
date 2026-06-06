# Finding: Azure Resource Deletion Activity

## Summary

A resource deletion operation was detected in Azure Activity logs. In a real environment this could indicate authorized maintenance, accidental deletion, or destructive activity. In this lab, the event should be validated against expected test activity.

## Severity

Medium

## Date and time

- First seen: `<fill in>`
- Last seen: `<fill in>`
- Time zone: `<fill in>`

## Data source

- Table: `AzureActivity`
- Query file: `kql/azure-activity-resource-deletion.kql`
- Connector: Azure Activity

## Query

```kql
AzureActivity
| where OperationNameValue has_cs "/delete" or OperationName has_cs "delete"
| project TimeGenerated, Caller, CallerIpAddress, ResourceGroup, ResourceId, OperationNameValue, ActivityStatusValue, CorrelationId
| order by TimeGenerated desc
```

## Evidence

- Screenshot: `screenshots/05-query-resource-deletion.png`
- Caller: `<fill in>`
- Resource: `<fill in>`
- Correlation ID: `<fill in>`

## Analysis

The deletion should be checked against expected change activity. If the caller, time, or resource does not match expected lab activity, review identity logs and role assignments.

## Recommended action

1. Confirm the caller owns or was authorized to delete the resource.
2. Check whether the deletion matches expected lab cleanup.
3. Review recent role changes.
4. Restore resource or redeploy from IaC if needed.

## Closure

Closed as expected lab activity after validation.

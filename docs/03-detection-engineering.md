# 03 - Detection Engineering Notes

## Detection philosophy

Each detection should answer four questions:

1. What behavior is suspicious?
2. Which telemetry table contains that behavior?
3. What threshold or filter makes the result useful?
4. What should an analyst do next?

## Detection catalog

### Azure Resource Deletion Activity

- File: `kql/azure-activity-resource-deletion.kql`
- Table: `AzureActivity`
- Risk: Unauthorized deletion, accidental change, destructive activity.
- Next step: Confirm change ticket, caller identity, resource owner, and time of action.

### Potentially Risky NSG Rule Change

- File: `kql/azure-activity-suspicious-nsg-change.kql`
- Table: `AzureActivity`
- Risk: Opening SSH/RDP or broad inbound traffic.
- Next step: Inspect security rule details, source address, destination port, and caller.

### Defender for Cloud High Severity Alert

- File: `kql/defender-cloud-high-severity-alerts.kql`
- Table: `SecurityAlert`
- Risk: High-priority security finding from a security provider.
- Next step: Review affected entity, recommendation, remediation steps, and timeline.

### Linux SSH Repeated Failed Logins

- File: `kql/linux-ssh-failed-logins.kql`
- Table: `Syslog`
- Risk: Password guessing or brute-force-like activity.
- Next step: Confirm source IP, targeted users, firewall exposure, and SSH hardening.

### Multiple Failed Entra ID Sign-ins

- File: `kql/multiple-failed-signins.kql`
- Table: `SigninLogs`
- Risk: Password spray or credential stuffing.
- Next step: Check MFA status, conditional access policy, and whether the user later succeeded.

### Privileged Role Change

- File: `kql/privileged-role-change.kql`
- Table: `AuditLogs`
- Risk: Unauthorized privilege escalation or persistence.
- Next step: Verify approver, Privileged Identity Management context, and business justification.

### Successful Login After Failures

- File: `kql/successful-login-after-failures.kql`
- Table: `SigninLogs`
- Risk: Possible successful password guessing.
- Next step: Validate user activity, reset credentials if needed, review session and device.

### Windows Repeated Failed Logons

- File: `kql/windows-failed-logons.kql`
- Table: `SecurityEvent`
- Risk: Internal password guessing or misconfigured service account.
- Next step: Review source host, account type, lockouts, and service dependencies.

## How to document a finding

Use this format:

```text
Finding ID:
Title:
Severity:
Date:
Telemetry source:
Query used:
Summary:
Evidence:
Affected account/resource:
Likely cause:
Recommended action:
Result/closure:
```

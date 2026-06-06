# 04 - Findings Report Template

Copy this template into `findings/YYYY-MM-DD-finding-title.md` for each detection you test.

```markdown
# Finding: <title>

## Summary

One-paragraph explanation of what happened and why it matters.

## Severity

Low / Medium / High

## Date and time

- First seen:
- Last seen:
- Time zone:

## Data source

- Table:
- Connector:
- Query file:

## Query

```kql
<query here>
```

## Evidence

- Screenshot path:
- Relevant account:
- Relevant IP address:
- Relevant resource:
- Correlation ID:

## Analysis

Explain whether this was expected lab activity, a false positive, or an issue that needs follow-up.

## Recommended action

- Confirm change owner.
- Review identity and permissions.
- Reduce public exposure.
- Enable MFA or conditional access where applicable.
- Close incident after validation.

## Closure

Closed as expected lab activity / false positive / remediated.
```

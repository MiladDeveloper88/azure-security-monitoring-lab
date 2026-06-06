# 06 - Resume and Interview Guide

## Resume bullet

> Built an Azure Security Monitoring Lab using Microsoft Sentinel, Log Analytics, Azure Activity logs, Defender for Cloud alerts, Bicep infrastructure-as-code, KQL detection rules, GitHub Actions validation, and incident-style documentation to demonstrate cloud security monitoring, detection engineering, and Azure operational skills.

## Short interview explanation

> I created a small Azure monitoring lab that uses Log Analytics and Microsoft Sentinel as the central workspace. I wrote KQL detections for resource deletion, risky NSG changes, failed authentication, privileged role changes, and high-severity Defender alerts. I stored the detections in GitHub, added CI validation, and documented findings with screenshots and incident reports. This showed both software engineering discipline and security operations thinking.

## STAR story

### Situation

I wanted a practical cloud-security project that looked like real operational work rather than just a tutorial.

### Task

I needed to create a repeatable Azure security monitoring lab, write detections, and document evidence clearly enough for interviews.

### Action

I used Bicep to deploy a Log Analytics Workspace and Sentinel onboarding, wrote KQL detections for common cloud and identity risks, added GitHub Actions validation, and built a documentation system for findings and screenshots.

### Result

The final project demonstrates Azure, KQL, Sentinel, detection engineering, infrastructure-as-code, and incident documentation. It gives me a concrete project to discuss in Microsoft, cloud, and security interviews.

## Interview questions this project prepares you for

1. How do you monitor Azure control-plane activity?
2. What is Log Analytics used for?
3. What is Microsoft Sentinel used for?
4. How would you detect a risky NSG rule change?
5. How would you investigate repeated failed logins?
6. How do you reduce false positives?
7. How do you treat detections as code?
8. How do you document an incident?
9. How do you control cloud lab costs?
10. What would you improve next?

## Good next improvements

- Add Terraform version of the infrastructure.
- Add automated Sentinel analytics-rule deployment.
- Add a workbook export.
- Add more entity mappings.
- Add MITRE ATT&CK mapping table.
- Add sample incidents from real Azure Activity evidence.

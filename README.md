# Azure Security Monitoring Lab

**Azure Security Monitoring Lab** is a cloud-security portfolio project that deploys a small Azure monitoring environment, sends security-relevant telemetry to Microsoft Sentinel / Log Analytics, adds KQL detection rules, and documents findings like a real SOC or security engineering investigation.

> Portfolio goal: show Azure, Sentinel, Log Analytics, Defender for Cloud, KQL, detection engineering, infrastructure-as-code, GitHub, CI validation, documentation, and incident-reporting skills.

---

## What this project demonstrates

This repository is designed for an entry-level / SDE / cloud security / security operations interview. It shows that you can:

- Build a small Azure monitoring environment with Infrastructure as Code.
- Use Microsoft Sentinel and Log Analytics as the central security workspace.
- Write practical KQL detections for Azure Activity, authentication events, Defender alerts, and suspicious administration behavior.
- Treat detections as code using GitHub, pull requests, and CI checks.
- Produce investigation notes, screenshots, incident summaries, and resume-ready proof of work.

---

## Architecture

![Architecture diagram](architecture/architecture-diagram.svg)

```text
GitHub repo
  ├─ infra/*.bicep               -> deploys Log Analytics + Sentinel onboarding
  ├─ kql/*.kql                   -> detection and hunting queries
  ├─ sentinel/analytics-rules     -> detection-as-code rule metadata
  ├─ scripts/*                    -> deployment, validation, sample event generation
  ├─ docs/*                       -> setup notes, findings, resume/interview guide
  └─ screenshots/*                -> evidence collected from Azure portal

Azure subscription
  ├─ Resource Group
  ├─ Log Analytics Workspace
  ├─ Microsoft Sentinel
  ├─ Azure Activity logs
  ├─ Optional Defender for Cloud alerts
  ├─ Optional Windows SecurityEvent logs
  ├─ Optional Linux Syslog logs
  └─ Sentinel analytics rules / hunting queries
```

---

## Repository structure

```text
azure-security-monitoring-lab/
├── README.md
├── LICENSE
├── .github/workflows/validate.yml
├── architecture/
│   ├── architecture-diagram.svg
│   ├── architecture.mmd
│   └── threat-model.md
├── docs/
│   ├── 01-lab-setup.md
│   ├── 02-enable-data-sources.md
│   ├── 03-detection-engineering.md
│   ├── 04-findings-report-template.md
│   ├── 05-cost-control-cleanup.md
│   ├── 06-resume-interview-guide.md
│   ├── 07-github-portfolio-guide.md
│   └── 08-screenshot-checklist.md
├── findings/
│   ├── README.md
│   └── sample-incident-report.md
├── infra/
│   ├── main.bicep
│   ├── analytics-rule.bicep
│   ├── subscription-activity-diagnostics.bicep
│   └── README.md
├── kql/
│   ├── azure-activity-resource-deletion.kql
│   ├── azure-activity-suspicious-nsg-change.kql
│   ├── defender-cloud-high-severity-alerts.kql
│   ├── linux-ssh-failed-logins.kql
│   ├── multiple-failed-signins.kql
│   ├── privileged-role-change.kql
│   ├── successful-login-after-failures.kql
│   └── windows-failed-logons.kql
├── sample-data/
│   ├── azure_activity_mock.jsonl
│   ├── defender_alerts_mock.jsonl
│   ├── linux_auth_mock.log
│   └── windows_security_events_mock.csv
├── screenshots/
│   └── README.md
├── scripts/
│   ├── deploy.sh
│   ├── deploy.ps1
│   ├── cleanup.sh
│   ├── generate_mock_events.py
│   └── validate-kql.py
├── sentinel/
│   ├── analytics-rules/*.yaml
│   ├── hunting-queries/*.yaml
│   └── workbooks/workbook-placeholder.json
└── PORTFOLIO_ONE_PAGER.md
```

---

## Quick start: local repository validation

You can run these commands before using Azure:

```bash
python scripts/validate-kql.py
python scripts/generate_mock_events.py --output sample-data/generated_mock_events.jsonl --count 25
```

The GitHub Actions workflow runs the same validation when you push to GitHub.

---

## Quick start: deploy the base Azure lab

> This project uses Azure resources. Review cost controls before deploying.

```bash
az login
az account show

chmod +x scripts/deploy.sh
./scripts/deploy.sh rg-azure-security-monitoring-lab canadacentral law-sentinel-lab
```

The base deployment creates:

- A Resource Group.
- A Log Analytics Workspace.
- Microsoft Sentinel onboarding for that workspace.

After deployment, enable data sources using `docs/02-enable-data-sources.md`.

---

## Detection coverage

| Detection | Main table | What it finds | Typical severity |
|---|---:|---|---:|
| `azure-activity-resource-deletion.kql` | `AzureActivity` | Resource deletion operations | Medium |
| `azure-activity-suspicious-nsg-change.kql` | `AzureActivity` | NSG/security-rule changes that may expose services | High |
| `defender-cloud-high-severity-alerts.kql` | `SecurityAlert` | High-severity Defender/Sentinel alerts | High |
| `linux-ssh-failed-logins.kql` | `Syslog` | Repeated failed SSH attempts | Medium |
| `multiple-failed-signins.kql` | `SigninLogs` | Multiple failed Entra ID sign-ins | Medium |
| `privileged-role-change.kql` | `AuditLogs` | Privileged role assignments/removals | High |
| `successful-login-after-failures.kql` | `SecurityEvent` / `SigninLogs` | Possible password-spray success pattern | High |
| `windows-failed-logons.kql` | `SecurityEvent` | Repeated Windows failed logons | Medium |

---

## Demo story for interview

Use this 60-second explanation:

> I built an Azure Security Monitoring Lab using Log Analytics and Microsoft Sentinel. The project deploys the base workspace with Bicep, stores KQL detections as code in GitHub, validates detection files through GitHub Actions, and documents findings in an incident-report style. The lab detects risky events such as Azure resource deletion, NSG exposure, repeated failed logins, privileged role changes, and high-severity Defender alerts. The main engineering focus was building a repeatable monitoring environment, writing readable KQL, documenting evidence, and thinking like both a developer and a security analyst.

---

## Resume bullet

> Built an **Azure Security Monitoring Lab** using Microsoft Sentinel, Log Analytics, Azure Activity logs, Defender for Cloud alerts, Bicep infrastructure-as-code, KQL detection rules, GitHub Actions validation, and incident-style documentation to demonstrate cloud security monitoring, detection engineering, and Azure operational skills.

---

## Evidence to collect after deployment

Add screenshots to `screenshots/`:

- Log Analytics Workspace overview.
- Microsoft Sentinel enabled on the workspace.
- Azure Activity connector configured.
- Sample query result from one KQL file.
- Analytics rule created in Sentinel.
- Sample incident or alert.
- Defender for Cloud continuous export, if enabled.
- Cost-control or cleanup evidence.

Use `docs/08-screenshot-checklist.md` while collecting screenshots.

---

## Important safety note

This lab is defensive. Do not attack public systems. Use Azure Activity logs, built-in Defender alerts, Windows/Linux telemetry from your own lab resources, or synthetic sample data.

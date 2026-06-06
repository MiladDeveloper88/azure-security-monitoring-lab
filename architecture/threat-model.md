# Threat Model

## Purpose

This lab focuses on monitoring and detection, not offensive testing. It is designed to identify suspicious cloud administration and authentication behavior in a small Azure environment.

## Protected assets

- Azure subscription and resource groups.
- Log Analytics Workspace.
- Microsoft Sentinel configuration.
- Identities with administrative permissions.
- Optional Windows and Linux lab hosts.

## Main security questions

1. Who changed important Azure resources?
2. Were network security rules modified to expose services?
3. Are there repeated failed sign-in attempts?
4. Did a successful sign-in occur after many failures?
5. Were privileged roles assigned, removed, or modified?
6. Did Defender for Cloud generate high-severity alerts?

## Assumptions

- This is a personal lab, not a production tenant.
- Telemetry may be limited depending on subscription type and enabled data connectors.
- Some tables are only populated after the matching data connector is enabled.
- Sample data exists for documentation and CI validation, but real detection evidence should come from Azure when possible.

## Boundaries

Do not attack public IPs, third-party systems, employer networks, or accounts you do not own. Generate evidence using your own Azure Activity logs, your own lab hosts, Microsoft Defender alerts, or synthetic data.

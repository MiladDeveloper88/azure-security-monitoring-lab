#!/usr/bin/env python3
"""Generate synthetic defensive sample events for README demos and CI.

The generated events are not sent anywhere. They are local mock records used to
show what security telemetry can look like. Do not use this script to target or
interact with real systems.
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
import random
from pathlib import Path

USERS = [
    "alex@example.com",
    "sam@example.com",
    "morgan@example.com",
    "admin@example.com",
]
IPS = ["203.0.113.10", "198.51.100.23", "192.0.2.44", "10.0.0.5"]
EVENT_TYPES = [
    "AzureResourceDelete",
    "AzureNsgRuleWrite",
    "FailedSignin",
    "PrivilegedRoleChange",
    "DefenderHighSeverityAlert",
]


def build_event(index: int) -> dict:
    now = dt.datetime.now(dt.timezone.utc)
    event_type = random.choice(EVENT_TYPES)
    return {
        "TimeGenerated": (now - dt.timedelta(minutes=index * 7)).isoformat(),
        "EventType": event_type,
        "User": random.choice(USERS),
        "SourceIp": random.choice(IPS),
        "ResourceGroup": "rg-azure-security-monitoring-lab",
        "ResourceId": f"/subscriptions/example/resourceGroups/rg-azure-security-monitoring-lab/providers/Microsoft.Example/resources/item-{index}",
        "Severity": "High" if event_type in {"AzureNsgRuleWrite", "DefenderHighSeverityAlert", "PrivilegedRoleChange"} else "Medium",
        "Message": f"Synthetic lab event {index}: {event_type}",
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate synthetic Azure security lab events.")
    parser.add_argument("--output", default="sample-data/generated_mock_events.jsonl", help="Output JSONL path.")
    parser.add_argument("--count", type=int, default=25, help="Number of events to generate.")
    args = parser.parse_args()

    if args.count < 1:
        raise SystemExit("--count must be at least 1")

    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)

    random.seed(42)
    with output.open("w", encoding="utf-8") as f:
        for i in range(args.count):
            f.write(json.dumps(build_event(i), sort_keys=True) + "\n")

    print(f"Wrote {args.count} synthetic events to {output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

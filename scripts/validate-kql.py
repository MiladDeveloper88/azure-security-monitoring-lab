#!/usr/bin/env python3
"""Lightweight repository validation for KQL and Sentinel metadata files.

This is intentionally dependency-free so it can run in GitHub Actions quickly.
It does not compile KQL against Azure. It checks structure, empty files,
query references, and common portfolio quality rules.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
KQL_DIR = ROOT / "kql"
RULE_DIRS = [ROOT / "sentinel" / "analytics-rules", ROOT / "sentinel" / "hunting-queries"]


def fail(message: str) -> None:
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)


def validate_kql_file(path: Path) -> None:
    text = path.read_text(encoding="utf-8").strip()
    if not text:
        fail(f"KQL file is empty: {path}")
    if "|" not in text:
        fail(f"KQL file should contain at least one pipeline operator: {path}")
    if len(text.splitlines()) < 5:
        fail(f"KQL file is too short to be useful: {path}")
    if "TODO" in text.upper():
        fail(f"Remove TODO before publishing: {path}")
    if not re.search(r"\b(project|summarize|where|extend|order\s+by)\b", text, flags=re.IGNORECASE):
        fail(f"KQL file appears to lack common query operators: {path}")


def extract_query_file(metadata_text: str) -> str | None:
    for line in metadata_text.splitlines():
        if line.strip().startswith("query_file:"):
            return line.split(":", 1)[1].strip().strip('"').strip("'")
    return None


def validate_metadata_file(path: Path) -> None:
    text = path.read_text(encoding="utf-8")
    required = ["id:", "name:", "description:"]
    for item in required:
        if item not in text:
            fail(f"Missing {item} in metadata file: {path}")
    query_file = extract_query_file(text)
    if query_file:
        target = (path.parent / query_file).resolve()
        if not target.exists():
            fail(f"Metadata references missing query_file: {path} -> {query_file}")
        if KQL_DIR.resolve() not in target.parents:
            fail(f"query_file should point into kql/: {path} -> {query_file}")


def main() -> int:
    if not KQL_DIR.exists():
        fail("Missing kql/ directory")

    kql_files = sorted(KQL_DIR.glob("*.kql"))
    if len(kql_files) < 5:
        fail("Expected at least 5 KQL files")

    for path in kql_files:
        validate_kql_file(path)

    for rule_dir in RULE_DIRS:
        if not rule_dir.exists():
            fail(f"Missing metadata directory: {rule_dir}")
        for path in sorted(rule_dir.glob("*.yaml")):
            validate_metadata_file(path)

    print(f"Validated {len(kql_files)} KQL files and Sentinel metadata files successfully.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

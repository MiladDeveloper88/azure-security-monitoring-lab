# Contributing

This is a portfolio lab, but the repo is structured like a real detection engineering project.

## Adding a new detection

1. Add a `.kql` file under `kql/`.
2. Add metadata under `sentinel/analytics-rules/` or `sentinel/hunting-queries/`.
3. Update the detection table in `README.md`.
4. Add a finding or test note under `findings/` if you tested it.
5. Run `python scripts/validate-kql.py`.

## Quality expectations

- Clear query comments.
- Clear table requirement.
- Reasonable threshold.
- Investigation guidance.
- No secrets or sensitive tenant data.

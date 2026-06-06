.PHONY: validate samples

validate:
	python scripts/validate-kql.py

samples:
	python scripts/generate_mock_events.py --output sample-data/generated_mock_events.jsonl --count 25

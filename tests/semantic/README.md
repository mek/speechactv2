# Semantic Tests

Semantic tests verify governance invariants that cannot be checked by syntax validation alone.

## Current Tests

Semantic tests are implemented as shell scripts in `tools/`:

| Script | What It Checks |
|--------|---------------|
| `tools/check-docs-freshness.sh` | Required canonical files are present |
| `tools/check-speechacts.sh` | Records have required fields, valid enums and id format, a summary of at least 10 characters, no unknown fields, unique ids, an id matching the file name, and a `supersedes` that resolves, and a non-empty `accepted_by` when present |
| `tools/check-canonical-sync.sh` | Root dogfood copies match their canonical files |
| `tools/check-status.sh` | `meta/status.yaml` and `meta/verifications/` have all keys, valid values and ids, YAML-safe text, and a state backed by a passing latest run |

`tests/run-tests.sh` tests `check-speechacts.sh` and `check-status.sh` against the fixtures in `tests/fixtures/`.

## Running Tests

From the repository root:

```sh
sh tools/check-docs-freshness.sh
sh tools/check-speechacts.sh
sh tools/check-canonical-sync.sh
sh tools/check-status.sh
sh tests/run-tests.sh
```

Both scripts exit 0 on pass and non-zero on failure, suitable for CI.

## Future Tests

As the specification matures, semantic tests may expand to cover:

- Full schema-based validation of speech act YAML against `speechact-record.schema.json` (for example `date` format)
- Drift detection: verifying accepted directives are implemented

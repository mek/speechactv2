# Test Fixtures

Fixtures for `tools/check-speechacts.sh`, run by `tests/run-tests.sh`.

## Layout

Each case is a directory; the runner passes that directory to the script.

| Path | Contract |
|------|----------|
| `valid/<case>/` | The script must exit 0 |
| `invalid/<case>/` | The script must exit non-zero and print the text in the case's `EXPECT` file |

`EXPECT` is not a record, so the script ignores it.

## Cases

| Case | Covers |
|------|--------|
| `valid/minimal`, `valid/yml-extension` | Required fields only; `.yml` extension |
| `valid/all-fields` | Every optional field except `accepted_by`; a resolvable `supersedes` |
| `valid/accepted-by` | The `accepted_by` field |
| `valid/quoted-values` | Single- and double-quoted scalars |
| `valid/crlf-line-endings` | CRLF line endings (`.gitattributes` keeps the bytes unchanged) |
| `invalid/missing-field`, `bad-id-format`, `bad-type`, `bad-status` | Required fields and formats |
| `invalid/short-summary` | Summary under 10 characters |
| `invalid/id-filename-mismatch` | File name differs from `id` |
| `invalid/duplicate-id` | Same `id` in two files |
| `invalid/dangling-supersedes` | `supersedes` names no scanned record |
| `invalid/unknown-field` | Field outside the record schema |
| `invalid/empty-accepted-by` | `accepted_by` present but empty |
| `invalid/no-records` | Directory without any YAML file |

## Adding a Case

Create a directory under `valid/` or `invalid/`. For an invalid case, add an `EXPECT` file holding a distinctive part of the expected message. Run `sh tests/run-tests.sh`.

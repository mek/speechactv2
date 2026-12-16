# Test Fixtures

Fixtures for `tools/check-speechacts.sh` (here) and `tools/check-status.sh` (under `status/`), run by `tests/run-tests.sh`.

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

## Status Cases

`status/valid/<case>/` and `status/invalid/<case>/` use the same rules. Each case is a directory holding `status.yaml` and a `verifications/` folder.

| Case | Covers |
|------|--------|
| `valid/minimal`, `valid/multi-record` | One record; several records where the highest id decides the latest |
| `valid/quoted-values` | Quoted values containing `: ` and ` #` |
| `valid/failing-run-while-in-progress`, `valid/partial-with-gaps` | A failing or partial run is allowed while `state` is `in_progress` |
| `invalid/missing-status-key`, `bad-state`, `bad-revision`, `bad-status-date`, `unsafe-colon`, `missing-status-file` | `status.yaml` rules |
| `invalid/no-records`, `missing-not-verified`, `empty-command`, `bad-outcome`, `bad-record-date`, `bad-id-format`, `id-filename-mismatch`, `duplicate-id`, `unknown-record-key` | Verification record rules |
| `invalid/state-needs-passing-run`, `state-needs-pass-not-partial` | `implemented_awaiting_review` or `approved` needs a passing latest run |

## Adding a Case

Create a directory under `valid/` or `invalid/`. For an invalid case, add an `EXPECT` file holding a distinctive part of the expected message. Run `sh tests/run-tests.sh`. For a status case, the same rule applies under `status/`.

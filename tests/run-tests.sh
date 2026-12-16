#!/bin/sh
# Run from the repository root: sh tests/run-tests.sh
# Each directory under tests/fixtures/valid must pass check-speechacts.sh.
# Each directory under tests/fixtures/invalid must fail it and print the text in its EXPECT file.

CHECK="tools/check-speechacts.sh"
FIXTURES="tests/fixtures"
passed=0
failed=0

report() {
  if [ "$1" -eq 0 ]; then
    passed=$((passed + 1))
    echo "ok   $2"
  else
    failed=$((failed + 1))
    echo "FAIL $2"
    printf '%s\n' "$3" | sed 's/^/       /'
  fi
}

for dir in "$FIXTURES"/valid/*/; do
  name="valid/$(basename "$dir")"
  if out=$(sh "$CHECK" "$dir" 2>&1); then
    report 0 "$name"
  else
    report 1 "$name" "expected exit 0; got: $out"
  fi
done

for dir in "$FIXTURES"/invalid/*/; do
  name="invalid/$(basename "$dir")"
  expect=$(cat "$dir/EXPECT")
  if out=$(sh "$CHECK" "$dir" 2>&1); then
    report 1 "$name" "expected a failure; got exit 0: $out"
  elif printf '%s\n' "$out" | grep -qF "$expect"; then
    report 0 "$name"
  else
    report 1 "$name" "expected message containing '$expect'; got: $out"
  fi
done

echo "tests: $passed passed, $failed failed"
[ "$failed" -eq 0 ]

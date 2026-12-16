#!/bin/sh
# Run from the repository root: sh tests/run-tests.sh
# Each fixture directory under <suite>/valid must pass its checker.
# Each fixture directory under <suite>/invalid must fail it and print the text in its EXPECT file.
#   tests/fixtures/{valid,invalid}         -> tools/check-speechacts.sh
#   tests/fixtures/status/{valid,invalid}  -> tools/check-status.sh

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

# run_suite <label prefix> <checker> <fixture root>
run_suite() {
  prefix=$1
  checker=$2
  root=$3

  for dir in "$root"/valid/*/; do
    name="${prefix}valid/$(basename "$dir")"
    if out=$(sh "$checker" "$dir" 2>&1); then
      report 0 "$name"
    else
      report 1 "$name" "expected exit 0; got: $out"
    fi
  done

  for dir in "$root"/invalid/*/; do
    name="${prefix}invalid/$(basename "$dir")"
    expect=$(cat "$dir/EXPECT")
    if out=$(sh "$checker" "$dir" 2>&1); then
      report 1 "$name" "expected a failure; got exit 0: $out"
    elif printf '%s\n' "$out" | grep -qF "$expect"; then
      report 0 "$name"
    else
      report 1 "$name" "expected message containing '$expect'; got: $out"
    fi
  done
}

run_suite "" tools/check-speechacts.sh "$FIXTURES"
run_suite "status/" tools/check-status.sh "$FIXTURES/status"

echo "tests: $passed passed, $failed failed"
[ "$failed" -eq 0 ]

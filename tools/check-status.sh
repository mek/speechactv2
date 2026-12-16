#!/bin/sh
# Validate the machine-readable project state of this repository.
# Usage: sh tools/check-status.sh [dir]
# Reads <dir>/status.yaml and <dir>/verifications/vr-*.yaml (default dir: meta).
# Contract: meta/README.md, "Machine-Readable State".

DIR=${1:-meta}
STATUS_FIELDS="revision updated stage state next_action waiting_on"
VR_FIELDS="id date commit platform command result outcome not_verified"
SUPPORTED_REVISION=1
DATE_PATTERN='^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
VR_ID_PATTERN='^vr-[0-9]{4}-[0-9]{2}-[0-9]{2}-[0-9]{3}$'

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
: > "$WORK/files"
: > "$WORK/runs"

fail=0

# raw: the value as written. field: the value without one pair of quotes.
raw() {
  sed -n "s/^$2:[[:space:]]*//p" "$1" | head -1 | sed -e 's/[[:space:]]*$//'
}
field() {
  raw "$1" "$2" | sed -e 's/^"\(.*\)"$/\1/' -e "s/^'\\(.*\\)'\$/\\1/"
}

# Every listed key must be present, and no other top-level key may appear.
check_keys() {
  file=$1
  fields=$2
  for name in $fields; do
    if ! grep -q "^${name}:" "$file"; then
      printf '%s\n' "MISSING key '$name' in: $file"
      fail=1
    fi
  done
  for key in $(sed -n 's/^\([A-Za-z_][A-Za-z0-9_-]*\):.*/\1/p' "$file"); do
    case " $fields " in
      *" $key "*) ;;
      *) printf '%s\n' "UNKNOWN key '$key' in: $file"; fail=1 ;;
    esac
  done
}

# Listed keys must be non-empty, and an unquoted value must be valid YAML:
# no ": " and no " #" inside it.
check_text() {
  file=$1
  shift
  for name in "$@"; do
    grep -q "^${name}:" "$file" || continue
    r=$(raw "$file" "$name")
    if [ -z "$(field "$file" "$name")" ]; then
      printf '%s\n' "EMPTY value for '$name' in: $file"
      fail=1
      continue
    fi
    case "$r" in
      \"*|\'*) ;;
      *": "*|*" #"*)
        printf '%s\n' "YAML-UNSAFE value for '$name' in: $file (quote it or remove ': ' and ' #')"
        fail=1
        ;;
    esac
  done
}

check_date() {
  if ! printf '%s\n' "$(field "$1" "$2")" | grep -qE "$DATE_PATTERN"; then
    printf '%s\n' "INVALID $2 in: $1 (got: $(field "$1" "$2"), want: YYYY-MM-DD)"
    fail=1
  fi
}

# ---- status.yaml
STATUS="$DIR/status.yaml"
state_val=""
if [ ! -f "$STATUS" ]; then
  printf '%s\n' "MISSING file: $STATUS"
  fail=1
else
  check_keys "$STATUS" "$STATUS_FIELDS"
  check_text "$STATUS" $STATUS_FIELDS

  rev=$(field "$STATUS" revision)
  if [ "$rev" != "$SUPPORTED_REVISION" ]; then
    printf '%s\n' "UNSUPPORTED revision in: $STATUS (got: $rev, supported: $SUPPORTED_REVISION)"
    fail=1
  fi

  check_date "$STATUS" updated

  state_val=$(field "$STATUS" state)
  case "$state_val" in
    in_progress|implemented_awaiting_review|approved|blocked) ;;
    *) printf '%s\n' "UNKNOWN state '$state_val' in: $STATUS"; fail=1 ;;
  esac
fi

# ---- verification records
if [ -d "$DIR/verifications" ]; then
  find "$DIR/verifications" \( -name '*.yaml' -o -name '*.yml' \) >> "$WORK/files"
fi

found=0
while IFS= read -r f; do
  found=$((found + 1))

  check_keys "$f" "$VR_FIELDS"
  check_text "$f" $VR_FIELDS
  check_date "$f" date

  id_val=$(field "$f" id)
  if ! printf '%s\n' "$id_val" | grep -qE "$VR_ID_PATTERN"; then
    printf '%s\n' "INVALID id format in: $f (got: $id_val, want: vr-YYYY-MM-DD-NNN)"
    fail=1
  else
    base=$(basename "$f")
    base=${base%.*}
    if [ "$base" != "$id_val" ]; then
      printf '%s\n' "ID/FILENAME mismatch in: $f (id: $id_val)"
      fail=1
    fi
  fi

  outcome_val=$(field "$f" outcome)
  case "$outcome_val" in
    pass|fail|partial) ;;
    *) printf '%s\n' "UNKNOWN outcome '$outcome_val' in: $f"; fail=1 ;;
  esac

  printf '%s\t%s\t%s\n' "$id_val" "$outcome_val" "$f" >> "$WORK/runs"
done < "$WORK/files"

if [ "$found" -eq 0 ]; then
  printf '%s\n' "no verification records found in: $DIR/verifications"
  fail=1
else
  for dup in $(cut -f1 "$WORK/runs" | sort | uniq -d); do
    printf '%s\n' "DUPLICATE id $dup in:"
    grep "^${dup}	" "$WORK/runs" | cut -f3 | sed 's/^/  /'
    fail=1
  done

  # The latest run is the highest id. A state that claims implementation needs a passing latest run.
  latest=$(cut -f1 "$WORK/runs" | sort | tail -1)
  latest_outcome=$(grep "^${latest}	" "$WORK/runs" | head -1 | cut -f2)
  case "$state_val" in
    implemented_awaiting_review|approved)
      if [ "$latest_outcome" != "pass" ]; then
        printf '%s\n' "STATE/EVIDENCE: state '$state_val' requires the latest verification ($latest) to have outcome pass, got '$latest_outcome'"
        fail=1
      fi
      ;;
  esac
fi

if [ "$fail" -eq 0 ]; then
  printf '%s\n' "check-status: OK — state '$state_val', $found verification record(s)"
fi

exit "$fail"

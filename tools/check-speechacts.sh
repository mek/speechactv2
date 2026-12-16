#!/bin/sh
# Validate speech act records.
# Usage: sh tools/check-speechacts.sh [dir ...]
# With no arguments, scans speechacts, examples, and metadata/records.

if [ "$#" -gt 0 ]; then
  DIRS="$*"
else
  DIRS="speechacts examples metadata/records"
fi

ALLOWED_FIELDS="id type summary status date author accepted_by supersedes context"
ID_PATTERN='^sa-[0-9]{4}-[0-9]{2}-[0-9]{2}-[0-9]{3}$'

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
: > "$WORK/files"
: > "$WORK/ids"
: > "$WORK/supersedes"

fail=0
found=0

# Print a top-level scalar: drop surrounding space (including a CR from CRLF
# line endings) and one pair of quotes.
field() {
  sed -n "s/^$2:[[:space:]]*//p" "$1" | head -1 |
    sed -e 's/[[:space:]]*$//' -e 's/^"\(.*\)"$/\1/' -e "s/^'\\(.*\\)'\$/\\1/"
}

for dir in $DIRS; do
  [ -d "$dir" ] && find "$dir" \( -name '*.yaml' -o -name '*.yml' \) >> "$WORK/files"
done

while IFS= read -r f; do
  found=$((found + 1))

  for name in id type summary status; do
    if ! grep -q "^${name}:" "$f"; then
      printf '%s\n' "MISSING field '${name}' in: $f"
      fail=1
    fi
  done

  # Only top-level keys can be unknown; indented lines belong to a value.
  for key in $(sed -n 's/^\([A-Za-z_][A-Za-z0-9_-]*\):.*/\1/p' "$f"); do
    case " $ALLOWED_FIELDS " in
      *" $key "*) ;;
      *) printf '%s\n' "UNKNOWN field '$key' in: $f"; fail=1 ;;
    esac
  done

  id_val=$(field "$f" id)
  if ! printf '%s\n' "$id_val" | grep -qE "$ID_PATTERN"; then
    printf '%s\n' "INVALID id format in: $f (got: $id_val, want: sa-YYYY-MM-DD-NNN)"
    fail=1
  else
    base=$(basename "$f")
    base=${base%.*}
    if [ "$base" != "$id_val" ]; then
      printf '%s\n' "ID/FILENAME mismatch in: $f (id: $id_val)"
      fail=1
    fi
    printf '%s\t%s\n' "$id_val" "$f" >> "$WORK/ids"
  fi

  type_val=$(field "$f" type)
  case "$type_val" in
    declaration|assertion|directive|commissive|expressive) ;;
    *) printf '%s\n' "UNKNOWN type '$type_val' in: $f"; fail=1 ;;
  esac

  status_val=$(field "$f" status)
  case "$status_val" in
    draft|accepted|rejected|superseded) ;;
    *) printf '%s\n' "UNKNOWN status '$status_val' in: $f"; fail=1 ;;
  esac

  summary_val=$(field "$f" summary)
  if [ "${#summary_val}" -lt 10 ]; then
    printf '%s\n' "SUMMARY too short in: $f (${#summary_val} characters, minimum 10)"
    fail=1
  fi

  if grep -q '^accepted_by:' "$f" && [ -z "$(field "$f" accepted_by)" ]; then
    printf '%s\n' "EMPTY field 'accepted_by' in: $f"
    fail=1
  fi

  sup_val=$(field "$f" supersedes)
  if [ -n "$sup_val" ]; then
    printf '%s\t%s\n' "$sup_val" "$f" >> "$WORK/supersedes"
  fi
done < "$WORK/files"

if [ "$found" -eq 0 ]; then
  printf '%s\n' "WARNING: no speech act records found in: $DIRS"
  exit 1
fi

# Ids must be unique across everything scanned.
for dup in $(cut -f1 "$WORK/ids" | sort | uniq -d); do
  printf '%s\n' "DUPLICATE id $dup in:"
  grep "^${dup}	" "$WORK/ids" | cut -f2 | sed 's/^/  /'
  fail=1
done

# Every supersedes must name a record that was scanned.
while IFS='	' read -r target f; do
  if ! cut -f1 "$WORK/ids" | grep -qx "$target"; then
    printf '%s\n' "DANGLING supersedes '$target' in: $f"
    fail=1
  fi
done < "$WORK/supersedes"

if [ "$fail" -eq 0 ]; then
  printf '%s\n' "check-speechacts: OK — $found record(s) valid"
fi

exit "$fail"

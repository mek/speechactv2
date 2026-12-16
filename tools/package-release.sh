#!/bin/sh
set -e

VERSION=${1:-}

if [ -z "$VERSION" ]; then
  VERSION=$(git describe --tags --exact-match 2>/dev/null || echo "snapshot")
fi

OUTDIR="dist"
PACKAGE="speechactv2-governance-seed-${VERSION}"
TARBALL="${OUTDIR}/${PACKAGE}.tar.gz"
STAGE="${OUTDIR}/stage"
PKGDIR="${STAGE}/${PACKAGE}"

# Run validation before packaging
echo "Running governance validation..."
sh tools/check-docs-freshness.sh
sh tools/check-speechacts.sh
sh tools/check-canonical-sync.sh
sh tools/check-status.sh
sh tests/run-tests.sh

# The MIT license notice must accompany every distributed copy
if [ ! -f LICENSE ]; then
  echo "MISSING: LICENSE (required in every release package)"
  exit 1
fi

rm -rf "$STAGE"
mkdir -p "$PKGDIR/tools" "$PKGDIR/governance-seed"

# Package layout: governance-seed/ is what adopters copy; tools/ and the
# top-level files stay beside it so they cannot overwrite an adopter's own files.
cp -r canonical/governance-seed/. "$PKGDIR/governance-seed/"
cp tools/check-docs-freshness.sh tools/check-speechacts.sh "$PKGDIR/tools/"
cp README.md CHANGELOG.md LICENSE "$PKGDIR/"

mkdir -p "$OUTDIR"
COPYFILE_DISABLE=1 tar czf "$TARBALL" -C "$STAGE" "$PACKAGE"
rm -rf "$STAGE"

echo "Created: $TARBALL"
ls -lh "$TARBALL"

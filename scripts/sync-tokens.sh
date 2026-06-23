#!/usr/bin/env bash
# Pull the upstream Nebari design-system tokens for comparison with the mirror in
# assets/css/nebari/tokens.css.
#
# The upstream file (registry/nebari/globals.css) is authored for Tailwind v4 +
# shadcn and uses semantic names like --primary / --background plus OKLCH
# primitive ramps. Our Hugo mirror renames them with an --nb- prefix so they
# don't collide with Hextra's variables. This script fetches the upstream and
# drops it next to the mirror as tokens.upstream.css so you can diff and
# hand-port any changed values.
set -euo pipefail

UPSTREAM="https://raw.githubusercontent.com/nebari-dev/nebari-design/main/registry/nebari/globals.css"
DEST="$(cd "$(dirname "$0")/.." && pwd)/assets/css/nebari/tokens.upstream.css"

echo "Fetching $UPSTREAM"
curl -fsSL "$UPSTREAM" -o "$DEST"
echo "Saved -> $DEST"
echo
echo "Next: diff against tokens.css and port any changed OKLCH values,"
echo "prefixing semantic names with --nb-. Then delete tokens.upstream.css."

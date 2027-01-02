#!/bin/bash
# Builds the site into docs/, which GitHub Pages serves. Run it before committing a change to src/.
# Needs mdbook 0.5 (cargo install mdbook).
set -euo pipefail
cd "$(dirname "$0")"

python3 check-quotes.py

# The pages of "Rule by rule", in the order of the contents.
why=$(sed -n 's|.*(\(why/.*\)\.md).*|\1|p' src/SUMMARY.md)

# Not in book/: an `mdbook serve` somebody has open writes there too, whenever a page is saved, and took files away under this one's hands once.
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
mdbook build --dest-dir "$out"
rm -rf docs
cp -r "$out/html" docs

# The whole book in one file, in reading order, for an agent to read.
{
  for page in introduction rules developer good-company $why lost-time cleanup glossary functions tools what-broke deep-modules try-it method next language swift typescript splitting; do
    cat "$out/markdown/$page.md"
    printf '\n'
  done
} > docs/llms-full.txt

# And the page for agents, plain.
cp "$out/markdown/for-agents.md" docs/agents.txt

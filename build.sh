#!/bin/bash
# Builds the site into docs/, which GitHub Pages serves. Run it before committing a change to src/.
# Needs mdbook 0.5 (cargo install mdbook).
set -euo pipefail
cd "$(dirname "$0")"

python3 check-quotes.py

# The pages of "Rule by rule", in the order of the contents.
why=$(sed -n 's|.*(\(why/.*\)\.md).*|\1|p' src/SUMMARY.md)

rm -rf book docs
mdbook build
cp -r book/html docs

# The whole book in one file, in reading order, for an agent to read.
{
  for page in introduction rules developer good-company $why lost-time cleanup glossary functions tools deep-modules try-it method next language swift typescript splitting; do
    cat "book/markdown/$page.md"
    printf '\n'
  done
} > docs/llms-full.txt

# And the page for agents, plain.
cp book/markdown/for-agents.md docs/agents.txt

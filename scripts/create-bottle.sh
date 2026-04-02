#!/bin/bash
set -euo pipefail

# Creates a Homebrew bottle from the local tap.
# Usage: ./scripts/create-bottle.sh [version]
# Example: ./scripts/create-bottle.sh 1.0.0

VERSION="${1:?Usage: $0 <version>}"

echo "==> Syncing tap..."
cd /opt/homebrew/Library/Taps/josephquigley/homebrew-piqley && git pull origin main
cd -

echo "==> Building bottle for v${VERSION}..."
brew install --build-bottle josephquigley/piqley/piqley

echo "==> Creating bottle..."
cd /tmp
brew bottle --json \
  --root-url="https://github.com/josephquigley/piqley-cli/releases/download/v${VERSION}" \
  josephquigley/piqley/piqley

echo ""
echo "==> Bottle created in /tmp:"
ls -la /tmp/piqley--*.tar.gz
echo ""
echo "==> Bottle JSON (paste the bottle block into Formula/piqley.rb):"
cat /tmp/piqley--*.json
echo ""
echo "==> Next steps:"
echo "  1. Upload the .tar.gz to the piqley-cli GitHub release for v${VERSION}"
echo "  2. Update Formula/piqley.rb with the bottle block from above"
echo "  3. Commit and push to homebrew-piqley"

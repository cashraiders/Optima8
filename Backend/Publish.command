#!/bin/zsh
set -eu
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
cd "${0:A:h}"
if ! command -v node >/dev/null; then
  echo 'Install Node.js 24 or later from nodejs.org and run Publish.command again.'
  exit 1
fi
exec node tools/publish.mjs

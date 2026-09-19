#!/usr/bin/env bash
# Run this wiki locally with Gollum (https://github.com/gollum/gollum).
#
#   ./gollum.sh            serve the checked-out branch at http://localhost:4567
#   ./gollum.sh 5000       ...on a different port
#
# First run installs the gems into .gollum/vendor (git-ignored). Needs Ruby 3.x
# with a working C compiler; on macOS that means Xcode or the Command Line Tools.
#
# Gollum serves the *committed* state of the branch, not your working tree.
# Edits made in the browser are committed to that branch; edits made in your
# editor show up after you commit them.
set -euo pipefail
cd "$(dirname "$0")"

export BUNDLE_GEMFILE="$PWD/.gollum/Gemfile"
export BUNDLE_PATH="$PWD/.gollum/vendor/bundle"

bundle check >/dev/null 2>&1 || bundle install

PORT="${1:-4567}"
REF="$(git rev-parse --abbrev-ref HEAD)"

echo "Serving branch '$REF' at http://localhost:$PORT"
exec bundle exec gollum \
  --port "$PORT" \
  --ref "$REF" \
  --allow-uploads dir \
  --lenient-tag-lookup \
  --emoji \
  ./

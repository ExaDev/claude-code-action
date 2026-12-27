#!/usr/bin/env bash
# A merge made with the workflow token (dependabot.yml's auto-merge) starts no push run. Such a commit is released only if release-bot-merges.yml dispatches ci.yml and the release job accepts the dispatch.
set -euo pipefail

workflows="$(cd "$(dirname "$0")/.." && pwd)/.github/workflows"

grep -qE '^  workflow_dispatch:' "$workflows/ci.yml" || { echo "ci.yml does not accept a dispatch" >&2; exit 1; }
sed -n '/^  release:/,$p' "$workflows/ci.yml" | grep -qE "^    if: .*\(github\.event_name == 'push' \|\| github\.event_name == 'workflow_dispatch'\)$" || { echo "the release job does not run on a dispatch" >&2; exit 1; }
grep -q 'gh workflow run ci.yml --ref main' "$workflows/release-bot-merges.yml" || { echo "nothing dispatches ci.yml for a bot merge" >&2; exit 1; }
echo "release trigger: ok"

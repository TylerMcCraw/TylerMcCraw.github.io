#!/usr/bin/env bash
set -euo pipefail

# Fetch only the public repository data used by the portfolio.
mkdir -p _data
output=$(mktemp _data/repositories.XXXXXX)
trap 'rm -f "$output"' EXIT
gh api --paginate '/users/TylerMcCraw/repos?type=owner&per_page=100' |
  jq -es 'add | map(select(.private == false and .fork == false) |
    {name, description, stargazers_count, forks_count}) | select(length > 0)' > "$output"
mv "$output" _data/repositories.json

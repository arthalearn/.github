#!/usr/bin/env bash
# Guards the one public repo: only allowed files here, and no other public repo in the org.
set -euo pipefail
allowed='^(README\.md|CONTRIBUTING\.md|SECURITY\.md|pull_request_template\.md|profile/README\.md|profile/[A-Za-z0-9._-]+\.(svg|png|webp)|ISSUE_TEMPLATE/[A-Za-z0-9._-]+\.ya?ml|\.github/workflows/guard\.yml|scripts/guard\.sh)$'
bad=$(git ls-files | grep -Ev "$allowed" || true)
if [ -n "$bad" ]; then echo "::error::Files outside the allowed public set:"; echo "$bad"; status=1; fi
# Listing an org's public repos needs no special permission.
pub=$(gh api "orgs/${ORG:-arthalearn}/repos?type=public&per_page=100" --paginate --jq '.[].name' | grep -vx '.github' || true)
if [ -n "$pub" ]; then echo "::error::Public repos besides .github (make them private):"; echo "$pub"; status=1; fi
[ "${status:-0}" = 0 ] && echo "guard ok: allowed files only; .github is the only public repo"
exit "${status:-0}"

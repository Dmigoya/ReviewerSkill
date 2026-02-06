#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: pr_diff.sh [--base <branch>] [--head <ref>] [--name-only] [--unified <n>]

Defaults:
  --base     origin/HEAD, else origin/main|master|develop
  --head     current branch
  --unified  0

Examples:
  pr_diff.sh
  pr_diff.sh --base origin/main --unified 3
  pr_diff.sh --name-only
USAGE
}

base=""
head=""
unified="0"
name_only="false"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --base)
      base="$2"; shift 2 ;;
    --head)
      head="$2"; shift 2 ;;
    --unified)
      unified="$2"; shift 2 ;;
    --name-only|--files)
      name_only="true"; shift ;;
    -h|--help)
      usage; exit 0 ;;
    *)
      echo "Unknown arg: $1" >&2
      usage >&2
      exit 2 ;;
  esac
done

repo_root=$(git rev-parse --show-toplevel 2>/dev/null || true)
if [[ -z "$repo_root" ]]; then
  echo "Not a git repository." >&2
  exit 1
fi
cd "$repo_root"

branch_exists() {
  git show-ref --verify --quiet "refs/heads/$1" || \
  git show-ref --verify --quiet "refs/remotes/origin/$1"
}

infer_base() {
  local origin_head
  origin_head=$(git symbolic-ref -q refs/remotes/origin/HEAD || true)
  if [[ -n "$origin_head" ]]; then
    echo "${origin_head#refs/remotes/}"
    return 0
  fi
  for candidate in main master develop; do
    if branch_exists "$candidate"; then
      if git show-ref --verify --quiet "refs/remotes/origin/$candidate"; then
        echo "origin/$candidate"
      else
        echo "$candidate"
      fi
      return 0
    fi
  done
  return 1
}

if [[ -z "$base" ]]; then
  if ! base=$(infer_base); then
    echo "Could not infer base branch. Use --base <branch>." >&2
    exit 1
  fi
fi

if [[ -z "$head" ]]; then
  head=$(git rev-parse --abbrev-ref HEAD)
fi

# Ensure refs exist
if ! git rev-parse --verify "$base" >/dev/null 2>&1; then
  echo "Base ref not found: $base" >&2
  exit 1
fi
if ! git rev-parse --verify "$head" >/dev/null 2>&1; then
  echo "Head ref not found: $head" >&2
  exit 1
fi

if [[ "$name_only" == "true" ]]; then
  git diff --name-only "$base...$head"
else
  git diff --unified="$unified" "$base...$head"
fi

#!/usr/bin/env bash
# Copy the Kubernetes Steering elections from kubernetes/community at a commit.
#
#     scripts/update-steering.sh <full commit SHA>
set -euo pipefail

sha=${1:?usage: scripts/update-steering.sh <full commit SHA>}
[[ $sha =~ ^[0-9a-f]{40}$ ]] || { echo "Use the full 40-character commit SHA." >&2; exit 1; }
cd "$(dirname "$0")/.."

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

git init -q "$tmp/repo"
git -C "$tmp/repo" remote add origin https://github.com/kubernetes/community
git -C "$tmp/repo" fetch -q --depth 1 --filter=blob:none origin "$sha"
git -C "$tmp/repo" archive "$sha" elections/steering | tar -x -C "$tmp"

# Only years with an election.yaml are in Elekto format.
for config in "$tmp"/elections/steering/*/election.yaml; do
    year=$(dirname "$config")
    mkdir -p "$tmp/new/$(basename "$year")"
    # The files Elekto reads, plus the published ballots.
    find "$year" -maxdepth 1 -type f \( -name election.yaml -o -name election_desc.md -o -name voters.yaml \
        -o -name results.md -o -name ballots.csv -o -name 'candidate*.md' \) \
        -exec cp {} "$tmp/new/$(basename "$year")/" \;
done

echo "https://github.com/kubernetes/community/tree/$sha/elections/steering" > "$tmp/new/SOURCE"
rm -rf elections/steering
cp -r "$tmp/new" elections/steering

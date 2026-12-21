#!/bin/sh
# Validates the manifests and builds the upload bundle in dist/ (gitignored).
#   dist/ccreward-openai-<version>.zip  -> ChatGPT / Codex plugin submission (platform.openai.com)
# The Claude directory reads plugins/ccreward/ from this GitHub repo directly, so it needs no bundle.
#
# Two copies of the skill:
#   plugins/ccreward/skills/  Claude. The directory policy check refuses store links, package IDs,
#                             /commands and other clients' names, so this copy has none.
#   openai/skills/            ChatGPT / Codex. Keeps store links and per-client sign-in steps.
# Keep the workflow sections of the two in step.
#
#   ./scripts/package.sh          validate, then build
#   ./scripts/package.sh --check  validate only (used by CI)
set -eu
cd "$(dirname "$0")/.."

fail() { echo "error: $*" >&2; exit 1; }
command -v jq >/dev/null || fail "jq is required"

# 1. Every JSON file parses.
for f in openai/skills/ccreward/SKILL.md plugins/ccreward/skills/ccreward/SKILL.md; do
  [ -f "$f" ] || fail "$f is missing"
done
for f in plugin.json mcp.json server.json plugins/ccreward/.mcp.json plugins/ccreward/.claude-plugin/plugin.json .claude-plugin/marketplace.json; do
  jq empty "$f" 2>/dev/null || fail "$f is not valid JSON"
done

# 2. The version is the same in every manifest.
version=$(jq -r .version plugin.json)
for f in plugins/ccreward/.claude-plugin/plugin.json server.json; do
  v=$(jq -r .version "$f")
  [ "$v" = "$version" ] || fail "version mismatch: plugin.json=$version, $f=$v"
done
# 3. The two copies of the icon are identical.
[ -f assets/icon.png ] || fail "assets/icon.png is missing"
[ -f plugins/ccreward/.claude-plugin/icon.png ] || fail "plugins/ccreward/.claude-plugin/icon.png is missing"
cmp -s assets/icon.png plugins/ccreward/.claude-plugin/icon.png \
  || fail "assets/icon.png and plugins/ccreward/.claude-plugin/icon.png differ: copy one over the other"

echo "Manifests OK (version $version)"

[ "${1:-}" = "--check" ] && exit 0

# 4. Stage and check nothing private slipped in.
stage=dist/ccreward-openai
rm -rf dist && mkdir -p "$stage"
cp plugin.json mcp.json "$stage/"
cp -R assets openai/skills "$stage/"
find "$stage" -name '.DS_Store' -delete
dotfiles=$(find "$stage" -mindepth 1 -name '.*')
[ -z "$dotfiles" ] || fail "dotfiles in bundle: $dotfiles"

zip_name="ccreward-openai-$version.zip"
(cd dist && zip -rq "$zip_name" ccreward-openai)
echo "Built dist/$zip_name"

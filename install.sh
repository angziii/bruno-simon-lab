#!/usr/bin/env bash
set -euo pipefail

PLUGIN_NAME="bruno-simon-method"
REPO_URL="${BRUNO_SIMON_METHOD_REPO:-https://github.com/angziii/bruno-simon-lab.git}"
INSTALL_ROOT="${BRUNO_SIMON_METHOD_INSTALL_ROOT:-$HOME/plugins}"
PLUGIN_DIR="$INSTALL_ROOT/$PLUGIN_NAME"
MARKETPLACE_FILE="${BRUNO_SIMON_METHOD_MARKETPLACE:-$HOME/.agents/plugins/marketplace.json}"

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing required command: $1" >&2
    exit 1
  fi
}

require_command git
require_command python3

tmp_dir="$(mktemp -d)"
cleanup() {
  rm -rf "$tmp_dir"
}
trap cleanup EXIT

echo "Installing $PLUGIN_NAME from $REPO_URL"

git clone --depth 1 "$REPO_URL" "$tmp_dir/repo" >/dev/null

source_plugin="$tmp_dir/repo/plugins/$PLUGIN_NAME"
if [ ! -f "$source_plugin/.codex-plugin/plugin.json" ]; then
  echo "Could not find plugin manifest at plugins/$PLUGIN_NAME/.codex-plugin/plugin.json" >&2
  exit 1
fi

mkdir -p "$INSTALL_ROOT" "$(dirname "$MARKETPLACE_FILE")"
rm -rf "$PLUGIN_DIR"
cp -R "$source_plugin" "$PLUGIN_DIR"

python3 - "$MARKETPLACE_FILE" <<'PY'
import json
import pathlib
import sys

marketplace_path = pathlib.Path(sys.argv[1]).expanduser()
plugin_name = "bruno-simon-method"
entry = {
    "name": plugin_name,
    "source": {
        "source": "local",
        "path": f"./plugins/{plugin_name}",
    },
    "policy": {
        "installation": "AVAILABLE",
        "authentication": "ON_INSTALL",
    },
    "category": "Developer Tools",
}

if marketplace_path.exists():
    try:
        data = json.loads(marketplace_path.read_text())
    except json.JSONDecodeError as exc:
        raise SystemExit(f"Invalid JSON in {marketplace_path}: {exc}") from exc
else:
    data = {
        "name": "local",
        "interface": {
            "displayName": "Local Plugins",
        },
        "plugins": [],
    }

if not isinstance(data, dict):
    raise SystemExit(f"{marketplace_path} must contain a JSON object")

data.setdefault("name", "local")
interface = data.setdefault("interface", {})
if not isinstance(interface, dict):
    raise SystemExit(f"{marketplace_path}: interface must be an object")
interface.setdefault("displayName", "Local Plugins")

plugins = data.setdefault("plugins", [])
if not isinstance(plugins, list):
    raise SystemExit(f"{marketplace_path}: plugins must be an array")

data["plugins"] = [
    item for item in plugins
    if not (isinstance(item, dict) and item.get("name") == plugin_name)
]
data["plugins"].append(entry)

marketplace_path.write_text(json.dumps(data, indent=2) + "\n")
PY

echo "Installed plugin to $PLUGIN_DIR"
echo "Updated marketplace at $MARKETPLACE_FILE"
echo "Restart or refresh Codex, then use \$bruno-creative-project-director or \$bruno-portfolio-builder."

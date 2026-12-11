#!/usr/bin/env bash
# Print a short, Slack-ready release note for a plugin, taken from its entry in VERSIONS.md.
# Usage: scripts/release-note.sh <plugin> [version]     (default: the plugin's current version)
#
# The note is built from the changelog entry's bullets of the form "- **Label**: one plain sentence".
# Other bullets in the entry are technical detail and are left out.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
exec python3 -I - "${1:?usage: release-note.sh <plugin> [version]}" "${2:-}" <<'PY'
import json, re, sys
plugin, version = sys.argv[1], sys.argv[2]
if not version:
    version = json.load(open(f"plugins/{plugin}/.claude-plugin/plugin.json"))["version"]
market = json.load(open(".claude-plugin/marketplace.json"))["name"]
text = open("VERSIONS.md", encoding="utf-8").read()
m = re.search(rf"^### {re.escape(plugin)} {re.escape(version)} .*?\n(.*?)(?=^### |^## |\Z)", text, re.S | re.M)
if not m:
    sys.exit(f"ERROR: no changelog entry '### {plugin} {version}' in VERSIONS.md")
bullets = [l for l in m.group(1).split("\n") if re.match(r"^- \*\*[^*]+\*\*: ", l)]
if not bullets:
    sys.exit(f"ERROR: the {plugin} {version} entry has no release-note bullets. Add lines like '- **Label**: one plain sentence.'")
names = {"playbooks": "Playbooks", "cti": "CTI"}
print(f":wave: {names.get(plugin, plugin)} plugin {version} is out\n")
for b in bullets:
    print("•" + b[1:])
print(f"\nUpdate: Settings → Plugins → update the `{market}` marketplace, then `{plugin}`, and start a new session.")
PY

# Dataminr CTI Skills

Claude, Codex & GitHub Copilot skills for threat intelligence work on the Dataminr/ThreatConnect TIP platform: intel lookup, playbook and agent building, QA and automation. Published as a plugin marketplace with plugins grouped by topic (`playbooks` and `cti`).

Currently functional in:
- Claude Code
- ChatGPT Codex
- GitHub Copilot

## Plugins and skills

Skills are grouped into plugins by topic. Install a plugin to get all of its skills.

- **`playbooks`**: build, explore, test and QA TIP Playbooks and agents.
- **`cti`**: cyber threat intelligence skills for the TIP - this works great with the TIP MCP server, also used by the playbook skills to help with data lookups

| Skill | Plugin | What it does |
|---|---|---|
| `intel-lookup` | `cti` | Natural-language lookup and reporting over the TIP via the Dataminr ATIP MCP server or API |
| `playbook-builder` | `playbooks` | Build, push and live-test Playbooks from their JSON definition |
| `playbook-explorer` | `playbooks` | Retrieve, explain, audit and diff Playbooks |
| `playbook-qa` | `playbooks` | QA agent-based playbooks across every trigger pathway |
| `playbook-eval` | `playbooks` | Design and run agent evals, review model choice per job, find agentic efficiencies |
| `jmespath-assistant` | `playbooks` | JMESPath help scoped to TIP Playbooks |

The playbook skills name each other, so the LLM hands off between them in one conversation.

## Requirements

- Claude Code, ChatGPT Codex or GitHub Copilot
- Access to a Dataminr TIP instance, with an API key `(if doing playbooks)` or the Dataminr ATIP MCP connector. Keep keys in local files such as `.env_<instance>` outside this repo; never commit them.
- Claude Browser Plugin installed and linked (used for UI testing)
  - `looking to enable other UI tools in future`

See `plugins/playbooks/README.md` and `plugins/cti/README.md` for exactly what each plugin calls and where credentials go.

Playbook skills can change a live instance. They ask for confirmation, back up before a push and can revert, but try them on a test instance first.

## Install

### Claude Code
```
- In Claude Desktop, go to Plugins (or Manage Plugins)
- + Add
- Add Marketplace
- Paste in ThreatConnect-Inc/skills
- Choose the plugins to install
```

OR

```
/plugin marketplace add ThreatConnect-Inc/skills
/plugin install playbooks@dataminr
/plugin install cti@dataminr
```

### ChatGPT Codex
```
- In ChatGPT Desktop, go to Settings
- Plugins
- + Add
- Add Marketplace
- Paste in ThreatConnect-Inc/skills
- Choose the plugins to install
```

### GitHub Copilot
```
- On the desktop app, go to Customize
- + Add
- Manage Marketplaces
- Add ThreatConnect-Inc/skills
- Search for "Dataminr" in the browse catalogue
- Install the plugins you want
```

If both plugins don't show after that, add the missing one directly:

```
- + Add
- Plugin
- playbooks@dataminr
  (or cti@dataminr, whichever plugin you don't see)
```


If using the `playbook` skills - you will need to create a `.env` file in the project folder which contains your TIP APIV2 key.
example .env file
```
TC_KEY=APIV2.........
```

You can get an APIV2 key by editing any API account in the TIP.

The marketplace is named `dataminr`; install each plugin as `<plugin>@dataminr`.

## Develop

Clone the repo and run `scripts/link-skills.sh` to symlink every skill in `plugins/` into `~/.claude/skills/` so edits are live in Claude Code. Run `./validate-skills.sh` and `scripts/scan-skills.sh` (a SkillSpector security scan) before committing. See `CONTRIBUTING.md` for conventions.

## Layout

```
.claude-plugin/marketplace.json     marketplace catalog
plugins/<plugin>/.claude-plugin/plugin.json
plugins/<plugin>/skills/<skill>/SKILL.md (+ references/, scripts/)
scripts/                            helpers (link-skills.sh, build-chat-zips.sh)
validate-skills.sh                  repo checks
VERSIONS.md                         plugin versions and changelog
```

## License

Apache License 2.0. See `LICENSE`.

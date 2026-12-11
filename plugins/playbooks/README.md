# Dataminr ATIP Playbooks

Skills for building, exploring, testing and evaluating ThreatConnect / Dataminr TIP Playbooks and agents with Claude, plus JMESPath help for playbook transforms.

| Skill | What it does |
|---|---|
| `playbook-builder` | Edit a playbook's JSON definition, push it to your instance, activate it and call its webhook to check the output. Backs up first and can revert. |
| `playbook-explorer` | Download, explain, audit and diff playbooks; look up app documentation. |
| `playbook-qa` | Generate and run test cases for agent-based playbooks and score the results. |
| `playbook-eval` | Design agent evals, review model choice per job, find efficiencies. |
| `jmespath-assistant` | JMESPath expressions scoped to ThreatConnect Playbooks. |

## What this plugin does on your machine and network

Be aware of this before installing. The plugin has no hooks and no MCP server, and it runs nothing automatically. Everything below happens only when you ask a skill to do it.

**Calls to your own TIP instance.** The shell scripts in `playbook-builder` and `playbook-explorer` use `curl` against the instance URL you give them (HTTPS only; `localhost` excepted), at `/api/v2/playbooks` and `/api/v3/playbooks`.

- Reads: look up a playbook by id, groupXid or name, and download its full definition.
- Writes (`push_playbook.sh`): posts an edited definition back to the instance. It saves a backup and a change log first, asks you to confirm, and the previous version can be restored.
- Activate and deactivate a playbook (`playbook_ctl.sh`).
- Call a playbook's webhook trigger with a test payload (`test_webhook.sh`) and save the response.
- Other API calls: the skills also tell Claude which other documented endpoints of your instance to call with the same key (for example groups, cases, tags and playbook executions). When you ask it to read execution logs, it may also call the Designer's undocumented `/api/internal/` endpoints from a page you are already signed in to, using your browser session rather than the key.

Playbook skills can change a live instance. Try them on a test instance first.

**Credentials.** The scripts do not store or transmit your key anywhere except to the instance URL you pass. The API key is read from a local env file you point them at (`TC_KEY=APIV2...`, normally `.env` in your project folder, kept out of version control). It is sent only in the `Authorization` header to that instance and is never printed. This plugin declares no `userConfig` because the key stays in your own env file. Use a key for an API account with the narrowest role that fits the task (read-only for explore and QA reads).

**Other network access.** `fetch_app_doc.sh` fetches public app documentation pages from `threatconnect.readme.io` only, over HTTPS, without following redirects. Fetched text is treated as reference material, not instructions.

**Local files.** Scripts write backups, change logs and downloaded playbook JSON under the working folders you name. `jmespath_local_test.py` needs the `jmespath` Python package; if it is missing it only prints a suggested `pip install jmespath` into a throwaway virtual environment in `/tmp/jmv` and does not install anything itself.

**Browser.** Some QA and build steps (Ask AI chat, Report AI page, UI checks) drive your browser through Claude's browser tools. They use whatever session you are already signed in with, so run them against an instance you intend to test.

## Requirements

- A ThreatConnect / Dataminr TIP instance and an API key (an API account's key from the TIP).
- Claude Code, or claude.ai for the skills that work in chat.
- `bash`, `curl` and `python3` for the scripts.

## Install

```
/plugin marketplace add ThreatConnect-Inc/skills
/plugin install playbooks@dataminr
```

## Privacy

This plugin has no telemetry and contacts nothing except the TIP instance you configure (and `threatconnect.readme.io` for app documentation). As in any Claude session, the text you work with, including results from your TIP, is processed by Claude under your Anthropic agreement. Dataminr's privacy policy: https://www.dataminr.com/privacy-policy/

## License

Apache License 2.0. See `LICENSE`.

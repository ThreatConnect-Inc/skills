# Versions

Skills are grouped into plugins by topic. Each plugin is versioned with semver in its `.claude-plugin/plugin.json`: patch = wording or small learnings, minor = new capability or new skill, major = behaviour change. This file indexes the plugins and their skills and holds the changelog. `./validate-skills.sh` fails if a plugin row here disagrees with `plugin.json`.

Release pass: bump `plugin.json`, update the plugin row and the rows of the skills that changed (version and date), add a changelog entry at the top, run `./validate-skills.sh`, commit. Every entry starts with 2 to 5 release-note bullets of the form `- **Label**: one plain sentence.` (what changes for the user, no jargon); other bullets are technical detail. `scripts/release-note.sh <plugin>` turns the release-note bullets into a Slack-ready note.

## Plugins

| Plugin | Version | Last updated |
|---|---|---|
| `cti` | 0.4.2 | 2026-12-11 |
| `playbooks` | 0.5.3 | 2026-12-11 |

## Skills

| Skill | Version | Last updated | Plugin |
|---|---|---|---|
| `intel-lookup` | 0.1.2 | 2026-10-29 | `cti` |
| `playbook-builder` | 0.3.0 | 2026-12-08 | `playbooks` |
| `playbook-explorer` | 0.2.3 | 2026-12-10 | `playbooks` |
| `playbook-qa` | 1.3.3 | 2026-12-10 | `playbooks` |
| `playbook-eval` | 0.1.0 | 2026-11-19 | `playbooks` |
| `jmespath-assistant` | 0.1.1 | 2026-11-19 | `playbooks` |

## Changelog

Newest first.

### cti 0.4.2 — 2026-12-11
- **Friendlier names**: the plugins now show in the marketplace as Dataminr ATIP Playbooks and Dataminr ATIP CTI. Install and slash-command names are unchanged.
- Skills unchanged.

### playbooks 0.5.3 — 2026-12-11
- **Friendlier names**: the plugins now show in the marketplace as Dataminr ATIP Playbooks and Dataminr ATIP CTI. Install and slash-command names are unchanged.
- Skills unchanged.

### cti 0.4.1 — 2026-12-11
- **Marketplace prep**: a small series of changes to support the Anthropic Marketplace listing, such as updated READMEs, the Dataminr logo in each plugin and new license files.
- Skills unchanged.

### playbooks 0.5.2 — 2026-12-11
- **Marketplace prep**: a small series of changes to support the Anthropic Marketplace listing, such as updated READMEs, the Dataminr logo in each plugin and new license files.
- Skills unchanged.

### playbooks 0.5.1 — 2026-12-10
- **Newest app versions**: the review checklist now flags older app versions and includes a JMESPath v2.0 → v3.0 upgrade recipe.
- **Dates**: better handling of questions like "this year" or "last quarter" in query-rewrite steps.
- **App versions after a build**: the playbook diff doesn't show app-version changes, so it now checks them after a build to make sure the expected versions are in place.
- `playbook-explorer` 0.2.3: ARCH-8 (use the newest version of every app, with the JMESPath v2.0 to v3.0 recipe); LLM-10 (date handling for query-rewrite steps); a gotcha that the diff does not show app-version changes.
- `playbook-qa` 1.3.3: a harness that pins the agent bypasses the router, so also test through the normal Ask AI path; assert on intermediate parse-step output, not only the final answer.

### playbooks 0.5.0 — 2026-12-08
- `playbook-builder` 0.3.0: Step 0 also asks for a new playbook's name and labels (with a skip option) and whether the user prefers readable utility apps over compact JMESPath; a rule to stop and ask mid-build instead of trying alternatives; new `references/layout.md` (job positions, branching and iterator layout; untested convention).
- `playbook-explorer` 0.2.2: ARCH-7 (single simple operations use a native utility app) in the review checklist; String / Array Operations entry in the app cheatsheet.

### playbooks 0.4.1 — 2026-11-19
- `playbook-builder` 0.2.1: new `references/agent_capabilities.md` (agent tools, Knowledge items and the AI Hybrid Search step, and when to use which); Iterator wiring recipe pointer; Timer-trigger create shape (Quartz cron).
- `playbook-explorer` 0.2.1: Iterator wiring recipe, JMES-5 (set difference via `group_by`) and ARCH-6 (scheduled lookback) in the review checklist, AI Hybrid Search app details.

### playbooks 0.4.0 — 2026-11-19
- New skill `playbook-eval`: design agent evals up front, set up a regression/quality/reliability framework with an LLM judge, review model tier per job against public benchmarks you supply (`model_compare.py`, `job_inventory.py`), and find efficiencies.
- `playbook-builder` 0.2.0: new Step 0 asks the user to confirm direction before building (restate the goal, label assumptions that came from history or defaults, one round of questions, pauses after the proposed job graph and before the first push). Also: activate by draft id, queue wait vs run time, reading the raw Knowledge an agent received, learning an unfamiliar app's parameters.
- `playbook-explorer` 0.2.0: `fetch_app_doc.sh` and a cached index of Playbook apps from the public docs catalog for apps not yet in the cheatsheet; asks about scope when a request is vague; agent API tool URL rule, AI Search app, Datetime offsets, LLM-10 search-then-answer practice.
- `playbook-qa` 1.3.2: report-quality judging rubric, webhook-harness-first answer runs with a chat API fallback, load-safe timing, cases from real usage; the retrieval-evaluation adapter moved to `references/retrieval_eval_adapter.md`.
- `jmespath-assistant` 0.1.1: newest-N `sort_by` example.
- Hardening from the SkillSpector scan: the builder and explorer scripts that send the API key require an `https://` base URL (localhost excepted), and `fetch_app_doc.sh` only fetches pages on the public ThreatConnect docs host, over https, with a note that fetched text is reference, not instructions.

### cti 0.4.0 — 2026-10-29
- **Dataminr ATIP MCP**: the bundled server is now named `dataminr-atip`, so its tools use the `mcp__plugin_cti_dataminr-atip__*` prefix. Update any saved permissions.
- **Search**: added dataminr, cyber and threat intelligence keywords.
- The bundled MCP server is now named `dataminr-atip` (was `threatconnect`), shown as Dataminr ATIP. Its tools are now `mcp__plugin_cti_dataminr-atip__*`; update any saved permissions or references to the old prefix.
- Added search keywords: dataminr, cyber, threat intelligence.

### playbooks 0.3.1 — 2026-10-29
- Added search keywords: dataminr, cyber, threat intelligence.
- The builder and explorer skills mention the plugin's MCP tool prefix alongside the hand-added one.

### playbooks 0.3.0 — 2026-10-29
- Renamed for clarity. Skills are now `playbook-builder`, `playbook-explorer`, `playbook-qa` and `jmespath-assistant` (were `dataminr-playbook-*` and `tc-jmespath-assistant`); the plugin is `playbooks` (was `dataminr-playbooks`). Install it as `playbooks@dataminr`.
- Added `playbook-builder/references/execution_logs.md` and updated the builder, explorer and QA skills to read execution logs when needed.

### cti 0.3.0 — 2026-10-29
- Renamed: the plugin is `cti` (was `dataminr-cti`) and the lookup skill is `intel-lookup` (was `tip-intel-lookup`). Install it as `cti@dataminr`. The bundled MCP server tools are now `mcp__plugin_cti_threatconnect__*`.
- Bundles the TIP MCP server, configured with the instance hostname and an API token.

### playbooks 0.2.0 — 2026-10-28
- Regrouped (then named `dataminr-playbooks`): the playbook builder, explorer and QA skills and the JMESPath assistant now ship together in one plugin. Skill content is unchanged.

### cti 0.2.0 — 2026-10-28
- Regrouped (then named `dataminr-cti`): the intel lookup skill now ships in this plugin, which is the home for future CTI skills. Skill content is unchanged.

## Earlier history (before skills were grouped into plugins)

### dataminr-playbook-qa 1.3.1 — 2026-10-27
- Anonymised for publication: internal hostnames, instance names, ids, report and owner names, env-file names and local paths replaced with placeholders. Technical content of worked examples kept.

### dataminr-playbook-explorer 0.1.2 — 2026-10-27
- Anonymised for publication: internal hostnames, instance names, ids, report and owner names, env-file names and local paths replaced with placeholders. Technical content of worked examples kept.

### dataminr-playbook-builder 0.1.2 — 2026-10-27
- Anonymised for publication: internal hostnames, instance names, ids, report and owner names, env-file names and local paths replaced with placeholders. Technical content of worked examples kept.
- `example_build_playbook.py` takes its working folders from `PLAYBOOK_WORKDIR` and `PLAYBOOK_EXPORT_DIR`.

### tip-intel-lookup 0.1.1 — 2026-10-27
- Anonymised for publication: internal hostnames, instance names, ids, report and owner names, env-file names and local paths replaced with placeholders. Technical content of worked examples kept.

### dataminr-playbook-qa 1.3.0 — 2026-10-26
- Added section 2.2 (follow-up offers and actions started from chat) and section 16 (script-first, subagents-for-flagged-items QA campaigns).
- Added `references/retrieval_eval.py`.

### dataminr-playbook-explorer 0.1.1 — 2026-10-26
- Synced latest reference updates: Regex Operations, Cache Store/Lookup, Build JSON, native-trigger batch reliability, JSON-8 self-check pitfall, disabled template jobs, per-instance app versions.
- Shortened the description to the 1024-character limit.

### dataminr-playbook-builder 0.1.1 — 2026-10-26
- Synced latest learnings: retrieval-eval echo harness, offer/follow-up flow with Cache Store and case creation, JSON-escaping, disabled template jobs, per-instance app versions, concurrent-load diagnosis worked examples.

### tip-intel-lookup 0.1.0 — 2026-10-22
- Initial import.

### tc-jmespath-assistant 0.1.0 — 2026-10-22
- Initial import.

### dataminr-playbook-builder, dataminr-playbook-explorer, dataminr-playbook-qa 0.1.0 / 0.1.0 / 1.2.0 — 2026-10-22
- Initial import.

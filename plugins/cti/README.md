# Dataminr ATIP CTI

Cyber threat intelligence skills for a Dataminr / ThreatConnect TIP: ask Claude in plain language about CVEs, threat actors, malware, campaigns and IOCs held in your instance, check PIR matches and industry or country impact, and turn results into briefs.

| Skill | What it does |
|---|---|
| `intel-lookup` | Natural-language lookup, triage and reporting over the intelligence in your TIP. Read-only. |

## What this plugin connects to

The plugin bundles one MCP server, `dataminr-atip`, defined in `.mcp.json`. It connects over HTTPS to `https://<your-host>/api/v3/mcp`, the Dataminr ATIP (Agentic TIP) MCP endpoint of **your own** TIP instance. The host is different for every customer, so you enter it when you enable the plugin; nothing is hard-coded.

When you enable the plugin Claude asks for two settings (`userConfig`):

- **Instance hostname**, for example `yourinstance.threatconnect.com`, without `https://`.
- **API token**, marked `sensitive` in the plugin manifest, so Claude treats it as a secret and it is never written to the plugin files. Use a read-only role: `intel-lookup` only reads.

The skills query only that server, and only when you ask a threat-intelligence question. `intel-lookup` is MCP-only today; a direct-API fallback is documented in its references but not used by any workflow. The plugin runs no scripts and has no hooks.

## Requirements

- A Dataminr ATIP / ThreatConnect instance with the MCP endpoint enabled, and an API token.
- Claude Code or the Claude desktop app.

## Install

```
/plugin marketplace add ThreatConnect-Inc/skills
/plugin install cti@dataminr
```

## Privacy

This plugin has no telemetry and contacts nothing except the TIP instance you configure. As in any Claude session, the text you work with, including results from your TIP, is processed by Claude under your Anthropic agreement. Dataminr's privacy policy: https://www.dataminr.com/privacy-policy/

## License

Apache License 2.0. See `LICENSE`.

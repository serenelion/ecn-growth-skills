# ecn-growth-skills

The open-source growth skills library for regenerative enterprises.

Twelve skills that turn any MCP-capable AI (Claude Code, Cursor, OpenCode, ChatGPT, Grok) into a growth partner for your regenerative business. Each skill is a self-contained Markdown/YAML playbook you drop into your agent's skills directory.

**Open source (MIT)** · Zero runtime coupling · Community Edition (full hosted platform) coming in v4.1.

## What's in here

| Skill | One-line purpose |
|-------|-----------------|
| `onboarding-with-earth-care-network` | End-to-end onboarding over MCP |
| `refining-your-icp` | Sharpen your ideal customer profile into a testable beachhead |
| `finding-buying-signals` | Monitor and route buying signals into your pipeline |
| `running-growth-experiments` | Turn Growth Plan recommendations into armed automations |
| `refine-growth-plan` | Revise an existing plan without starting over |
| `draft-outreach` | Write outreach from real signals, with two-gate approval |
| `journal-strategic-planning` | Content strategy that supports sales without generic promotion |
| `journal-content-research` | Source-backed research briefs before writing |
| `journal-content-writing` | Draft, review, and publish grounded journal articles |
| `grow-my-directory` | Explore and refer regenerative businesses |
| `enterprise-sales-context-interview` | Capture accurate sales context |
| `setup-ambassador-program` | Configure affiliate/commission terms |

## Install (1 minute)

### Claude Code

```bash
cp -R skills/* ~/.claude/skills/
```

Then in any Claude Code session: `use the onboarding-with-earth-care-network skill`

### Cursor

```bash
cp -R skills/* ~/.cursor/skills/
```

### Any MCP-capable agent

Drop the `skills/` directory contents into your agent's skill directory and reference them by `name:` from the YAML frontmatter.

## Connect to Earth Care Network (optional)

To use the skills against your real workspace, connect the Earth Care Network MCP connector:

- **Server URL:** `https://www.earthcare.network/mcp/`
- **Auth:** One OAuth sign-in — no API key to paste.

Full per-client instructions: [earthcare.network/docs/mcp](https://www.earthcare.network/docs/mcp#connect-your-ai)

## License

**MIT** — see [`LICENSE`](./LICENSE). These skill markdown files are intentionally permissive so you can copy, adapt, and redistribute them. The Earth Care Network hosted platform they connect to remains AGPLv3 + commercial licensing; this repository does not relicense the platform.

## Contributing

See [`CONTRIBUTING.md`](./CONTRIBUTING.md). Each skill is a Markdown file with YAML frontmatter — PRs welcome for new skills, corrections, or translation packs.

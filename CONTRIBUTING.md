# Contributing to ecn-growth-skills

Thanks for contributing. The goal is a library of plain-language growth skills that any regeneration-minded operator can drop into their agent and get immediate value.

## How skills work

Each skill is a directory under `skills/` containing a single `SKILL.md`:

```
skills/
├── refining-your-icp/
│   └── SKILL.md    # YAML frontmatter + body
```

The `SKILL.md` format:

```yaml
---
name: refining-your-icp
description: One-line summary of what this skill does
---

# Skill Title

Body — plain English, no code, no secrets.
```

## Adding a skill

1. Create `skills/<skill-name>/SKILL.md` following the format above.
2. Add a row to the table in `README.md`.
3. Open a PR. One human review, then merge.

## Guidelines

- **Plain English first.** No jargon that only insiders would decode.
- **No secrets, no credentials, no embedded keys.** Skills are instructions, not code.
- **Portable.** A skill should work against any MCP-connected ECN workspace — not hard-code internal URLs or tooling beyond the public MCP surface (`www.earthcare.network/mcp/`).
- **Bounded.** Each skill does one job. If it needs two, split it.
- **Honesty.** If a step might fail, say so. Don't invent outcomes.

## License

By contributing, you agree your changes are licensed under MIT (same as the repo). See `LICENSE`.

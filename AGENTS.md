# Agent instructions (church-tech)

**Compound Engineering** skills are installed **globally** for Cursor at `~/.cursor/skills/` (see `~/.cursor/scripts/vendor-compound-engineering-global.sh`). They apply in **every** repository unless you override with project-local `.cursor/skills/`.

## Workflows

Prefer **`ce-plan`** → **`ce-work`** → **`ce-code-review`** when appropriate; other skills follow each `SKILL.md` under `~/.cursor/skills/`.

## Refresh / upgrade skills

```bash
ce-skills-update
# or
~/.cursor/scripts/vendor-compound-engineering-global.sh
```

Pin another release: `COMPOUND_ENGINEERING_VERSION=compound-engineering-v3.x.y ce-skills-update`

## Optional

- Cursor marketplace: `/add-plugin compound-engineering` (can complement global skills).
- OpenCode etc.: `bunx @every-env/compound-plugin install compound-engineering --to opencode` (requires Bun).

Upstream license: `~/.cursor/third-party/compound-engineering/LICENSE`.

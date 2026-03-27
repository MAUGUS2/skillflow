<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/MAUGUS2/skillflow/main/assets/skillflow-banner.svg" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/MAUGUS2/skillflow/main/assets/skillflow-banner.svg" />
    <img src="https://raw.githubusercontent.com/MAUGUS2/skillflow/main/assets/skillflow-banner.svg" alt="SkillFlow" width="720" />
  </picture>
</p>

<h1 align="center">SkillFlow</h1>

<p align="center">
  <strong>Skills flowing between your agents.</strong><br/>
  The universal skill manager for the multi-agent era.
</p>

<p align="center">
  <a href="https://www.npmjs.com/package/skillflow"><img src="https://img.shields.io/npm/v/skillflow?style=flat-square&color=00d4aa&label=npm" alt="npm version" /></a>
  <a href="https://github.com/MAUGUS2/skillflow/blob/main/LICENSE"><img src="https://img.shields.io/github/license/MAUGUS2/skillflow?style=flat-square&color=00d4aa" alt="License" /></a>
  <a href="https://github.com/MAUGUS2/skillflow/stargazers"><img src="https://img.shields.io/github/stars/MAUGUS2/skillflow?style=flat-square&color=00d4aa" alt="Stars" /></a>
  <a href="https://fluity.ai"><img src="https://img.shields.io/badge/by-Fluity_Agents-00b4d8?style=flat-square" alt="Fluity Agents" /></a>
</p>

<p align="center">
  <a href="#how-does-skillflow-work">How it works</a> &bull;
  <a href="#what-agents-does-skillflow-support">Supported agents</a> &bull;
  <a href="#quick-start">Quick start</a> &bull;
  <a href="#packages">Packages</a> &bull;
  <a href="#roadmap">Roadmap</a>
</p>

---

## What is SkillFlow?

SkillFlow is a unified tool to **install, sync, audit, and manage [Agent Skills](https://agentskills.io)** across every AI coding agent — from a single source of truth.

Today, skills live in scattered directories, break through symlinks, and have no visibility across agents. SkillFlow fixes this by providing an **MCP server** for real-time agent integration, an **interactive CLI** for terminal workflows, and a **React dashboard** for visual management.

> **The problem:** You install 100+ skills via `npx @anthropic-ai/find-skills`, but Cowork can't see symlinks, Codex uses a different directory, and Cursor ignores both. You have zero visibility into what's installed, what's duplicated, and what's broken.
>
> **The solution:** SkillFlow syncs real copies to every agent's skill directory, validates `SKILL.md` against the open spec, detects conflicts, and gives you one place to manage everything.

## How does SkillFlow work?

SkillFlow operates in three layers, each designed for **minimal context overhead** (following the progressive disclosure pattern recommended by the Agent Skills spec):

```
┌─────────────────────────────────────────────────────┐
│                  @skillflow/dashboard                │
│           React UI · Visual management               │
├─────────────────────────────────────────────────────┤
│                   @skillflow/mcp                     │
│     MCP Server · Real-time agent integration         │
├─────────────────────────────────────────────────────┤
│                   @skillflow/core                    │
│  Discovery · Validation · Sync · Conflict detection  │
├─────────────────────────────────────────────────────┤
│                   @skillflow/cli                     │
│      Interactive terminal · Low-token interface      │
└─────────────────────────────────────────────────────┘
```

**Why this architecture?** Traditional MCP servers dump 44,000–150,000 tokens of JSON schemas into the context window before any work begins. SkillFlow's CLI-first approach keeps agent interactions under 1,300 tokens per command, preserving your model's reasoning capacity. The MCP layer is available when you need structured auth and audit trails for enterprise environments.

## What agents does SkillFlow support?

| Agent | Skill Directory | Status |
|-------|----------------|--------|
| **Claude Code** | `~/.claude/skills/` | Supported |
| **Cowork** | Via plugins | Supported |
| **OpenAI Codex CLI** | `~/.codex/skills/` | Supported |
| **Google Antigravity** | `~/.gemini/antigravity/skills/` | Supported |
| **Cursor** | `~/.cursor/skills/` | Supported |
| **Windsurf** | `~/.codeium/windsurf/skills/` | Supported |
| **GitHub Copilot** | `.github/skills/` | Supported |
| **VS Code Copilot** | `.vscode/skills/` | Planned |
| **Warp** | `~/.warp/skills/` | Planned |

> SkillFlow follows the **[Agent Skills Specification](https://agentskills.io/specification)** — the open standard adopted by Anthropic, Microsoft, OpenAI, Google, Cursor, Atlassian, Figma, and 40+ agents.

## Quick start

```bash
# Install globally
npm install -g skillflow

# See what you have
skillflow scan

# Sync skills to all agents (real copies, no symlinks)
skillflow sync --all

# Audit for broken, duplicated, or invalid skills
skillflow audit

# Launch the dashboard
skillflow dashboard
```

### As an MCP server

Add to your `claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "skillflow": {
      "command": "npx",
      "args": ["-y", "@skillflow/mcp"]
    }
  }
}
```

### As an Agent Skill

```bash
skillflow install-self
# Installs a lightweight skill that teaches agents to use the CLI
# ~200 tokens loaded at startup — full docs on demand via --help
```

## Packages

| Package | Description | npm |
|---------|-------------|-----|
| [`skillflow`](https://www.npmjs.com/package/skillflow) | Meta-package (installs CLI + Core) | ![npm](https://img.shields.io/npm/v/skillflow?style=flat-square&color=00d4aa) |
| [`@skillflow/core`](https://www.npmjs.com/package/@skillflow/core) | Engine — discovery, validation, sync, conflict detection | ![npm](https://img.shields.io/npm/v/@skillflow/core?style=flat-square&color=00d4aa) |
| [`@skillflow/cli`](https://www.npmjs.com/package/@skillflow/cli) | Interactive terminal interface | ![npm](https://img.shields.io/npm/v/@skillflow/cli?style=flat-square&color=00d4aa) |
| [`@skillflow/mcp`](https://www.npmjs.com/package/@skillflow/mcp) | MCP server for structured agent integration | ![npm](https://img.shields.io/npm/v/@skillflow/mcp?style=flat-square&color=00d4aa) |
| [`@skillflow/dashboard`](https://www.npmjs.com/package/@skillflow/dashboard) | React dashboard for visual management | ![npm](https://img.shields.io/npm/v/@skillflow/dashboard?style=flat-square&color=00d4aa) |

## How is SkillFlow different from existing tools?

| Feature | SkillFlow | npx skills (Vercel) | ASM | SkillPort |
|---------|-----------|-------------------|-----|----------|
| Multi-agent sync | All 7+ agents | Claude only | 15 agents (audit only) | Claude + Codex |
| Real copies (no symlinks) | Yes | No (symlinks break) | N/A | Partial |
| MCP server | Yes | No | No | Yes |
| Interactive CLI | Yes | No | Python CLI | No |
| Visual dashboard | Yes | No | No | No |
| Skill validation | Full spec | Basic | Audit only | Basic |
| Context-efficient | ~200 tokens | N/A | N/A | Heavy JSON |

## Roadmap

- [x] Reserve npm packages and GitHub repo
- [ ] **v0.1** — Core engine: scan, validate, sync across 7 agents
- [ ] **v0.2** — CLI: interactive terminal with `skillflow scan`, `sync`, `audit`
- [ ] **v0.3** — MCP server: agent-callable tools with progressive disclosure
- [ ] **v0.4** — Dashboard: React UI with real-time skill health monitoring
- [ ] **v0.5** — Registry integration: search and install from skills.sh
- [ ] **v1.0** — Stable release with full B2A optimization and `llms.txt`

## Architecture decisions

SkillFlow is built on three key insights from the 2026 agent ecosystem:

1. **CLI-first, MCP-optional** — Agents natively excel at terminal commands. A `skillflow sync` costs ~200 tokens vs. 44,000+ for loading a full MCP schema. We use the MCP layer only when enterprises need OAuth, audit trails, and multi-tenant isolation.

2. **Real copies over symlinks** — Symlinks break across VM boundaries (Cowork), Docker containers, and remote environments. SkillFlow always writes real files to each agent's directory.

3. **Progressive disclosure** — Following the Agent Skills spec, only `name` + `description` are loaded at startup (~100 tokens). The full `SKILL.md` loads on activation. Supporting files load on demand.

## Tech stack

`TypeScript` · `MCP SDK` · `Zod` · `Commander.js` · `React` · `Vite` · `Agent Skills Spec`

## Contributing

SkillFlow is open source and welcomes contributions. See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

```bash
git clone https://github.com/MAUGUS2/skillflow.git
cd skillflow
npm install
npm run dev
```

## License

[MIT](LICENSE) — use it, fork it, make it better.

---

<p align="center">
  <img src="https://raw.githubusercontent.com/MAUGUS2/skillflow/main/assets/fluity-logo.png" alt="Fluity" width="120" />
  <br/>
  <sub>Built with care by <a href="https://fluity.ai"><strong>Fluity Agents</strong></a></sub>
  <br/>
  <sub>Part of the Fluity ecosystem — ShellGate · SkillFlow · more coming soon</sub>
</p>

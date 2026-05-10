# SCRIBE

**Self-hosted workspace UI for the LOGBOOK convention. Orchestrate AI
agents across your codebases.**

> Status: experimental, alpha · pre-1.0 · breaking changes likely

SCRIBE is a self-hosted workspace for solo developers who use AI agents
across multiple codebases. It consumes the [LOGBOOK](https://github.com/signalorange/logbook)
markdown convention to give you cross-project visibility, conversation
management, and capture, without locking your data into a proprietary
format. Your specs, ideas, and decisions stay in your git repos.

## Why SCRIBE

If you ship code with AI agents (Claude Code, Cursor, Aider, Goose),
you already know the friction: each project keeps its own scattered
mix of `TODO.md`, `AGENTS.md`, `CLAUDE.md`, half-written specs, and
ideas in notebooks the agent will never read. Switching between
projects means re-explaining context every time.

LOGBOOK fixes the convention. SCRIBE fixes the surface. It scans
your machine for repos with a `LOGBOOK.md`, gives you a dashboard
across them, opens feature specs side-by-side with their conversation
history, and lets you capture ideas in seconds (including from an
iOS Shortcut). Writes always flow back through the LOGBOOK skill or
an AI agent, never directly · so your repos stay portable.

SCRIBE is intentionally single-user and self-hosted for now. No SaaS,
no accounts, no telemetry. Run it on your laptop, point it at `~/code`,
and own everything.

## Architecture

SCRIBE sits in a strict three-layer model:

```
+--------------------------------------------+
|  Layer 3: Application                       |
|    SCRIBE (this repo) · Phoenix LiveView    |
|    Reads markdown, presents UI, invokes     |
|    agents. Never writes LOGBOOK directly.   |
+--------------------------------------------+
|  Layer 2: Skill                             |
|    logbook-skill · signalorange/logbook     |
|    Knows the convention. Performs all       |
|    LOGBOOK writes on behalf of agents.      |
+--------------------------------------------+
|  Layer 1: Storage                           |
|    Your git repos · LOGBOOK.md + LOGBOOK/   |
|    Plain markdown, portable, no lock-in.    |
+--------------------------------------------+
```

The separation between layers 2 and 3 is the project's defining
architectural commitment. SCRIBE renders. Skills and agents write.

## Quick start

> Docker compose coming soon. For now, the development workflow is:

```bash
mix deps.get
mix ecto.create
mix ecto.migrate
mix phx.server
```

Then open http://localhost:4000.

## Project scope

**Built for:** solo developers managing several concurrent codebases
with AI assistance, who already use (or want to use) the LOGBOOK
convention.

**MVP surfaces (in build order):**

1. Multi-project home · dashboard across all detected LOGBOOK projects
2. Project workspace · per-project view with active features
3. Feature workspace · per-feature view with conversations panel
4. Conversation interface · chat with Claude Code (ACP) and others
5. Capture inbox · quick capture endpoint, iOS Shortcut compatible

**Explicit non-goals (for now):** multi-tenancy, hosted SaaS,
native mobile app, replacing LOGBOOK as a format.

## Stack

- Elixir 1.17+ on OTP 27+
- Phoenix 1.8 with LiveView 1.0
- Postgres 16
- Oban for background jobs
- Tailwind CSS via the Phoenix asset pipeline

See [LOGBOOK.md](LOGBOOK.md) for conventions and reading order.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). By participating you agree
to the [Code of Conduct](CODE_OF_CONDUCT.md). Heads up: CI rejects
em-dashes in markdown · use commas, parentheses, or middle dots.

## License

[MIT](LICENSE) · Copyright (c) 2025 SignalOrange Inc. and Jacob Roy.

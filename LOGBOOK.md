# Project Harness

**SCRIBE** · Self-hosted workspace UI for the LOGBOOK convention
SignalOrange Inc. · Quebec, Canada
License: MIT

## Stack
- Elixir 1.17, OTP 27
- Phoenix 1.8, LiveView 1.0
- Postgres 16
- Oban for async/scheduled jobs
- Tailwind CSS, esbuild

## Conventions
- Strict Phoenix context boundaries
- No em-dashes anywhere (use middle dots, commas, parentheses)
- Functions under 20 lines, modules under 300 lines
- Errors as values; raise only at boundaries
- Test pyramid: unit > integration > LiveView > system

## Architecture commitment
SCRIBE never edits LOGBOOK files directly. It reads markdown to render
and invokes the logbook-skill or AI agents to write. This decoupling
preserves portability for users.

## Non-goals
- Multi-tenancy (single-user self-hosted at this stage)
- Replacing LOGBOOK as a format
- Hosting service (no signalorange-hosted SaaS planned for MVP)
- Mobile-native app (responsive web for v1)

## Reading order for any agent
1. This file
2. LOGBOOK/notes.md
3. LOGBOOK/features/<active>.md (matching the current branch)
4. Relevant code under lib/

## Writing guidance for agents
- Append to the active feature's Decisions section when making
  non-trivial design choices
- Propose notes.md additions for transferable learnings (do not
  modify directly)
- Never modify LOGBOOK/ideas.md (human-owned)

## Status
Active features: foundation, multi-project home, project workspace
Production deployed: no, pre-alpha

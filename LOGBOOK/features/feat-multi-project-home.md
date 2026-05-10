---
status: draft
branch: feat-multi-project-home
---

# Multi-project home

## Intent
Provide a dashboard listing all detected projects with LOGBOOK.md, with
quick stats and entry points to each project workspace. Solo developers
managing 5 or more concurrent projects need cross-project visibility
without context-switching to terminal.

## Plan
- [ ] Auto-discovery: scan a configured root path (e.g. ~/code) for repos
      with LOGBOOK.md and register them
- [ ] Project card component showing name, active feature count, idea
      count, last activity timestamp
- [ ] Project switching from sidebar
- [ ] Project tags/groups (client work, personal, experiment)
- [ ] Recent activity feed across all projects (last 10 events)
- [ ] Empty state with onboarding to add the first project

## Decisions
(none yet)

## Links
- LOGBOOK convention: https://github.com/signalorange/logbook

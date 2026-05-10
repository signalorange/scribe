---
status: draft
branch: feat-project-workspace
---

# Project workspace

## Intent
Per-project view that surfaces what matters right now in a single
project: active features, recent activity, idea count, and quick
navigation to each feature workspace. Replaces the current habit of
opening LOGBOOK.md, scanning features/, and tabbing through markdown.

## Plan
- [ ] Project header showing name, repo path, current branch, and stack
      summary parsed from LOGBOOK.md
- [ ] Active features list (status: active) with branch and last
      decision timestamp
- [ ] Draft features list (status: draft) collapsible
- [ ] Recent activity feed (commits, decisions appended, conversations)
      scoped to this project
- [ ] Quick links: open feature workspace, open in editor, open in
      terminal, view ideas
- [ ] Status filter and search across feature titles and intent

## Decisions
(none yet)

## Links
- LOGBOOK convention: https://github.com/signalorange/logbook

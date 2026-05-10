---
status: draft
branch: feat-feature-workspace
---

# Feature workspace

## Intent
Per-feature surface that renders the feature spec (intent, plan,
decisions, links) alongside its conversations panel and contextual
actions. The primary working surface once a developer is heads-down
on a feature.

## Plan
- [ ] Three-pane layout: spec (left), conversations list (center),
      active conversation thread (right) with collapsible panels
- [ ] Markdown rendering of feat-<slug>.md with frontmatter parsed and
      surfaced in a status pill
- [ ] Plan checklist with progress bar (read-only; agent-driven writes)
- [ ] Decisions log with append-only entry submission via agent
- [ ] Quick action: "ship feature" trigger that invokes the logbook
      skill workflow
- [ ] Inline edit forbidden by design; all writes route through agents

## Decisions
(none yet)

## Links
- LOGBOOK convention: https://github.com/signalorange/logbook

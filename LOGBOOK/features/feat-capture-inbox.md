---
status: draft
branch: feat-capture-inbox
---

# Capture inbox

## Intent
Make capturing an idea a sub-five-second action from anywhere: the
SCRIBE UI, a terminal command, or an iOS Shortcut. Captured ideas
land in a SCRIBE inbox, then route to the correct project's
LOGBOOK/ideas.md via the logbook skill (humans confirm the routing).

## Plan
- [ ] HTTP POST endpoint /capture accepting JSON {content, project_hint?}
- [ ] iOS Shortcut friendly: bearer-token auth, idempotency key support
- [ ] LiveView capture page with single textarea, autofocus, cmd-enter
      to submit
- [ ] Inbox view listing un-routed captures with project suggestion
      based on content (LLM-assisted)
- [ ] Routing flow: confirm project, invoke logbook skill capture-idea
      workflow, mark capture as routed
- [ ] Per-project routing rules (e.g. "anything mentioning meridian
      goes to meridian")

## Decisions
(none yet)

## Links
- LOGBOOK convention: https://github.com/signalorange/logbook
- Apple Shortcuts: https://support.apple.com/guide/shortcuts/

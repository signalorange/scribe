---
status: draft
branch: feat-conversation-interface
---

# Conversation interface

## Intent
Chat surface for AI agents scoped to a feature, with a pluggable
adapter for different harnesses. Claude Code via the Agent Client
Protocol (ACP) is the first integration; the design must accept
Cursor, Aider, Goose, and direct API clients without redesign.

## Plan
- [ ] Behaviour module defining the AgentRuntime contract (start,
      send_message, stream, stop)
- [ ] Claude Code ACP adapter as the first concrete implementation
- [ ] Streaming message rendering in LiveView with phx-update="stream"
- [ ] Message persistence (role, content, token counts, model)
- [ ] Conversation metadata: feature_id, harness, model, started_at
- [ ] Slash-command palette to invoke logbook skill workflows
      (capture idea, ship feature, archive feature)
- [ ] Per-conversation cost and token tracking surfaced in header

## Decisions
(none yet)

## Links
- LOGBOOK convention: https://github.com/signalorange/logbook
- Agent Client Protocol: https://agentclientprotocol.com/

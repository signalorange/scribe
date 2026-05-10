defmodule Scribe.AgentRuntime do
  @moduledoc """
  The AgentRuntime context.

  Pluggable adapter layer for AI coding harnesses. SCRIBE talks to
  Claude Code first via the Agent Client Protocol (ACP) but is
  designed so Cursor, Aider, Goose, or direct Anthropic API clients
  can be added without touching the LiveView or Conversations layer.

  This is the only context allowed to invoke processes that write
  LOGBOOK files. Writes go through the logbook skill or an agent
  instructed to use it; SCRIBE itself does not touch the markdown.

  Public surface:

    * `start_session/2`, `send_message/2`, `stop/1`
    * `register_adapter/2`, `list_adapters/0`
  """
end

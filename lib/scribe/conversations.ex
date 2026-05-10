defmodule Scribe.Conversations do
  @moduledoc """
  The Conversations context.

  Owns the persistence layer for agent chat sessions. A `Conversation`
  is scoped to a `Feature` and tracks which `harness` (claude_code_acp,
  cursor, aider, ...) and `model` produced it. Messages stream in via
  `Scribe.AgentRuntime` and are appended here.

  Public surface:

    * `list_conversations/1`, `get_conversation!/1`
    * `start_conversation/2`, `append_message/2`, `finish/1`
    * `stream_messages/1` (Phoenix.LiveView streaming)
  """
end

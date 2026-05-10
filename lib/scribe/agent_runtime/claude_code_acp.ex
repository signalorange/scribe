defmodule Scribe.AgentRuntime.ClaudeCodeAcp do
  @moduledoc """
  Placeholder adapter for Claude Code via the Agent Client Protocol.

  Will implement `Scribe.AgentRuntime.Behaviour` once the ACP transport
  is wired. For now this module is a stub so the rest of the system
  can compile and the routing layer can reference an adapter.
  """

  @behaviour Scribe.AgentRuntime.Behaviour

  @impl true
  def start_session(_opts), do: {:error, :not_implemented}

  @impl true
  def send_message(_session_id, _content), do: {:error, :not_implemented}

  @impl true
  def stop(_session_id), do: :ok
end

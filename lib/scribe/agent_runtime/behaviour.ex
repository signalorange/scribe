defmodule Scribe.AgentRuntime.Behaviour do
  @moduledoc """
  Behaviour any agent harness adapter must implement.

  Implementations are expected to be GenServer-backed, streaming
  assistant responses as `{:message_delta, conversation_id, chunk}`
  messages to the calling LiveView via PubSub.
  """

  @type session_id :: String.t()
  @type opts :: keyword()

  @callback start_session(opts) :: {:ok, session_id} | {:error, term()}
  @callback send_message(session_id, String.t()) :: :ok | {:error, term()}
  @callback stop(session_id) :: :ok
end

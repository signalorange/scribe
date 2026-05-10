defmodule ScribeWeb.ConversationLive do
  @moduledoc """
  Conversation interface (placeholder).

  Chat with AI agents using ACP for Claude Code. See
  LOGBOOK/features/feat-conversation-interface.md.
  """
  use ScribeWeb, :live_view

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok, assign(socket, conversation_id: id, page_title: "Conversation")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Conversation · {@conversation_id}
        <:subtitle>Coming soon · see LOGBOOK/features/feat-conversation-interface.md</:subtitle>
      </.header>
    </Layouts.app>
    """
  end
end

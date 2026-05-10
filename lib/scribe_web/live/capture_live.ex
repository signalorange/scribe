defmodule ScribeWeb.CaptureLive do
  @moduledoc """
  Capture inbox (placeholder).

  Quick capture endpoint for ideas, including iOS Shortcut compatibility.
  See LOGBOOK/features/feat-capture-inbox.md.
  """
  use ScribeWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Capture")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Capture
        <:subtitle>Coming soon · see LOGBOOK/features/feat-capture-inbox.md</:subtitle>
      </.header>
    </Layouts.app>
    """
  end
end

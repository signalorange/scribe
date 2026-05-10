defmodule ScribeWeb.ProjectLive do
  @moduledoc """
  Project workspace (placeholder).

  Per-project view with active features and recent activity. See
  LOGBOOK/features/feat-project-workspace.md.
  """
  use ScribeWeb, :live_view

  @impl true
  def mount(%{"slug" => slug}, _session, socket) do
    {:ok, assign(socket, slug: slug, page_title: "Project · #{slug}")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Project · {@slug}
        <:subtitle>Coming soon · see LOGBOOK/features/feat-project-workspace.md</:subtitle>
      </.header>
    </Layouts.app>
    """
  end
end

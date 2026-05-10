defmodule ScribeWeb.HomeLive do
  @moduledoc """
  Multi-project home (placeholder).

  Will list all detected LOGBOOK projects with quick stats. See
  LOGBOOK/features/feat-multi-project-home.md.
  """
  use ScribeWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "Projects")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Multi-project home
        <:subtitle>Coming soon · see LOGBOOK/features/feat-multi-project-home.md</:subtitle>
      </.header>

      <p class="mt-6 text-sm text-base-content/70">
        This surface will list every project on disk that has a <code>LOGBOOK.md</code>, with quick stats (active features, idea
        count, last activity) and links into each project workspace.
      </p>
    </Layouts.app>
    """
  end
end

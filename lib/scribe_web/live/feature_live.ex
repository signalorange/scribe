defmodule ScribeWeb.FeatureLive do
  @moduledoc """
  Feature workspace (placeholder).

  Per-feature view with conversations panel. See
  LOGBOOK/features/feat-feature-workspace.md.
  """
  use ScribeWeb, :live_view

  @impl true
  def mount(%{"slug" => slug, "feature_slug" => feature_slug}, _session, socket) do
    {:ok,
     assign(socket,
       slug: slug,
       feature_slug: feature_slug,
       page_title: "Feature · #{feature_slug}"
     )}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Feature · {@feature_slug}
        <:subtitle>Project: {@slug} · see LOGBOOK/features/feat-feature-workspace.md</:subtitle>
      </.header>
    </Layouts.app>
    """
  end
end

defmodule Scribe.Logbooks.Renderer do
  @moduledoc """
  Renders parsed LOGBOOK content to safe HTML for LiveView consumption.

  Wraps Earmark's HTML output with project-specific link rewriting
  (relative links inside LOGBOOK/ resolve to SCRIBE routes) and applies
  syntax highlighting hooks for code fences.
  """

  @spec to_html(any()) :: {:ok, String.t()} | {:error, term()}
  def to_html(_ast), do: {:error, :not_implemented}
end

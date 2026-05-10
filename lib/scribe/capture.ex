defmodule Scribe.Capture do
  @moduledoc """
  The Capture context.

  Ingests ideas from the SCRIBE UI, HTTP endpoint, and iOS Shortcut.
  Captured items live in SCRIBE's inbox until a human routes them to a
  project, at which point `Scribe.AgentRuntime` invokes the logbook
  skill's capture-idea workflow to append the entry to that project's
  `LOGBOOK/ideas.md`.

  Public surface:

    * `capture/1` (creates an inbox entry)
    * `list_inbox/0`, `mark_routed/2`
    * `suggest_project/1` (LLM-assisted routing hint)
  """
end

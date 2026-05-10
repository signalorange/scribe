defmodule Scribe.Logbooks do
  @moduledoc """
  The Logbooks context.

  Reads LOGBOOK markdown files and exposes them as structured data for
  rendering. Operates on absolute filesystem paths handed in by the
  Workspaces context. Never writes; all mutations route through
  `Scribe.AgentRuntime` and the logbook skill.

  Public surface:

    * `read_root/1` (parses LOGBOOK.md at repo root)
    * `read_feature/2` (parses LOGBOOK/features/feat-<slug>.md)
    * `read_ideas/1`, `read_notes/1`
    * `list_features/1` (filesystem scan of LOGBOOK/features/)
  """
end

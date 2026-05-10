defmodule Scribe.Workspaces do
  @moduledoc """
  The Workspaces context.

  Owns the canonical representation of projects and features as SCRIBE
  knows them. A `Project` is a locally cloned git repository containing
  a `LOGBOOK.md`. A `Feature` is the SCRIBE-side mirror of a single
  `LOGBOOK/features/feat-<slug>.md` file.

  This context is read-only against the filesystem. Mutations to the
  underlying markdown happen through `Scribe.AgentRuntime` (via the
  logbook skill), never here.

  Public surface:

    * `list_projects/0`, `get_project!/1`
    * `list_features/1`, `get_feature!/2`
    * `register_project/1`, `unregister_project/1`
    * `rescan_project/1` (triggers a logbook re-parse via Oban)
  """
end

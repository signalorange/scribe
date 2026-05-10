defmodule Scribe.GitOps do
  @moduledoc """
  The GitOps context.

  Thin wrapper around git CLI invocations for project-scoped
  operations: detecting the current branch, listing recent commits,
  watching for branch changes. Used by Workspaces to keep
  feature-to-branch mapping in sync.

  Reads only. Writes (commits, branches, merges) are driven by the
  developer or by agents through their own tooling, not by SCRIBE.

  Public surface:

    * `current_branch/1`, `recent_commits/2`
    * `branch_exists?/2`
  """
end

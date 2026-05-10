defmodule Scribe.Workspaces.Project do
  @moduledoc """
  A registered SCRIBE project: a locally cloned git repo with a
  `LOGBOOK.md` at its root.

  Identified by `slug` (derived from the repo directory name). Tracks
  `repo_path` (absolute path on disk), `default_branch`, and
  `last_scanned_at` for rescan scheduling.
  """

  use Ecto.Schema
  import Ecto.Changeset

  schema "projects" do
    field :name, :string
    field :slug, :string
    field :repo_path, :string
    field :default_branch, :string, default: "main"
    field :description, :string
    field :last_scanned_at, :utc_datetime_usec

    timestamps(type: :utc_datetime_usec)
  end

  def changeset(project, attrs) do
    project
    |> cast(attrs, [:name, :slug, :repo_path, :default_branch, :description, :last_scanned_at])
    |> validate_required([:name, :slug, :repo_path])
    |> unique_constraint(:slug)
    |> unique_constraint(:repo_path)
  end
end

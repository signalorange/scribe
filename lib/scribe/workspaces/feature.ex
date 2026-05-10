defmodule Scribe.Workspaces.Feature do
  @moduledoc """
  A SCRIBE mirror of a single `LOGBOOK/features/feat-<slug>.md` file.

  Status values mirror the LOGBOOK convention: `draft`, `active`,
  `shipped`, `abandoned`. The `branch` field matches the LOGBOOK
  frontmatter and is used to detect which feature is currently
  checked out in the project repo.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @statuses ~w(draft active shipped abandoned)

  schema "features" do
    field :slug, :string
    field :title, :string
    field :status, :string, default: "draft"
    field :branch, :string
    field :intent, :string
    field :markdown_path, :string
    field :last_decision_at, :utc_datetime_usec
    belongs_to :project, Scribe.Workspaces.Project

    timestamps(type: :utc_datetime_usec)
  end

  def changeset(feature, attrs) do
    feature
    |> cast(attrs, [
      :slug,
      :title,
      :status,
      :branch,
      :intent,
      :markdown_path,
      :last_decision_at,
      :project_id
    ])
    |> validate_required([:slug, :title, :branch, :project_id, :markdown_path])
    |> validate_inclusion(:status, @statuses)
    |> unique_constraint([:project_id, :slug])
  end
end

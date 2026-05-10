defmodule Scribe.Capture.Idea do
  @moduledoc """
  A single captured idea waiting in the SCRIBE inbox.

  `source` records the origin (`web`, `http`, `shortcut`, `cli`).
  `routed_at` and `routed_to_project_id` mark when (and where) the
  idea was promoted via the logbook skill.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @sources ~w(web http shortcut cli)

  schema "ideas" do
    field :content, :string
    field :source, :string, default: "web"
    field :captured_at, :utc_datetime_usec
    field :routed_at, :utc_datetime_usec
    field :idempotency_key, :string
    belongs_to :routed_to_project, Scribe.Workspaces.Project

    timestamps(type: :utc_datetime_usec)
  end

  def changeset(idea, attrs) do
    idea
    |> cast(attrs, [
      :content,
      :source,
      :captured_at,
      :routed_at,
      :idempotency_key,
      :routed_to_project_id
    ])
    |> validate_required([:content, :source, :captured_at])
    |> validate_inclusion(:source, @sources)
    |> unique_constraint(:idempotency_key)
  end
end

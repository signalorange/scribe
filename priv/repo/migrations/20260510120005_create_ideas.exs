defmodule Scribe.Repo.Migrations.CreateIdeas do
  use Ecto.Migration

  def change do
    create table(:ideas) do
      add :content, :text, null: false
      add :source, :string, default: "web", null: false
      add :captured_at, :utc_datetime_usec, null: false
      add :routed_at, :utc_datetime_usec
      add :idempotency_key, :string
      add :routed_to_project_id, references(:projects, on_delete: :nilify_all)

      timestamps(type: :utc_datetime_usec)
    end

    create unique_index(:ideas, [:idempotency_key], where: "idempotency_key IS NOT NULL")
    create index(:ideas, [:routed_to_project_id])
    create index(:ideas, [:captured_at])
  end
end

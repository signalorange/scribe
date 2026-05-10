defmodule Scribe.Repo.Migrations.CreateConversations do
  use Ecto.Migration

  def change do
    create table(:conversations) do
      add :feature_id, references(:features, on_delete: :delete_all), null: false
      add :title, :string
      add :harness, :string, null: false
      add :model, :string, null: false
      add :started_at, :utc_datetime_usec
      add :ended_at, :utc_datetime_usec
      add :total_input_tokens, :integer, default: 0, null: false
      add :total_output_tokens, :integer, default: 0, null: false

      timestamps(type: :utc_datetime_usec)
    end

    create index(:conversations, [:feature_id])
    create index(:conversations, [:harness])
  end
end

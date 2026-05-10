defmodule Scribe.Repo.Migrations.CreateFeatures do
  use Ecto.Migration

  def change do
    create table(:features) do
      add :project_id, references(:projects, on_delete: :delete_all), null: false
      add :slug, :string, null: false
      add :title, :string, null: false
      add :status, :string, default: "draft", null: false
      add :branch, :string, null: false
      add :intent, :text
      add :markdown_path, :string, null: false
      add :last_decision_at, :utc_datetime_usec

      timestamps(type: :utc_datetime_usec)
    end

    create unique_index(:features, [:project_id, :slug])
    create index(:features, [:status])
    create index(:features, [:project_id, :branch])
  end
end

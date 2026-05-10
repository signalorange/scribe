defmodule Scribe.Repo.Migrations.CreateProjects do
  use Ecto.Migration

  def change do
    create table(:projects) do
      add :name, :string, null: false
      add :slug, :string, null: false
      add :repo_path, :string, null: false
      add :default_branch, :string, default: "main", null: false
      add :description, :text
      add :last_scanned_at, :utc_datetime_usec

      timestamps(type: :utc_datetime_usec)
    end

    create unique_index(:projects, [:slug])
    create unique_index(:projects, [:repo_path])
  end
end

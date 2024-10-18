defmodule Tpoo.Repo.Migrations.AddRoleIdInUsers do
  use Ecto.Migration

  def change do
    alter table(:users) do
      add :role_id, references(:roles), null: false
      add :team_id, references(:teams), null: false
    end
  end
end

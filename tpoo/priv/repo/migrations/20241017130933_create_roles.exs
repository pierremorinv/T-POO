defmodule Tpoo.Repo.Migrations.CreateRoles do
  use Ecto.Migration

  def change do
    create table(:roles) do
      add :title, :string

      timestamps(type: :utc_datetime)
      execute "INSERT INTO roles (title) VALUES ('admin'), ('manager'), ('employee')"
    end
  end
end

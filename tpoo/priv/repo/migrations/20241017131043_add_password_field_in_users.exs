defmodule Tpoo.Repo.Migrations.AddPasswordFieldInUsers do
  use Ecto.Migration

  def change do
    alter table(:users) do
      add :hashed_password, :string, null: false
      add :xsrf_token, :string

    end
  end
end

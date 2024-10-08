defmodule Tpoo.Repo.Migrations.AddNotNullConstraintToUsers do
  use Ecto.Migration

  def change do
    alter table(:users) do
      modify :username, :string, null: false
      modify :email, :string, null: false
    end
  end
end

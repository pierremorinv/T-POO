defmodule Tpoo.Repo.Migrations.AddEmailConstraintsUsers do
  use Ecto.Migration

  def change do
    alter table(:users) do
      execute("ALTER TABLE users ADD CONSTRAINT email_format CHECK (email ~ '^[\\w.!#$%&''*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+\\.[a-zA-Z]{2,}$');")
    end
  end
end

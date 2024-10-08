defmodule Tpoo.Repo.Migrations.RenameWorkingtimesToWorkingtime do
  use Ecto.Migration

  def change do
    rename table("workingtimes"), to: table("workingtime")
  end
end

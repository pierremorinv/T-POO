defmodule Tpoo.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :username, :string
    field :email, :string
    field :hashed_password, :string
    field :xsrf_token, :string

    many_to_many :teams, MyApp.Accounts.Team, join_through: "users_teams"
    belongs_to :role, MyApp.Accounts.Role

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(user, attrs) do
    user
    |> cast(attrs, [:username, :email, :hashed_password])
    |> validate_required([:username, :email, :hashed_password])
    |> unique_constraint(:username)
    |> unique_constraint(:email)
  end
end

defmodule TpooWeb.UserController do
  use TpooWeb, :controller

  alias Tpoo.Accounts
  alias Tpoo.Accounts.User
  alias Joken.Signer

  action_fallback TpooWeb.FallbackController

  @jwt_signer Signer.create("HS256", "!EPITpoo2024TECH@GP26")

  def index(conn, _params) do
    users = Accounts.list_users()
    render(conn, :index, users: users)
  end

  def create(conn, user_params) do
    if valid_email?(user_params["email"]) do
      with {:ok, %User{} = user} <- Accounts.create_user(user_params) do
        conn
        |> put_status(:created)
        |> put_resp_header("location", ~p"/api/protected/users/#{user.id}")
        |> render(:show, user: user)
      end
    else
      conn
      |> put_status(:bad_request)
      |> json(%{error: "Invalid email format"})
    end
  end

  def show(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)
    render(conn, :show, user: user)
  end

  def update(conn, %{"id" => id} = user_params) do
    if valid_email?(user_params["email"]) do
      user = Accounts.get_user!(id)

      with {:ok, %User{} = user} <- Accounts.update_user(user, user_params) do
        render(conn, :show, user: user)
      end
    else
      conn
      |> put_status(:bad_request)
      |> json(%{error: "Invalid email format"})
    end
  end

  def delete(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)

    with {:ok, %User{}} <- Accounts.delete_user(user) do
      send_resp(conn, :no_content, "")
    end
  end

  def sign_in(conn, %{"email" => email, "password" => password}) do
    case Accounts.authenticate_user(email, password) do
      {:ok, user} ->
        xsrf_token = :crypto.strong_rand_bytes(50) |> Base.encode64() |> binary_part(0, 50)
        jwt = create_jwt(user, xsrf_token)
        conn
        |> put_resp_cookie("jwt", jwt, http_only: true)
        |> json(%{xsrf_token: xsrf_token, user_id: user.id, role_id: user.role.id})

      {:error, _reason} ->
        conn |> put_status(:unauthorized) |> json(%{error: "Invalid credentials"})
    end
  end

  def sign_up(conn, %{"username" => username, "email" => email, "password" => password}) do
    with {:ok, user} <- Accounts.create_user(%{username: username, email: email, password: password}) do
      conn
      |> put_status(:created)
      |> json(%{message: "User created", user_id: user.id, role_id: user.role.id})
    else
      _ -> conn |> put_status(:bad_request) |> json(%{error: "User registration failed"})
    end
  end

  def sign_out(conn, _params) do
    conn
    |> delete_resp_cookie("jwt")
    |> json(%{message: "Signed out"})
  end

  defp valid_email?(email) do
    Regex.match?(~r/^[\w._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$/, email)
  end

  defp create_jwt(user, xsrf_token) do
    Joken.token(%{
      "user_id" => user.id,
      "role_id" => user.role.id,
      "c-xsrf-token" => xsrf_token,
      "exp" => DateTime.add(DateTime.utc_now(), 30 * 24 * 3600, :second) |> DateTime.to_unix()
    })
    |> Joken.with_signer(@jwt_signer)
    |> Joken.sign()
    |> elem(1)
  end
end

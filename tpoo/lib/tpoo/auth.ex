defmodule Tpoo.Auth do
  alias Tpoo.Accounts.User
  alias Tpoo.Repo
  import Joken

  def authenticate_user(email, password) do
    user = Repo.get_by(User, email: email)

    if user && check_password(password, user.hashed_password) do
      xsrf_token = :crypto.strong_rand_bytes(16) |> Base.encode64()
      jwt = create_jwt(user.id, user.role.id, xsrf_token)

      {jwt, xsrf_token}
    else
      {:error, "Invalid credentials"}
    end
  end

  defp check_password(password, hashed_password) do
    # Implement password hashing and checking logic (e.g., Bcrypt)
  end

  defp create_jwt(user_id, role_id, xsrf_token) do
    # Create a JWT token
    %{
      "sub" => user_id,
      "role" => role_id,
      "xsrf" => xsrf_token
    }
    |> Joken.encode_and_sign()
  end

  def validate_jwt(token) do
    # Validate the JWT and extract user information
  end
end

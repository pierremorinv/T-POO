defmodule MyAppWeb.Plugs.VerifyCsrfToken do
  import Plug.Conn
  alias Joken.Signer

  @jwt_signer Signer.create("HS256", "!EPITpoo2024TECH@GP26")

  def init(opts), do: opts

  def call(conn, _opts) do
    conn = fetch_cookies(conn)
    jwt = conn.cookies["jwt"]
    with {:ok, claims} <- Joken.verify_and_validate(jwt, @jwt_signer),
         %{"c-xsrf-token" => xsrf_token} = claims,
         [xsrf_header] <- get_req_header(conn, "c-xsrf-token"),
         true <- xsrf_token == xsrf_header do
      conn
      |> assign(:user_id, claims["user_id"])
      |> assign(:user_role, claims["role_id"])
    else
      _ -> conn |> send_resp(:forbidden, "Invalid CSRF token") |> halt()
    end
  end
end

defmodule TpooWeb.ClockController do
  use TpooWeb, :controller

  alias Tpoo.Accounts
  alias Tpoo.Accounts.Clock

  action_fallback TpooWeb.FallbackController

  def index(conn, _params) do
    clocks = Accounts.list_clocks()
    render(conn, :index, clocks: clocks)
  end

  def create(conn, %{"clock" => clock_params}) do

    with {:ok, %Clock{} = clock} <- Accounts.create_clock(clock_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/clocks/#{clock.id}")
      |> render(:show, clock: clock)
    end
  end

  def show(conn, %{"userID" => user_id}) do
    # Convert the user_id to an integer, if necessary
    case Integer.parse(user_id) do
      {user_id, _} ->
        # Fetch all clocks associated with the user
        clocks = Accounts.get_clocks_by_user_id(user_id)

        case clocks do
          [] ->
            conn
            |> put_status(:not_found)
            |> json(%{error: "No clocks found for user"})
          _ ->
            render(conn, "show.json", clocks: clocks)
        end

      :error ->
        conn
        |> put_status(:bad_request)
        |> json(%{error: "Invalid userID"})
    end
  end

  def update(conn, %{"id" => id, "clock" => clock_params}) do
    clock = Accounts.get_clock!(id)

    with {:ok, %Clock{} = clock} <- Accounts.update_clock(clock, clock_params) do
      render(conn, :show, clock: clock)
    end
  end

  def delete(conn, %{"id" => id}) do
    clock = Accounts.get_clock!(id)

    with {:ok, %Clock{}} <- Accounts.delete_clock(clock) do
      send_resp(conn, :no_content, "")
    end
  end
end

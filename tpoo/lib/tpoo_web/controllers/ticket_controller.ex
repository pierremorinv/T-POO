defmodule TpooWeb.TicketController do
  use TpooWeb, :controller

  alias Tpoo.Accounts
  alias Tpoo.Accounts.Ticket

  action_fallback TpooWeb.FallbackController
  # GET /tickets
  def index(conn, _params) do
    tickets = Ticket.list_tickets()
    render(conn, "index.json", tickets: tickets)
  end

  # GET /tickets/:id
  def show(conn, %{"id" => id}) do
    case Accounts.get_ticket(id) do
      nil ->
        conn
        |> put_status(:not_found)
        |> json(%{error: "Ticket not found"})

      ticket ->
        render(conn, "show.json", ticket: ticket)
    end
  end

  # POST /tickets
  def create(conn, %{"ticket" => ticket_params}) do
    # Récupérer l'ID de l'utilisateur à partir des informations de la session ou du token
    user_id = get_current_user_id(conn)

    # Ajouter l'ID de l'utilisateur aux paramètres du ticket
    ticket_params_with_user = Map.put(ticket_params, "user_id", user_id)

    case Accounts.create_ticket(ticket_params_with_user) do

      {:ok, ticket} ->
        conn
        |> put_status(:created)
        |> put_resp_header("location", Routes.ticket_path(conn, :show, ticket))
        |> render("show.json", ticket: ticket)

      {:error, %Ecto.Changeset{} = changeset} ->
        conn
        |> put_status(:unprocessable_entity)

        |> put_view(TpooWeb.ChangesetView)
        |> render("error.json", changeset: changeset)
    end
  end

  # Fonction fictive pour illustrer la récupération de l'ID de l'utilisateur
  defp get_current_user_id(conn) do
    # Supposons que tu stockes l'ID de l'utilisateur dans la session ou dans un token JWT
    # Ici, on retourne une valeur fictive
    conn.assigns[:current_user].id
  end
  # DELETE /tickets/:id
  def delete(conn, %{"id" => id}) do
    case Ticket.delete_ticket(id) do
      {:ok, %Ticket{}} ->
        send_resp(conn, :no_content, "")

      {:error, :not_found} ->
        conn
        |> put_status(:not_found)
        |> json(%{error: "Ticket not found"})

      {:error, reason} ->
        conn
        |> put_status(:internal_server_error)
        |> json(%{error: reason})
    end
  end
end

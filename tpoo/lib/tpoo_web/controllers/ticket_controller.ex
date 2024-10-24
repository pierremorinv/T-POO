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
    case Accounts.create_ticket(ticket_params) do
      {:ok, ticket} ->
        conn
        |> put_status(:created)
        |> put_resp_header("location", Routes.ticket_path(conn, :show, ticket))
        |> render("show.json", ticket: ticket)

      {:error, %Ecto.Changeset{} = changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> put_view(TpooWeb.ChangesetView)  # Mise à jour ici
        |> render("error.json", changeset: changeset)  # Mise à jour ici
    end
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

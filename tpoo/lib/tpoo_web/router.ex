defmodule TpooWeb.Router do
  use TpooWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {TpooWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", TpooWeb do
    pipe_through :browser

    get "/", PageController, :home
  end

  # Other scopes may use custom stacks.
  scope "/api", TpooWeb do
    pipe_through :api
    get "/users", UserController, :index
    get "/users/:id", UserController, :show
    post "/users", UserController, :create
    put "/users/:id", UserController, :update
    delete "/users/:id", UserController, :delete

    get "/workingtime/:userID", WorkingTimeController, :index   
    get "/workingtime/:userID/:id", WorkingTimeController, :show   
    post "/workingtime/:userID", WorkingTimeController, :create   
    put "/workingtime/:id", WorkingTimeController, :update   
    delete "/workingtime/:id", WorkingTimeController, :delete 

    get "/clocks/:userID", ClocksController, :show
    post "/clocks/:userID", ClocksController, :create  
   end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:tpoo, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: TpooWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end

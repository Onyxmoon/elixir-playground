defmodule MensaApp.Web.Router do
  use Plug.Router
  require Logger
  alias MensaApp.Repo
  alias MensaApp.Web.Templates

  plug :match
  plug :dispatch

  get "/" do
    send_resp(conn, 200, "Welcome to the Mensa App!")
  end

  get "/menu" do
    menus = Repo.all_menus()
    html = Templates.render("menu.html.eex", %{menus: menus, title: "Menus"})
    send_resp(conn, 200, html)
  end

  match _ do
    send_resp(conn, 404, "Not found.")
  end
end
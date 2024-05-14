defmodule MensaApp.Repo do
  use Ecto.Repo,
      otp_app: :mensa_app,
      adapter: Ecto.Adapters.Postgres
end
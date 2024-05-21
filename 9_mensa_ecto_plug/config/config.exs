import Config

config :mensa_app, MensaApp.Repo,
       username: "postgres",
       password: "password",
       database: "mensa_app_dev",
       hostname: "localhost",
       pool_size: 10

config :mensa_app,
       ecto_repos: [MensaApp.Repo]

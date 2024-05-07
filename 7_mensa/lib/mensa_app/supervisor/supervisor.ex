defmodule MensaApp.Supervisor do
  use Supervisor

  def start_link(opts \\ []) do
    Supervisor.start_link(__MODULE__, opts, name: __MODULE__)
  end

  def init(_opts) do
    children = [
      {MensaApp.Worker, []}
    ]

    Supervisor.init(children, strategy: :one_for_one)
  end
end

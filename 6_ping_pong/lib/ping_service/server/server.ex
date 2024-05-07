defmodule PingService.Server do

  require Logger
  use GenServer

  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, :ok, opts)
    |> case do
      {:ok, pid} ->
       Logger.info("PingServer started with PID: #{inspect(pid)}")
       {:ok, pid}
      error -> error
    end
  end

  def init(_opts) do
    Logger.info("PingServer init")
    {:ok, nil}
  end

  def handle_call(:ping, _from, state) do
    Logger.info("Incoming ping")
    {:reply, :pong, state}
  end

  def ping(server_pid) do
    GenServer.call(server_pid, :ping)
  end
end
defmodule MensaApp.Worker do
  require Logger
  use GenServer

  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
    |> case do
      {:ok, pid} ->
        Logger.info("#{__MODULE__} started with PID: #{inspect(pid)}")
        {:ok, pid}

      error ->
        error
    end
  end

  def init(_opts) do
    Process.send_after(self(), :fetch, 2_000)
    schedule_fetch()
    {:ok, nil}
  end

  def handle_info(:fetch, state) do
    fetch_data()
    schedule_fetch()
    {:noreply, state}
  end

  defp schedule_fetch do
    # Every 10 seconds
    Process.send_after(self(), :fetch, 10_000)
  end

  defp fetch_data do
    case fetch_mensa_data() do
      {:ok, data} ->
        Logger.info("Mensa Data: #{inspect(data)}")

      {:error, reason} ->
        Logger.error("Failed to fetch Mensa data: #{reason}")
    end
  end

  defp fetch_mensa_data do
    url = "https://mensa.fly.dev"

    case HTTPoison.get(url) do
      {:ok, %{status_code: 200, body: body}} ->
        {:ok, Jason.decode!(body)}

      {:ok, %{status_code: code, body: _body}} ->
        {:error, "HTTP request failed with status code #{code}"}

      {:error, reason} ->
        {:error, "HTTP request failed: #{inspect(reason)}"}
    end
  end
end

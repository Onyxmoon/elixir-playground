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
    fetch_and_store_data()
    schedule_fetch()
    {:noreply, state}
  end

  defp schedule_fetch do
    # Every 10 seconds
    Process.send_after(self(), :fetch, 10_000)
  end

  defp fetch_and_store_data do
    case fetch_mensa_data() do
      {:ok, data} ->
        Logger.info("Mensa Data: #{inspect(data)}")
        store_data(data)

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

  defp store_data(data) do
    Enum.each(data, fn %{"day" => day_str, "menus" => menus} ->
      case create_or_find_day(day_str) do
        {:ok, day} ->
          Enum.each(menus, fn menu ->
            create_menu(day, menu)
          end)
        {:error, day} ->
          Logger.info("Day already in database: #{inspect(day)}")
      end

    end)
  end

  defp create_or_find_day(date_str) do
    case Date.from_iso8601(date_str) do
      {:ok, date} ->
        case MensaApp.Repo.get_by(MensaApp.Model.MensaDay, date: date) do
          nil ->
            {:ok,
             %MensaApp.Model.MensaDay{date: date}
             |> MensaApp.Repo.insert!()
            }
          day ->
            {:error, day}
        end

      {:error, _} ->
        raise(ArgumentError, "Invalid date format: #{inspect(date_str)}")
    end
  end

  defp create_menu(day, menu_data) do
    allergens =
      Enum.map(menu_data["allergens"], fn allergen_name ->
        create_allergen(allergen_name, day.id)
      end)

    %MensaApp.Model.MensaMenu{
      name: menu_data["name"],
      price: menu_data["price"],
      types: menu_data["types"],
      allergens: allergens,
      mensa_day_id: day.id
    }
    |> MensaApp.Repo.insert!()
  end

  defp create_allergen(allergen_name, menu_id) do
    %MensaApp.Model.MensaAllergen{
      name: allergen_name,
      mensa_menu_id: menu_id
    }
    |> MensaApp.Repo.insert!()
  end
end

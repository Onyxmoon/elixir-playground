defmodule MensaApp.Worker do
  alias MensaApp.Repo
  alias MensaApp.Models.Menu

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
        process_json(data)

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

  def process_json(json_data) do
    json_data
    |> Enum.each(&process_day(&1))
  end

  defp process_day(%{"day" => day, "menus" => menus}) do
    day_attrs = %{date: Date.from_iso8601!(day)}
    {:ok, day_record} = Repo.upsert_day(day_attrs)

    Enum.each(menus, fn menu ->
      process_menu(day_record.id, menu)
    end)
  end

  defp process_menu(day_id, %{"art" => art, "name" => name, "price" => price, "types" => types, "allergens" => allergens}) do
    [price_students, price_employees, price_guests] = parse_prices(price)

    menu_attrs = %{
      art: art,
      name: name,
      price_students: price_students,
      price_employees: price_employees,
      price_guests: price_guests,
      day_id: day_id
    }
    {:ok, menu_record} = Repo.upsert_menu(menu_attrs)

    Enum.each(allergens, fn allergen ->
      process_allergen(menu_record, allergen)
    end)

    Enum.each(types, fn type ->
      process_type(menu_record, type)
    end)
  end

  defp parse_prices(price) do
    prices = String.split(price, " / ")
    Enum.map(prices, &parse_price/1)
  end

  defp parse_price(price) do
    price
    |> String.trim()
    |> String.replace(" €", "")
    |> String.replace(",", ".")
    |> Decimal.new()
  end

  defp process_allergen(menu, allergen) do
    allergen_attrs = %{name: allergen, menu_id: menu.id}
    Repo.upsert_allergen(allergen_attrs)
  end

  defp process_type(menu, type) do
    type_attrs = %{type: type}
    {:ok, type_record} = Repo.upsert_type(type_attrs)

    menu = menu
    |> Repo.preload(:types)

    menu
    |> Ecto.Changeset.change()
    |> Ecto.Changeset.put_assoc(:types, [type_record | menu.types])
    |> Repo.update()
  end
end

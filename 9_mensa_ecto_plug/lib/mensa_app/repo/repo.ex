defmodule MensaApp.Repo do
  use Ecto.Repo,
      otp_app: :mensa_app,
      adapter: Ecto.Adapters.Postgres

  def upsert_day(attrs) do
    %MensaApp.Models.Day{}
    |> MensaApp.Models.Day.changeset(attrs)
    |> insert(on_conflict: {:replace_all_except, [:id, :inserted_at, :date]}, conflict_target: [:date])
  end

  def upsert_menu(attrs) do
    %MensaApp.Models.Menu{}
    |> MensaApp.Models.Menu.changeset(attrs)
    |> insert(on_conflict: {:replace_all_except, [:id, :inserted_at, :name, :day_id]}, conflict_target: [:name, :day_id])
  end

  def upsert_allergen(attrs) do
    case get_by(MensaApp.Models.Allergen, name: attrs[:name], menu_id: attrs[:menu_id]) do
      nil ->
        %MensaApp.Models.Allergen{}
        |> MensaApp.Models.Allergen.changeset(attrs)
        |> insert()
      allergen ->
        {:ok, allergen}
    end
  end

  def upsert_type(attrs) do
    case get_by(MensaApp.Models.Type, type: attrs[:type]) do
      nil ->
        %MensaApp.Models.Type{}
        |> MensaApp.Models.Type.changeset(attrs)
        |> insert()
      type ->
        {:ok, type}
    end
  end

  def all_menus do
    all(MensaApp.Models.Menu)
    |> preload([:day, :types, :allergens])
  end
end
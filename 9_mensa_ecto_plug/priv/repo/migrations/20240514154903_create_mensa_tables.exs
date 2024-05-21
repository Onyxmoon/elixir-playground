defmodule MensaApp.Repo.Migrations.CreateMensaTables do
  use Ecto.Migration

  def change do
    create table(:mensa_days) do
      add :date, :date, null: false
      timestamps()
    end

    create table(:mensa_menus) do
      add :name, :string, null: false
      add :price, :string, null: false
      add :types, {:array, :string}, null: false
      add :mensa_day_id, references(:mensa_days, on_delete: :nothing), null: false
      timestamps()
    end

    create table(:mensa_allergens) do
      add :name, :string, null: false
      add :mensa_menu_id, references(:mensa_menus, on_delete: :nothing), null: false
      timestamps()
    end
  end
end

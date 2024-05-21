defmodule MensaApp.Repo.Migrations.CreateAndModifyTables do
  use Ecto.Migration

  def change do
    # Rename tables
    rename table(:mensa_days), to: table(:days)
    rename table(:mensa_menus), to: table(:menus)
    rename table(:mensa_allergens), to: table(:allergens)

    # Update foreign keys and indices
    execute "ALTER INDEX mensa_days_pkey RENAME TO days_pkey"
    execute "ALTER INDEX mensa_menus_pkey RENAME TO menus_pkey"
    execute "ALTER INDEX mensa_allergens_pkey RENAME TO allergens_pkey"


    # Create types table
    create table(:types) do
      add :type, :string, null: false
      timestamps()
    end

    create unique_index(:types, [:type])

    # Create join table menus_types
    create table(:menus_types, primary_key: false) do
      add :menu_id, references(:menus, on_delete: :delete_all), null: false
      add :type_id, references(:types, on_delete: :delete_all), null: false
    end

    create index(:menus_types, [:menu_id])
    create index(:menus_types, [:type_id])
    create unique_index(:menus_types, [:menu_id, :type_id])

    # Modify menu table to add art
    alter table(:menus) do
      add :art, :string, null: false
      remove :types
    end

    # Modify menus table to add price fields
    alter table(:menus) do
      add :price_students, :decimal, null: false, default: 0.00
      add :price_employees, :decimal, null: false, default: 0.00
      add :price_guests, :decimal, null: false, default: 0.00
    end

    flush()

    # Populate new price fields with existing price data
    execute """
    UPDATE menus
    SET price_students = (regexp_replace(split_part(price, ' / ', 1), '[^0-9.]', '', 'g'))::decimal,
        price_employees = (regexp_replace(split_part(price, ' / ', 2), '[^0-9.]', '', 'g'))::decimal,
        price_guests = (regexp_replace(split_part(price, ' / ', 3), '[^0-9.]', '', 'g'))::decimal
    """

    # Remove the old price field
    alter table(:menus) do
      remove :price
    end
  end
end
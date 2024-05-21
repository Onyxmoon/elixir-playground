defmodule MensaApp.Repo.Migrations.UpdateConstraints do
  use Ecto.Migration

  def change do
    # Add new foreign key columns
    alter table(:menus) do
      add :day_id, references(:days, on_delete: :delete_all)
    end

    alter table(:allergens) do
      add :menu_id, references(:menus, on_delete: :delete_all)
    end

    # Migrate data to new foreign key columns
    execute "UPDATE menus SET day_id = mensa_day_id"
    execute "UPDATE allergens SET menu_id = mensa_menu_id"

    # Remove old foreign key columns
    alter table(:menus) do
      remove :mensa_day_id
    end

    alter table(:allergens) do
      remove :mensa_menu_id
    end

    # Add unique constraints
    create unique_index(:days, [:date])
    create unique_index(:menus, [:name, :day_id])

  end
end

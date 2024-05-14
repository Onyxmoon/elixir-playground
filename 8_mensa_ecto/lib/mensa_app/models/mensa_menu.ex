defmodule MensaApp.Model.MensaMenu do
  use Ecto.Schema
  import Ecto.Changeset

  schema "mensa_menus" do
    field :name, :string
    field :price, :string
    field :types, {:array, :string}
    belongs_to :day, MensaApp.Model.MensaDay, foreign_key: :mensa_day_id
    has_many :allergens, MensaApp.Model.MensaAllergen, foreign_key: :mensa_menu_id

    timestamps()
  end

  def changeset(menu, attrs) do
    menu
    |> cast(attrs, [:name, :price, :types])
    |> validate_required([:name, :price, :types])
  end
end
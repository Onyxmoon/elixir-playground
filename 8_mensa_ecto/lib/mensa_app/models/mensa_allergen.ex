defmodule MensaApp.Model.MensaAllergen do
  use Ecto.Schema
  import Ecto.Changeset

  schema "mensa_allergens" do
    field :name, :string
    belongs_to :menu, MensaApp.Model.MensaMenu, foreign_key: :mensa_menu_id

    timestamps()
  end

  def changeset(allergen, attrs) do
    allergen
    |> cast(attrs, [:name])
    |> validate_required([:name])
  end
end
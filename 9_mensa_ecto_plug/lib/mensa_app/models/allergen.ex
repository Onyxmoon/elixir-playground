defmodule MensaApp.Models.Allergen do
  use Ecto.Schema
  import Ecto.Changeset

  schema "allergens" do
    field :name, :string
    belongs_to :menu, MensaApp.Models.Menu
    timestamps()
  end

  def changeset(mensa_allergen, attrs) do
    mensa_allergen
    |> cast(attrs, [:name, :menu_id])
    |> validate_required([:name])
    |> assoc_constraint(:menu)
  end
end
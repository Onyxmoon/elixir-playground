defmodule MensaApp.Models.Menu do
  use Ecto.Schema
  import Ecto.Changeset

  schema "menus" do
    field :art, :string
    field :name, :string
    field :price_students, :decimal
    field :price_employees, :decimal
    field :price_guests, :decimal
    belongs_to :day, MensaApp.Models.Day
    has_many :allergens, MensaApp.Models.Allergen
    many_to_many :types, MensaApp.Models.Type, join_through: "menus_types", on_replace: :delete
    timestamps()
  end

  def changeset(mensa_menu, attrs) do
    mensa_menu
    |> cast(attrs, [:art, :name, :price_students, :price_employees, :price_guests, :day_id])
    |> validate_required([:art, :name, :price_students, :price_employees, :price_guests])
    |> assoc_constraint(:day)
  end
end
defmodule MensaApp.Models.Type do
  use Ecto.Schema
  import Ecto.Changeset

  schema "types" do
    field :type, :string
    many_to_many :menus, MensaApp.Models.Menu, join_through: "menus_types"
    timestamps()
  end

  def changeset(mensa_type, attrs) do
    mensa_type
    |> cast(attrs, [:type])
    |> validate_required([:type])
    |> unique_constraint(:type)
  end
end
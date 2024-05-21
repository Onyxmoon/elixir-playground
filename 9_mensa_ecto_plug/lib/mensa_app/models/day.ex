defmodule MensaApp.Models.Day do
  use Ecto.Schema
  import Ecto.Changeset

  schema "days" do
    field :date, :date
    has_many :menus, MensaApp.Models.Menu
    timestamps()
  end

  def changeset(mensa_day, attrs) do
    mensa_day
    |> cast(attrs, [:date])
    |> validate_required([:date])
    |> unique_constraint(:date)
  end
end
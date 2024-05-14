defmodule MensaApp.Model.MensaDay do
  use Ecto.Schema
  import Ecto.Changeset

  schema "mensa_days" do
    field :date, :date
    has_many :menus, MensaApp.Model.MensaMenu, foreign_key: :mensa_day_id

    timestamps()
  end

  def changeset(day, attrs) do
    day
    |> cast(attrs, [:date])
    |> validate_required([:date])
  end
end
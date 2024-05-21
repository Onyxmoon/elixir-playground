defmodule MensaAppTest do
  use ExUnit.Case
  alias MensaApp.Repo
  alias MensaApp.Models.{Day, Menu, Allergen, Type}
  alias MensaApp.Worker

  @sample_json [
    %{"day" => "2024-05-21", "menus" => [
                               %{"art" => "Mensa", "name" => "Ofengemüse Holsteiner Art Röstkartoffeln mit Veganen Kräuter-Dip", "price" => "2,50 € / 5,15 € / 5,85 €", "allergens" => ["Sf", "So"], "types" => ["SHT", "ve", "vn"]}
    ]}
  ]

  test "process_json/1 inserts or updates data correctly" do
    Worker.process_json(@sample_json)

    day = Repo.get_by(Day, date: ~D[2024-05-21])
    assert day

    menu = Repo.get_by(Menu, name: "Ofengemüse Holsteiner Art Röstkartoffeln mit Veganen Kräuter-Dip")
    assert menu
    assert menu.price_students == Decimal.new("2.50")
    assert menu.price_employees == Decimal.new("5.15")
    assert menu.price_guests == Decimal.new("5.85")

    allergen_sf = Repo.get_by(Allergen, name: "Sf", menu_id: menu.id)
    assert allergen_sf

    allergen_so = Repo.get_by(Allergen, name: "So", menu_id: menu.id)
    assert allergen_so

    types = Repo.preload(menu, :types).types

    type_sht = Repo.get_by(Type, type: "SHT")
    assert type_sht
    assert Enum.member?(types, type_sht)

    type_ve = Repo.get_by(Type, type: "ve")
    assert type_ve
    assert Enum.member?(types, type_ve)

    type_vn = Repo.get_by(Type, type: "vn")
    assert type_vn
    assert Enum.member?(types, type_vn)
  end
end
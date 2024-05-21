defmodule MensaApp.Utilities.Price do
  def parse(price) when price == "" do
    [Decimal.new(0), Decimal.new(0), Decimal.new(0)]
  end

  def parse(price) do
    prices = String.split(price, " / ")
    Enum.map(prices, &decimalize/1)
  end

  defp decimalize(price) do
    price
    |> String.trim()
    |> String.replace(" €", "")
    |> String.replace(",", ".")
    |> Decimal.new()
  end

  def format(price) when is_struct(price, Decimal) do
    Number.Currency.number_to_currency(Decimal.to_float(price), unit: "€", precision: 2, format: "%n %u")
  end
end
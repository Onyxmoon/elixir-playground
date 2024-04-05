defmodule Iteration do
  @doc """
  Berechnet die Summe aller Vielfachen von zwei Zahlen in einer Liste bis zu einem bestimmten Limit.

  ## Examples

      iex> Iteration.sum_of_multiples([3, 5], 10)
      23

      iex> Iteration.sum_of_multiples([7, 13], 100)
      1008

  """
  def sum_of_multiples(numbers, limit) when is_list(numbers) and is_integer(limit) do
    numbers
    |> Enum.flat_map(fn number -> number..(limit - 1)//number end)
    |> Enum.uniq
    |> Enum.sum
  end


  @doc """
  Kehrt eine Liste mit Hilfe von Rekursion um. Nicht `Enum.reverse` benutzen

  ## Examples

      iex> Iteration.reverse_list([1, 2, 3, 4, 5], [])
      [5, 4, 3, 2, 1]

      iex> Iteration.reverse_list(["apple", "banana", "cherry"], [])
      ["cherry", "banana", "apple"]

  """
  def reverse_list(list, accumulator \\ [])
  def reverse_list([], accumulator), do: accumulator
  def reverse_list([head | tail], accumulator), do: reverse_list(tail, [head | accumulator])

  @doc """
  Erstellt eine Liste von verschachtelten Vielfachen von 1 bis n mithilfe einer for-Comprehension.

  ## Examples

      iex> Iteration.nested_multiples(3)
      [[1], [2, 4], [3, 6, 9]]

      iex> Iteration.nested_multiples(5)
      [[1], [2, 4], [3, 6, 9], [4, 8, 12, 16], [5, 10, 15, 20, 25]]

      iex> Iteration.nested_multiples(0)
      []

  """

  def nested_multiples(n) when is_integer(n) and n >= 0 do
    for i <- 1..n//1, do: (for j <- 1..i, do: i * j)
  end
end

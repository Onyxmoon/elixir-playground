defmodule ListOperations do
  @moduledoc """
  A module for common list operations, such as finding the maximum, minimum, sum, and average of a list of numbers.
  """

  @doc """
  Finds the maximum number in the given list.

  ## Examples

      iex> ListOperations.maximum([1, 3, 5, 7, 9])
      9
  """
  def maximum(numbers) do
    case numbers do
      [] -> nil
      [x] -> x
      [x | rest] -> max(x, maximum (rest))
    end
  end

  @doc """
  Finds the minimum number in the given list.

  ## Examples

      iex> ListOperations.minimum([2, 4, 6, 8, 1])
      1
  """
  def minimum numbers do
    case numbers do
      [] -> nil
      [x] -> x
      [x | rest] -> min(x, minimum(rest))
    end
  end

  @doc """
  Calculates the sum of the given list of numbers.

  ## Examples

      iex> ListOperations.sum([1, 2, 3, 4, 5])
      15
  """
  def sum(numbers) do
    case numbers do
      [] -> 0
      [x | rest] -> x + sum(rest)
    end
  end

  @doc """
  Calculates the average of the given list of numbers.

  ## Examples

      iex> ListOperations.average([1, 2, 3, 4, 5])
      3.0
  """
  def average(numbers) do
    case numbers do
      [] -> nil
      _ -> sum(numbers) / length(numbers)
    end
  end
end

defmodule SimpleCalculator do
  @moduledoc """
  Documentation for `SimpleCalculator`.
  """

  @doc """
  calculate takes two numbers and an operator (addition, subtraction, multiplication, or division) and returns the result.

  ## Examples

      iex> SimpleCalculator.calculate(10, 5, :add)
      15

      iex> SimpleCalculator.calculate(10, 5, :subtract)
      5

      iex> SimpleCalculator.calculate(10, 5, :multiply)
      50

      iex> SimpleCalculator.calculate(10, 5, :divide)
      2.0

      iex> SimpleCalculator.calculate(10, 0, :divide)
      {:error, "Cannot divide by zero"}

  """
  def calculate(num1, num2, operator) do
    nil
  end
end

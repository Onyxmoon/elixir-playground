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
  def calculate(num1, num2, operator) when is_number(num1) and is_number(num2) do
    case operator do
      :add -> num1 + num2
      :subtract -> num1 - num2
      :multiply -> num1 * num2
      :divide when num2 == 0 -> {:error, "Cannot divide by zero"}
      :divide -> num1 / num2
    end
  end

# Alternative

#  def calculate(num1, num2, operator) when is_number(num1) and is_number(num2) and operator == :add do
#    num1 + num2
#  end
#  def calculate(num1, num2, operator) when is_number(num1) and is_number(num2) and operator == :subtract do
#    num1 - num2
#  end
#  def calculate(num1, num2, operator) when is_number(num1) and is_number(num2) and operator == :multiply do
#    num1 * num2
#  end
#  def calculate(num1, num2, operator) when is_number(num1) and is_number(num2) and operator == :divide do
#    case num2 do
#      0 -> {:error, "Cannot divide by zero"}
#      _ -> num1 / num2
#    end
#  end

end



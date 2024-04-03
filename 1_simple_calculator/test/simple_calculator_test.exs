defmodule SimpleCalculatorTest do
  use ExUnit.Case
  doctest SimpleCalculator

  alias SimpleCalculator, as: Calc

  describe "calculate/3" do
    test "adds two numbers" do
      assert Calc.calculate(3, 5, :add) == 8
      assert Calc.calculate(-2, 7, :add) == 5
      assert Calc.calculate(0, 0, :add) == 0
    end

    test "subtracts two numbers" do
      assert Calc.calculate(10, 4, :subtract) == 6
      assert Calc.calculate(-5, 3, :subtract) == -8
      assert Calc.calculate(0, 0, :subtract) == 0
    end

    test "multiplies two numbers" do
      assert Calc.calculate(6, 7, :multiply) == 42
      assert Calc.calculate(-3, 4, :multiply) == -12
      assert Calc.calculate(0, 5, :multiply) == 0
    end

    test "divides two numbers" do
      assert Calc.calculate(10, 2, :divide) == 5.0
      assert Calc.calculate(-6, 3, :divide) == -2.0
      assert Calc.calculate(0, 1, :divide) == 0.0
    end

    test "handles division by zero" do
      assert Calc.calculate(5, 0, :divide) == {:error, "Cannot divide by zero"}
    end
  end
end

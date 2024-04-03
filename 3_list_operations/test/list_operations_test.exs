defmodule ListOperationsTest do
  use ExUnit.Case
  doctest ListOperations
  alias ListOperations, as: ListOps

  describe "maximum/1" do
    test "finds the maximum number in a list" do
      assert ListOps.maximum([1, 3, 5, 7, 9]) == 9
      assert ListOps.maximum([-5, -3, -1]) == -1
      assert ListOps.maximum([1]) == 1
    end

    test "handles empty list" do
      assert ListOps.maximum([]) == nil
    end
  end

  describe "minimum/1" do
    test "finds the minimum number in a list" do
      assert ListOps.minimum([2, 4, 6, 8, 1]) == 1
      assert ListOps.minimum([-5, -3, -1]) == -5
      assert ListOps.minimum([1]) == 1
    end

    test "handles empty list" do
      assert ListOps.minimum([]) == nil
    end
  end

  describe "sum/1" do
    test "calculates the sum of a list of numbers" do
      assert ListOps.sum([1, 2, 3, 4, 5]) == 15
      assert ListOps.sum([-5, 5, 0]) == 0
      assert ListOps.sum([1]) == 1
    end

    test "handles empty list" do
      assert ListOps.sum([]) == 0
    end
  end

  describe "average/1" do
    test "calculates the average of a list of numbers" do
      assert ListOps.average([1, 2, 3, 4, 5]) == 3.0
      assert ListOps.average([-5, 5, 0]) == 0.0
      assert ListOps.average([1]) == 1.0
    end

    test "handles empty list" do
      assert ListOps.average([]) == nil
    end
  end
end

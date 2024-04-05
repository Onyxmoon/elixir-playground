defmodule IterationTest do
  use ExUnit.Case
  alias Iteration
  doctest Iteration

  test "sum of multiples of 3 and 5 up to 10" do
    assert Iteration.sum_of_multiples([3, 5], 10) == 23
  end

  test "sum of multiples of 7 and 13 up to 100" do
    assert Iteration.sum_of_multiples([7, 13], 100) == 1008
  end

  test "sum of multiples of 1 and 1 up to 5" do
    assert Iteration.sum_of_multiples([1, 1], 5) == 10
  end

  test "sum of multiples with an empty list and limit 10" do
    assert Iteration.sum_of_multiples([], 10) == 0
  end

  test "sum of multiples with a negative limit" do
    assert Iteration.sum_of_multiples([3, 5], -10) == 0
  end

  test "reverse a list of integers" do
    assert Iteration.reverse_list([1, 2, 3, 4, 5], []) == [5, 4, 3, 2, 1]
  end

  test "reverse a list of strings" do
    assert Iteration.reverse_list(["apple", "banana", "cherry"], []) == [
             "cherry",
             "banana",
             "apple"
           ]
  end

  test "reverse an empty list" do
    assert Iteration.reverse_list([], []) == []
  end
end

defmodule CounterTest do
  use ExUnit.Case
  alias Counter
  doctest Counter

  test "counter operations" do
    {:ok, pid} = Counter.start_link()

    assert Counter.get_value(pid) == 0
    assert Counter.increment(pid) == :ok
    assert Counter.get_value(pid) == 1
    assert Counter.decrement(pid) == :ok
    assert Counter.get_value(pid) == 0
  end
end

defmodule MensaAppTest do
  use ExUnit.Case
  doctest MensaApp

  test "greets the world" do
    assert MensaApp.hello() == :world
  end
end

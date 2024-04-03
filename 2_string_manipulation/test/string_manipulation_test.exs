defmodule StringManipulationTest do
  use ExUnit.Case
  doctest StringManipulation
  alias StringManipulation, as: StrManip

  describe "reverse/1" do
    test "reverses a string" do
      assert StrManip.reverse("hello") == "olleh"
      assert StrManip.reverse("Elixir") == "rixilE"
      assert StrManip.reverse("") == ""
    end
  end

  describe "word_count/1" do
    test "counts the number of words in a string" do
      assert StrManip.word_count("Elixir is awesome!") == 3
      assert StrManip.word_count("Hello, world") == 2
      assert StrManip.word_count("") == 0
    end
  end

  describe "to_uppercase/1" do
    test "converts a string to uppercase" do
      assert StrManip.to_uppercase("hello world") == "HELLO WORLD"
      assert StrManip.to_uppercase("Elixir") == "ELIXIR"
      assert StrManip.to_uppercase("") == ""
    end
  end
end

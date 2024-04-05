defmodule StringManipulation do
  @moduledoc """
  A module for common string manipulation functions, such as reversing a string,
  counting the number of words, and converting a string to uppercase.
  """

  @doc """
  Reverses the given string.

  ## Examples

      iex> StringManipulation.reverse("hello")
      "olleh"
  """
  def reverse(string) do
    string
    |> String.to_charlist
    |> :lists.reverse
    |> List.to_string
  end

#  def reverse(string) do
#    String.reverse(string)
#  end

  @doc """
  Counts the number of words in the given string.

  ## Examples

      iex> StringManipulation.word_count("Elixir is awesome!")
      3
  """
  def word_count(string) do
    string
    |> String.split
    |> length
  end

  @doc """
  Converts the given string to uppercase.

  ## Examples

      iex> StringManipulation.to_uppercase("hello world")
      "HELLO WORLD"
  """
  def to_uppercase(string) do
    string
    |> String.upcase
  end
end

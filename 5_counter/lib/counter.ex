defmodule Counter do
  @doc """
  Startet einen Agenten und initialisiert den Zählerwert auf 0.
  """
  def start_link() do
    nil
  end

  @doc """
  Erhöht den Zählerwert des Agenten um 1.
  """
  def increment(pid) do
    nil
  end

  @doc """
  Verringert den Zählerwert des Agenten um 1.
  """
  def decrement(pid) do
    nil
  end

  @doc """
  Gibt den aktuellen Zählerwert des Agenten zurück.
  """
  def get_value(pid) do
    nil
  end
end

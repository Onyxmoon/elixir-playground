defmodule Counter do
  @doc """
  Startet einen Agenten und initialisiert den Zählerwert auf 0.
  """
  def start_link() do
    Agent.start_link(fn -> 0 end)
  end

  @doc """
  Erhöht den Zählerwert des Agenten um 1.
  """
  def increment(pid) do
    Agent.update(pid, &(&1 + 1))
    :ok
  end

  @doc """
  Verringert den Zählerwert des Agenten um 1.
  """
  def decrement(pid) do
    Agent.update(pid, &(&1 - 1))
    :ok
  end

  @doc """
  Gibt den aktuellen Zählerwert des Agenten zurück.
  """
  def get_value(pid) do
    Agent.get(pid, &(&1))
  end
end

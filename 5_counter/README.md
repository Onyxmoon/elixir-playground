## Übung: Einfache Zähleranwendung mit Elixir Agents

In dieser Übung sollst du eine einfache Zähleranwendung mit Elixir Agents implementieren. Erstelle ein Modul `Counter` mit den folgenden Funktionen:

### Funktionen

- `start_link/0`: Startet einen Agenten und initialisiert den Zählerwert auf 0.
- `increment/1`: Erhöht den Zählerwert des Agenten um 1.
- `decrement/1`: Verringert den Zählerwert des Agenten um 1.
- `get_value/1`: Gibt den aktuellen Zählerwert des Agenten zurück.

### Beispiele

- Starte einen Agenten und speichere seine PID: `{:ok, pid} = Counter.start_link()`.
- Erhöhe den Zählerwert: `Counter.increment(pid)`.
- Verringere den Zählerwert: `Counter.decrement(pid)`.
- Hole den aktuellen Zählerwert: `Counter.get_value(pid)`.

Verwende die bereitgestellten Unittests, um deine Implementierung zu überprüfen:
`mix test`

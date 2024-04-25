**Aufgabe:** Erstelle ein neues Mix-Projekt namens `MensaApp`, das die [Mensa-API](https://mensa.fly.dev) verwendet, um die aktuellen Mensadaten abzurufen. Verwende die Bibliothek [HTTPoison](https://hex.pm/packages/httpoison) oder [req](https://hex.pm/packages/req) für HTTP-Anfragen und die Bibliothek [Jason](https://hex.pm/packages/jason) zum Parsen von JSON-Antworten. Implementiere einen Supervisor, der eine Worker-Funktion überwacht, die regelmäßig die Daten abruft und in der Konsole ausgibt.

**Anweisungen:**

1. Erstelle ein neues Mix-Projekt mit `mix new mensa_app`
2. Füge HTTPoison und Jason als Abhängigkeiten in `mix.exs` hinzu:

```elixir
defp deps do
  [
    {:httpoison, "~> 1.8"},
    {:jason, "~> 1.2"}
  ]
end
```

3. Führe `mix deps.get` aus, um die Abhängigkeiten zu installieren.
4. Implementiere eine Worker-Funktion, die die API verwendet, um die aktuellen Mensadaten abzurufen und in der Konsole auszugeben. Verwende die `HTTPoison.get/1`-Funktion für HTTP-Anfragen und die `Jason.decode!/1`-Funktion zum Parsen von JSON-Antworten.
5. Erstelle einen Supervisor, der die Worker-Funktion überwacht und bei Bedarf neu startet.
6. Füge den Supervisor zum Anwendungsbaum in `lib/mensa_app/application.ex` hinzu.
7. Starte das Projekt mit `mix run --no-halt`, um das Menü regelmäßig abzurufen und in der Konsole auszugeben.


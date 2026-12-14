# Lerni – Getroffene Entscheidungen (Stand 2026-12-13)

Freigegeben von Christian am 2026-12-13.

| # | Thema | Entscheidung |
|---|---|---|
| 1 | Technologie | Flutter (Dart), eine Codebasis für Handy und Tablet |
| 2 | Speicherung | SQLite über `drift`; Aufgaben als JSON-Inhaltsdateien in den Assets |
| 3 | Sprachausgabe | Fertige Audiodateien, erzeugt per Sprachsynthese. Bis dahin Geräte-TTS als Platzhalter |
| 4 | Saurio-Stimme | Eine feste Stimme im MVP |
| 5 | Fehlergrenze pro Aufgabe | 3 Fehlversuche (1. Hinweis, 2. Tipp, 3. Lösung erklären), dann Übungsaufgabe. Scheitert die Übung (mehr als 1 Hinweis oder falsch), gilt die Aufgabe als nicht bewältigt. Überspringen zählt ebenfalls als nicht bewältigt. Werte sind konfigurierbar (`RoundConfig`) |
| 6 | Runde mit 1–2 nicht bewältigten Aufgaben | Wird zu Ende gespielt, Status „abgeschlossen, nicht erfolgreich“, zählt nicht für die Belohnung. Bei 3 nicht bewältigten Aufgaben Abbruch |
| 7 | YouTube | Offizielle Einbettung, Prototyp vor festem Einbau; Rückkehr in die App beim Videoende. Keine Sicherheitsgarantie, solange nicht getestet |
| 8 | Videoquelle | YouTube-Links und lokale Videodateien |
| 9 | Grafiken | Von Claude als Vektorgrafiken erstellt; Saurio wird in Flutter animiert (kein Rive) |
| 10 | Veröffentlichung | Zunächst privat als APK, Play Store später |

Die Briefings liegen unter `docs/briefings/`.

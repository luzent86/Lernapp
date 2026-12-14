# Lerni -- Lernlogik und Bildschirmabläufe

## 1. Kinderbereich: Hauptnavigation

Der Startbildschirm enthält: - freundliche Begrüßung durch Saurio; -
sechs große Symbole für die sechs Lernwelten; - gut sichtbaren
Fortschritt bis zur nächsten Videobelohnung (z. B. 3 von 5 erfolgreichen
Runden); - Zugang zum geschützten Elternbereich, für Kinder nicht
prominent; - klare, aufgeräumte Darstellung mit großen Touchflächen.

Die frühere Sterneanzeige ist nicht Teil des aktuell festgelegten
Belohnungsmodells. Maßgeblich ist der Fortschritt von fünf erfolgreichen
Runden bis zur nächsten Videobelohnung.

## 2. Ablauf einer Lernrunde

1.  Kind wählt eine Lernwelt.
2.  App erstellt eine passende Runde mit genau sechs Aufgaben.
3.  Die Aufgaben werden einzeln präsentiert.
4.  Saurio erklärt die Aufgabe mit Sprache und unterstützenden Bildern.
5.  Bei richtiger Antwort gibt es eine positive Rückmeldung, ggf. Sound
    und kurze Animation.
6.  Bei falscher Antwort folgt die definierte Hilfekette.
7.  Wenn alle sechs Aufgaben schließlich erfolgreich gelöst wurden, wird
    die Runde als erfolgreich gespeichert.
8.  Der Fortschritt zur nächsten Videobelohnung wird aktualisiert.

Keine Zeitlimits und keine Minuspunkte.

## 3. Fehlerbehandlung pro Aufgabe

Vorgesehener Ablauf: - Erster Fehlversuch: freundlicher, nicht wertender
Hinweis. - Bei weiteren Schwierigkeiten: Saurio gibt einen zusätzlichen
Tipp. - Anschließend wird die richtige Lösung mit Bild und Sprache
erklärt. - Danach erhält das Kind eine ähnliche Übungsaufgabe. - Die
Aufgabe gilt als abgeschlossen, wenn sie schließlich richtig gelöst
wurde. - Fehlversuche, Hinweise und Wiederholungen werden in der
Statistik dokumentiert.

**Wichtige Präzisierung für die Implementierung:** Die genaue Anzahl der
Versuche, nach der eine Aufgabe als „nicht erfolgreich bewältigt" für
die Abbruchregel zählt, muss noch festgelegt werden. Die Hilfekette darf
nicht unendlich weiterlaufen, aber die konkrete Grenze ist noch nicht
bestätigt.

## 4. Abbruchregel einer Runde

Vereinbarter Grundsatz: - Wenn innerhalb einer Runde drei Aufgaben nicht
erfolgreich bewältigt werden, wird die aktuelle Runde abgebrochen. - Die
App zeigt einen kurzen, freundlichen Einspieler mit Saurio. - Saurio
erklärt sinngemäß: „Das war heute ganz schön knifflig. Macht nichts! Wir
suchen uns etwas Neues aus." - Das Kind erhält zwei Möglichkeiten: 1.
Runde noch einmal versuchen. 2. Eine neue Lernwelt aussuchen. - Bei
einem Neustart beginnt die Runde wieder mit sechs Aufgaben. - Eine
abgebrochene Runde zählt nicht als erfolgreiche Runde für die
Videobelohnung. - Bereits erfasste Lernstatistiken bleiben erhalten.

**Offene fachliche Definition:** „Drei nicht erfolgreich bewältigte
Aufgaben" muss technisch eindeutig definiert werden. Empfehlung zur
Abnahme: Eine Aufgabe zählt für diese Grenze erst dann als nicht
bewältigt, wenn die vorgesehene Hinweis-/Erklärungs-/Übungssequenz
abgeschlossen wurde und das Kind die Aufgabe weiterhin nicht lösen kann
oder die Aufgabe ausdrücklich überspringt. Der Agent soll diese
Definition vor Implementierung mit dem Auftraggeber bestätigen.

## 5. Erfolgreiche Runde und Videobelohnung

-   Genau sechs Aufgaben pro Runde.
-   Alle sechs Aufgaben müssen schließlich erfolgreich abgeschlossen
    sein.
-   Nach fünf erfolgreichen Runden wird eine Videobelohnung
    freigeschaltet.
-   Kind darf ein freigegebenes Video auswählen.
-   Ein Video darf genau einmal angesehen werden.
-   Nach Wiedergabe wird es als eingelöst markiert.
-   Anschließend beginnt der Fortschritt zur nächsten Belohnung wieder
    bei null von fünf.
-   Die Sammlung darf beliebig viele Eltern-Videos enthalten.
-   Belohnungsstatus und Lernstatistik werden getrennt gespeichert.

## 6. Videobereich und YouTube

Eltern: - YouTube-Link einfügen und verwalten; - Eintrag
bearbeiten/löschen; - Video aktivieren/deaktivieren; - nur aktive,
freigegebene Videos sind für das Kind auswählbar.

Kind: - sieht nur freigegebene Videos; - kann keine Suche ausführen; -
kann keine Empfehlungen oder andere Videos auswählen; - kann keine
externen Links öffnen; - kehrt nach dem Video automatisch zur App
zurück.

Vor Entwicklung ist ein technischer Prototyp zu erstellen, der
überprüft, ob die gewünschte eingeschränkte Wiedergabe mit aktuellen
YouTube-Richtlinien und Android-Player-Möglichkeiten zuverlässig
umsetzbar ist. Falls nicht, muss der Auftraggeber eine alternative
Videoquelle oder ein anderes Belohnungsmodell freigeben. Nicht ungeprüft
versprechen, dass ein YouTube-Link vollständig ohne YouTube-Oberfläche
oder Empfehlungen abgespielt werden kann.

## 7. Elternbereich: Statistikansichten

Mindestens folgende Ansichten: - Tagesübersicht; - längerfristige
Entwicklung über Wochen und Monate; - Übersicht nach Lernwelt; -
Übersicht nach Aufgabentyp; - beherrschte Fähigkeiten; - Fähigkeiten mit
weiterem Übungsbedarf; - Fehlversuche, Hinweise und Wiederholungen; -
Rundenverlauf und Belohnungsfortschritt.

Die Darstellung soll nicht nur Fehler zählen, sondern verständlich
erklären, was das Kind bereits kann und welche Fähigkeiten sich neu
entwickeln.

## 8. Responsive Gestaltung

-   Android-Smartphone und Android-Tablet mit einer gemeinsamen App.
-   Layout passt sich an Bildschirmgröße und Geräteausrichtung an.
-   Querformat ist bevorzugt.
-   Bei Drehung des Geräts darf kein Lernfortschritt verloren gehen.
-   Große Touchziele und klare Abstände.
-   Keine wichtigen Aktionen nur über kleine Symbole erreichbar machen.

## 9. Saurio -- Verhalten und Animationen

Saurio: - begrüßt das Kind; - stellt Aufgaben vor; - gibt Hinweise; -
lobt richtige Antworten; - begleitet Fortschritt; - reagiert bei
Erfolgen mit kurzen, einfachen Bewegungen; - erscheint beim
Rundenabbruch im kurzen Einspieler.

Animationen einfach und sparsam halten: Winken, Nicken, Hüpfen, kurze
Erfolgsbewegung. Die Aufgabe bleibt immer visuell und akustisch im
Vordergrund.

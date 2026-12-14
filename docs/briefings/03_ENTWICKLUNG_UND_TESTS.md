# Lerni -- Entwicklungsauftrag, offene Entscheidungen und Abnahmekriterien

## 1. Auftrag an den KI-Entwicklungsagenten

Entwickle ein MVP einer kindgerechten Vorschul-Lern-App namens Lerni für
Android-Smartphones und Android-Tablets.

Arbeite in nachvollziehbaren Schritten: 1. Anforderungen prüfen und
offene Punkte markieren. 2. Architekturvorschlag mit begründeter
Technologieentscheidung erstellen. 3. Datenmodell und
Navigationsstruktur entwerfen. 4. MVP implementieren. 5. automatisierte
Tests für Lern-, Runden- und Belohnungslogik erstellen. 6. auf
Android-Smartphone und Tablet testen. 7. Installations-/Build-Anleitung
und technische Dokumentation liefern.

Nicht bestätigte Entscheidungen nicht stillschweigend als verbindlich
behandeln. Rückfragen stellen oder Alternativen mit Auswirkungen und
Empfehlung dokumentieren.

## 2. Technische Empfehlungen -- noch zu bestätigen

Mögliche Ausgangsbasis: - Flutter/Dart für eine gemeinsame
Android-Codebasis. - SQLite oder eine geeignete lokale Datenbank für
Profile, Aufgabenmetadaten, Lernverlauf und Belohnungsstatus. -
Offlinefähige lokale Assets für Bilder und Audio. - Animationslösung wie
Rive oder Lottie, sofern sie zur gewählten Architektur passt. -
Medienwiedergabe über einen kontrollierten, getesteten Player.

Diese Punkte sind Empfehlungen und noch keine verbindlich bestätigten
Vorgaben.

## 3. Datenmodell -- Mindestanforderungen

Das Datenmodell soll mindestens folgende Konzepte getrennt abbilden: -
Kinderprofil (im MVP ein Profil; mehrere Profile später vorbereiten). -
Lernwelt. - Aufgabe und Aufgabenversion. - Fähigkeit/Lernziel. -
Altersstufe und Schwierigkeitsgrad. - Lernrunde mit Status (laufend,
erfolgreich, abgebrochen). - Aufgabenversuche, Hinweise und
Übungswiederholungen. - Lernereignisse/Statistik. - Eltern-PIN und
Einstellungen. - Videoeintrag mit Freigabestatus. -
Videobelohnung/Freischaltung und Einlösestatus.

Lernhistorie darf nicht durch das Einlösen einer Videobelohnung gelöscht
werden. Belohnungsfortschritt muss separat gespeichert werden.

## 4. Schwierigkeitsanpassung

Die App berücksichtigt: - Altersstufe 3, 4 oder 5 Jahre; - bisherige
Erfolge; - Fehlversuche; - benötigte Hinweise; - Wiederholungen; -
Aufgabentyp und Lernziel.

Nach wiederholten Erfolgen kann die Schwierigkeit schrittweise steigen.
Bei Schwierigkeiten wird sie reduziert oder es werden vorbereitende
Aufgaben angeboten. Keine abrupten Sprünge. Keine Zeitmessung als
Bewertung.

Der Agent soll eine nachvollziehbare, regelbasierte MVP-Logik
implementieren und dokumentieren. Keine undurchsichtige
KI-Personalisierung erforderlich.

## 5. Sicherheit und Datenschutz

-   Keine Kamera- oder Mikrofonberechtigung im MVP, da keine
    Aufnahme/Spracherkennung vorgesehen ist.
-   Keine unnötigen personenbezogenen Daten.
-   Keine Werbung oder Tracker im Kinderbereich.
-   Elternbereich durch PIN schützen.
-   Keine freien externen Links im Kinderbereich.
-   YouTube-Integration vor Freigabe auf Kindersicherheit und aktuelle
    Plattformregeln prüfen.
-   Lokale Datenbestände angemessen schützen.
-   Datenschutz- und Store-Anforderungen vor Veröffentlichung prüfen.

## 6. Akzeptanzkriterien

### Navigation und Lernwelten

-   [ ] Startbildschirm zeigt die sechs Lernwelten.
-   [ ] Kind kann eine Lernwelt selbst auswählen.
-   [ ] Eltern können Lernwelten aktivieren/deaktivieren.
-   [ ] Nach Auswahl wird eine Runde mit genau sechs Aufgaben erstellt.

### Aufgaben und Feedback

-   [ ] Aufgaben sind bildbasiert und ohne Lesekompetenz lösbar.
-   [ ] Deutsch und Englisch werden unterstützt.
-   [ ] Fehler führen zur vereinbarten freundlichen Hilfekette.
-   [ ] Hinweise, Fehlversuche und Wiederholungen werden gespeichert.
-   [ ] Richtige Antworten lösen passende Rückmeldung und optionale
    kurze Animation/Sounds aus.
-   [ ] Aufgabenbestand ist modular und auf mindestens 50 Aufgaben je
    Lernwelt ausbaubar.

### Rundenlogik

-   [ ] Eine Runde enthält genau sechs Aufgaben.
-   [ ] Runde zählt nur bei sechs schließlich erfolgreich gelösten
    Aufgaben.
-   [ ] Abbruchregel nach drei nicht erfolgreich bewältigten Aufgaben
    ist umgesetzt, sobald die genaue Definition bestätigt ist.
-   [ ] Bei Abbruch erscheint der Saurio-Einspieler.
-   [ ] Kind kann erneut versuchen oder eine andere Lernwelt wählen.
-   [ ] Neustart beginnt mit sechs Aufgaben.
-   [ ] Abgebrochene Runde zählt nicht zur Videobelohnung.

### Belohnungen

-   [ ] Nach fünf erfolgreichen Runden wird eine Videobelohnung
    freigeschaltet.
-   [ ] Kind kann ein aktives, elternseitig freigegebenes Video
    auswählen.
-   [ ] Jedes Video kann nur einmal pro Freischaltung abgespielt werden.
-   [ ] Nach dem Abspielen wird die Belohnung als eingelöst gespeichert.
-   [ ] Nach weiteren fünf erfolgreichen Runden wird erneut eine
    Belohnung freigeschaltet.
-   [ ] Lernstatistiken bleiben unabhängig vom Belohnungsstatus
    erhalten.
-   [ ] Technische YouTube-Einschränkungen sind nachweislich geprüft;
    keine ungesicherte Kindersicherheitszusage.

### Elternbereich und Statistik

-   [ ] Elternbereich ist durch versteckten Einstieg, Elternaufgabe und
    PIN geschützt.
-   [ ] Eltern können Videos verwalten.
-   [ ] Eltern können Lernwelten ein-/ausschalten.
-   [ ] Eltern können PIN und Audioeinstellungen verwalten.
-   [ ] Eltern sehen Tages- und Langzeitstatistiken.
-   [ ] Statistik zeigt Fähigkeiten, Stärken und Übungsbedarf.
-   [ ] Statistik zeigt Fehlversuche, Hinweise und Wiederholungen.

### Geräte und Offline

-   [ ] App funktioniert auf Android-Smartphone und Tablet.
-   [ ] Layout passt sich an Hoch- und Querformat an.
-   [ ] Lerninhalte und Fortschritt funktionieren offline.
-   [ ] Internetabhängigkeit der Video-Wiedergabe wird klar behandelt.
-   [ ] Geräteausrichtung oder App-Neustart führt nicht zum Verlust
    bereits gespeicherter Fortschritte.

## 7. Vor Implementierung noch zu bestätigende Punkte

1.  **Technologie:** Flutter/Dart und SQLite als verbindliche Basis
    freigeben oder Alternativen prüfen.
2.  **Fehlergrenze pro Aufgabe:** Nach welcher genauen Anzahl/Art von
    Versuchen gilt eine Aufgabe als nicht bewältigt und zählt gegen die
    drei Aufgaben der Runden-Abbruchregel?
3.  **YouTube:** Ist ein eingeschränkter YouTube-Player unter den
    aktuellen Richtlinien und technischen Bedingungen ausreichend
    sicher? Falls nicht, welche Alternative wird akzeptiert?
4.  **Stimmen:** Soll die Stimme von Saurio fest vorgegeben sein oder
    sollen Eltern zwischen männlicher und weiblicher Stimme wählen
    können?
5.  **Video-Quelle:** Sind ausschließlich YouTube-Links gewünscht oder
    sollen zusätzlich lokale Videodateien unterstützt werden? Bisher
    wurde YouTube-Link-Eingabe ausgewählt; lokale Dateien sind nicht
    bestätigt.

## 8. Nicht-MVP / spätere Erweiterungen

-   Cloud-Synchronisierung.
-   Elternverwaltung per Smartphone.
-   Mehrere Kinderprofile.
-   iOS.
-   auswählbare Themenwelten.
-   tägliche Zeit- und Videolimits.
-   PDF-/Excel-Export.
-   Spracherkennung/Nachsprechen.
-   zusätzliche Lerninhalte und weitere Aufgabentypen.

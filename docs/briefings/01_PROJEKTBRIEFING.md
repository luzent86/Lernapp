# Lerni -- Projektbriefing für den KI-Entwicklungsagenten

**Dokumenttyp:** Produkt- und MVP-Briefing\
**Projektname:** Lerni (bestätigter Arbeitsname)\
**Zielplattform:** Android-Smartphones und Android-Tablets\
**Zielgruppe:** Kinder von 3 bis 5 Jahren\
**Hauptgerät:** Android-Tablet\
**Sprache der App:** Deutsch, mit zusätzlicher Englisch-Lernwelt

## 1. Produktvision

Lerni ist eine kindgerechte Vorschul-Lern-App, in der Kinder selbst eine
von sechs Lernwelten auswählen und dort jeweils eine Lernrunde mit genau
sechs Aufgaben absolvieren. Die App erklärt Aufgaben mit Sprache,
Bildern und einfachen Interaktionen. Der Schwierigkeitsgrad wird alters-
und leistungsabhängig angepasst.

Nach fünf erfolgreich abgeschlossenen Lernrunden wird ein Video aus
einer von den Eltern freigegebenen Sammlung als Belohnung verfügbar. Das
Video kann einmal angesehen werden. Danach ist es verbraucht; nach fünf
weiteren erfolgreichen Runden wird die nächste Videobelohnung
freigeschaltet.

Die App soll Lernen ohne Zeitdruck, Minuspunkte oder beschämende
Rückmeldungen ermöglichen. Gleichzeitig soll sie Konzentration und
Ausdauer fördern.

## 2. Zielgruppe und Bedienprinzipien

-   Kinder im Alter von 3--5 Jahren.
-   Bedienung überwiegend über große, gut erkennbare Symbole und
    Touchflächen.
-   Möglichst wenig Text auf Kinderbildschirmen.
-   Aufgaben sollen ohne Lesekompetenz lösbar sein.
-   Bildbasierte Aufgaben; keine Schreibübungen und kein Nachzeichnen
    von Buchstaben im MVP.
-   Freundliche, ruhige und motivierende Rückmeldungen.
-   Keine Zeitmessung als Leistungsdruck und keine Minuspunkte.
-   Altersstufe und tatsächliche Leistung beeinflussen die
    Schwierigkeit.

## 3. Plattform und technische Leitplanken

-   Eine gemeinsame responsive Android-App für Smartphones und Tablets.
-   Tablet ist das primäre Zielgerät.
-   Die Oberfläche passt sich automatisch an Hoch- und Querformat an;
    Querformat ist die bevorzugte Darstellung.
-   MVP lokal nutzbar und möglichst offline-first.
-   Lerninhalte, Aufgaben, Fortschritt und benötigte Audiodateien sollen
    lokal verfügbar sein.
-   Internet wird mindestens für die Wiedergabe von YouTube-Videos
    benötigt.
-   Lokale Datenspeicherung im MVP.
-   Datenmodell so gestalten, dass spätere Cloud-Synchronisierung und
    mehrere Kinderprofile möglich sind.
-   iOS ist nicht Teil des MVP, soll architektonisch aber nicht unnötig
    ausgeschlossen werden.

**Technologie noch nicht endgültig bestätigt:** Flutter/Dart und SQLite
wurden als mögliche Umsetzung vorgeschlagen, sind aber vom Auftraggeber
noch nicht ausdrücklich freigegeben. Der Agent soll vor einer
endgültigen Architekturentscheidung die Optionen kurz begründen und die
Entscheidung dokumentieren.

## 4. Die sechs Lernwelten

1.  **Zahlenwelt:** Zählen, Zahlen erkennen, Mengen vergleichen und
    erste einfache Rechnungen.
2.  **Sprachwelt Deutsch:** Bilder, Wörter, Laute und einfache
    sprachliche Zuordnungen.
3.  **Englisch-Lernwelt:** Englische Wörter über Bilder, Audio,
    Wiederholung, Zuordnung und kurze Hörspiele; deutsche Erklärungen
    sind möglich.
4.  **Formen und Farben:** Farben, Formen und einfache Zuordnungen
    erkennen.
5.  **Denkspiele:** Muster, Reihenfolgen, Paare und Zusammenhänge.
6.  **Gedächtnis und Konzentration:** Merkspiele, Wiedererkennen und
    altersgerechte Konzentrationsaufgaben.

Das Kind wählt die Lernwelt selbst. Nach der Auswahl stellt die App
automatisch eine passende Runde mit genau sechs Aufgaben zusammen.

## 5. Aufgabenbestand und Erweiterbarkeit

-   Ziel: mindestens 50 unterschiedliche Aufgaben je Lernwelt, möglichst
    mehr.
-   Aufgabenbestand modular und erweiterbar aufbauen.
-   Inhalte nach Lernwelt, Fähigkeit, Aufgabentyp, Altersstufe und
    Schwierigkeitsgrad verschlagworten.
-   Aufgabentypen können unter anderem sein: Bilder auswählen/zuordnen,
    zählen, Drag-and-drop, Farben und Formen erkennen, Geräusche/Wörter
    zuordnen, Muster und Reihenfolgen sowie Gedächtnisspiele.
-   Die Aufgaben müssen ohne Internet spielbar sein, sofern sie keine
    ausdrücklich online benötigte Funktion enthalten.
-   Der Agent soll keine bloß kosmetischen Duplikate als eigenständige
    Aufgaben zählen.

## 6. Begleitfigur Saurio

Saurio ist der persönliche Dino-Begleiter des Kindes.

-   Saurio besitzt eine feste, freundliche Stimme.
-   Einfache Animationen: beispielsweise winken, nicken, hüpfen oder bei
    Erfolg kurz tanzen.
-   Animationen bleiben zurückhaltend; Lerninhalte stehen im
    Mittelpunkt.
-   Saurio begrüßt das Kind, erklärt Aufgaben, gibt freundliche Hinweise
    und begleitet den Lernfortschritt.
-   Keine überladenen Animationen oder dauerhafte Hintergrundmusik.

## 7. Audio und Geräusche

-   Freundliche männliche und weibliche Stimmen sind gewünscht.
-   Saurio soll eine eigene feste Stimme haben. Ob Eltern die Stimme
    auswählen können oder ob weitere Figuren eigene Stimmen erhalten,
    ist noch offen.
-   Deutsche und englische Sprachausgabe.
-   Aufgaben erklären/vorlesen, Hinweise geben, loben und Erfolge
    melden.
-   Englische Wörter deutlich aussprechen; bei Englisch-Aufgaben kann
    eine deutsche Erklärung folgen.
-   Keine verpflichtende Spracheingabe und keine Spracherkennung im MVP.
-   Keine dauerhafte Hintergrundmusik.
-   Kurze Erfolgsmelodien und passende Geräusche sind erwünscht.
-   Lautstärke und Soundeinstellungen sollen im Elternbereich steuerbar
    sein.
-   Offlinefähige Audiodateien bevorzugen.

## 8. Belohnungssystem

-   Eine Lernrunde besteht aus genau sechs Aufgaben.
-   Eine Runde zählt nur dann als erfolgreich, wenn alle sechs Aufgaben
    schließlich erfolgreich abgeschlossen wurden.
-   Nach fünf erfolgreichen Runden wird eine Videobelohnung
    freigeschaltet.
-   Das Kind kann aus den von den Eltern freigegebenen Videos auswählen.
-   Jedes freigeschaltete Video darf genau einmal angesehen werden.
-   Nach dem Abspielen wird die Belohnung als verbraucht markiert.
-   Nach fünf weiteren erfolgreichen Runden wird erneut ein Video
    freigeschaltet.
-   Die Eltern dürfen beliebig viele Videos verwalten; keine künstliche
    Begrenzung der Sammlung.
-   Keine freie YouTube-Suche, keine Empfehlungen, keine externe
    Navigation für das Kind.
-   Nach Ende der Wiedergabe automatische Rückkehr in Lerni.
-   Die technische Machbarkeit einer kontrollierten YouTube-Wiedergabe
    ohne unerwünschte Navigation/Empfehlungen muss vor Implementierung
    anhand der aktuellen Plattform- und YouTube-Vorgaben geprüft werden.
    Keine Sicherheitsgarantie behaupten, bevor dies getestet wurde.

## 9. Elternbereich

Eigener geschützter Bereich innerhalb derselben App.

Zugang: - Versteckte Schaltfläche. - Zusätzliche einfache Elternaufgabe,
beispielsweise eine Rechenaufgabe. - Anschließend vierstelliger
Eltern-PIN. - Der PIN ist der eigentliche Zugangsschutz; die
Rechenaufgabe ist nur eine zusätzliche Hürde.

Funktionen: - Videos hinzufügen, bearbeiten, löschen und
aktivieren/deaktivieren. - YouTube-Links verwalten. - Lernwelten
aktivieren/deaktivieren. - Lernstatistiken und Fähigkeitsentwicklung
ansehen. - PIN ändern. - Lautstärke, Stimmen und Sounds einstellen. -
Fortschritt des Kindes ansehen.

## 10. Statistik und Lernfortschritt

Detaillierte Statistik ist ein wesentlicher Bestandteil des MVP.

Zu erfassen und darzustellen: - bearbeitete Aufgaben; - richtige und
falsche Antwortversuche; - Erfolgsquote; - Lernzeit und Anzahl der
Lernrunden; - erfolgreich abgeschlossene und abgebrochene Runden; -
Fehlversuche, Wiederholungen und verwendete Hinweise; - Ergebnisse nach
Lernwelt und Aufgabentyp; - Fähigkeiten, die das Kind bereits sicher
beherrscht; - Fähigkeiten, bei denen noch Unsicherheit besteht; - neu
entwickelte Fähigkeiten und Fortschritt über Tage, Wochen und Monate; -
Entwicklung des Schwierigkeitsgrades.

Statistiken dürfen nicht durch das Einlösen von Belohnungen gelöscht
oder zurückgesetzt werden. Belohnungsfortschritt und Lernstatistik sind
getrennt zu speichern.

PDF-/Excel-Export ist nicht Teil des MVP.

## 11. Datenschutz und Kindersicherheit

-   Datensparsamkeit: nur Daten erfassen, die für Lernfunktion,
    Fortschritt und Elternstatistik erforderlich sind.
-   Lokale Speicherung im MVP.
-   Kein Kamera-Zugriff erforderlich.
-   Keine Audio-/Videoaufzeichnung des Kindes im MVP.
-   Keine freien externen Links oder Browsernavigation im Kinderbereich.
-   Kein freier YouTube-Zugriff.
-   Elternbereich schützen.
-   Keine Werbung oder unnötige Drittanbieter-Tracker im Kinderbereich.
-   Vor Veröffentlichung Datenschutz- und Plattformanforderungen für
    Kinder-Apps prüfen.

## 12. Nicht Bestandteil des MVP

-   Cloud-Synchronisierung.
-   Elternverwaltung über ein separates Smartphone oder Webportal.
-   Mehrere Kinderprofile (Datenmodell vorbereiten).
-   iOS-App.
-   auswählbare Themenwelten, z. B. Dinosaurier, Hunde, Weltraum oder
    Unterwasserwelt.
-   Zeitlimits und tägliche Nutzungsbegrenzungen.
-   Statistikexport als PDF/Excel.
-   Spracherkennung oder Nachsprechen.
-   Schreibübungen und Buchstaben-Nachzeichnen.
-   freie YouTube-Suche oder Empfehlungen.

## 13. Produktprinzipien

1.  Kindgerechte Bedienbarkeit hat Vorrang vor Funktionsfülle.
2.  Lerninhalte bleiben im Mittelpunkt; Animationen sind unterstützend.
3.  Fehler werden freundlich behandelt, aber Lernfortschritt und
    Konzentration werden ernst genommen.
4.  Lernstatistik bleibt dauerhaft erhalten und ist unabhängig von
    Belohnungen.
5.  Kinder können den geschützten Elternbereich und externe Inhalte
    nicht frei aufrufen.
6.  Inhalte und Aufgaben müssen modular erweiterbar sein.

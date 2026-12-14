# YouTube-Wiedergabe: was geprüft ist und was nicht

Stand: 2026-12-14. Geprüft wurden die aktuellen YouTube-API-Regeln (Required Minimum Functionality, Developer Policies). **Die Wiedergabe auf einem echten Gerät ist noch nicht getestet.** Es gibt keine Sicherheitsgarantie, bevor das auf deinem Tablet ausprobiert wurde (Checkliste unten).

## Was die Regeln verlangen
- Der eingebettete Player darf nicht verändert, verdeckt oder überlagert werden, auch Logo und Links nicht.
- Vorschläge am Ende lassen sich nicht ganz abschalten. Mit `rel=0` (in Lerni eingeschaltet) kommen sie nur noch vom selben Kanal.
- Apps für Kinder müssen sich bei Google als „kindgerichtet“ melden, dürfen keine personalisierte Werbung nutzen. Bei „Für Kinder“-Videos muss Tracking aus sein.

## Was Lerni dagegen tut
- Offizieller eingebetteter Player (`youtube_player_iframe`), `rel=0`, kein Vollbild-Button, keine Untertitel.
- Die Wiedergabe wird sofort beendet und Lerni kehrt zurück, wenn
  - das Video zu Ende ist,
  - der Player auf ein anderes Video wechselt (Kind tippt einen Vorschlag an),
  - die App in den Hintergrund geht (z. B. weil Logo oder Titel die YouTube-App öffnen),
  - das Kind zurück drückt.
- Die Belohnung gilt als eingelöst, sobald die Wiedergabe begonnen hat.

## Was Lerni nicht verhindern kann
- Ein Tipp auf Logo oder Titel im Player öffnet die YouTube-App oder den Browser. Das Paket erlaubt hier keinen Eingriff, und Überdecken wäre regelwidrig. Lerni erkennt es nur nachträglich.
- Vor dem Video kann YouTube Werbung zeigen, auch das entscheidet YouTube.
- Empfehlung: **Android-Bildschirmfixierung** (je nach Hersteller unter Einstellungen > Sicherheit, „App-Fixierung“ oder „Bildschirm fixieren“) einschalten und Lerni fixieren. Dann kann das Kind die App nicht verlassen.

## Testliste für dein Tablet
1. Video aus der Belohnung abspielen: läuft es, kehrt Lerni am Ende zurück?
2. Während des Videos Pause drücken: erscheinen Vorschläge? Antippen: wird abgebrochen?
3. Logo oder Titel antippen: was passiert, wo landet das Kind nach „Zurück“?
4. Ohne Internet: kommt eine verständliche Meldung statt einer Sackgasse? (Lokale Videodateien gehen immer.)
5. Mit Bildschirmfixierung wiederholen.

Wenn Punkt 3 oder 4 nicht zufriedenstellend ist, sind lokale Videodateien die sichere Alternative.

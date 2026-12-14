# Lerni bauen und installieren

## Fertige APK holen (ohne eigene Entwicklungsumgebung)
Bei jedem Stand auf `main` baut GitHub Actions automatisch eine APK:
1. Auf GitHub im Repo den Reiter **Actions** öffnen, den neuesten Lauf „Android“ wählen.
2. Unten unter **Artifacts** `lerni-apk` herunterladen und entpacken.
3. `app-release.apk` aufs Android-Gerät kopieren und öffnen. Android fragt einmalig nach der Erlaubnis, Apps aus dieser Quelle zu installieren.

Die APK ist mit dem Debug-Schlüssel signiert und nur für den privaten Gebrauch gedacht. Für den Play Store braucht es später einen eigenen Signaturschlüssel.

## Selbst bauen
Voraussetzungen: Flutter (stable), Android SDK, Java 17.
```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter build apk --release
```
Die APK liegt danach unter `build/app/outputs/flutter-apk/app-release.apk`.
Zum Ausprobieren am angeschlossenen Gerät: `flutter run`.

## Empfehlung für den Einsatz mit Kind
- Android-Bildschirmfixierung einschalten und Lerni fixieren (siehe `docs/YOUTUBE.md`).
- Im Elternbereich (unten rechts lange drücken, Rechenaufgabe, PIN) Alter, Lernwelten und Videos einstellen.
- Sprachausgabe nutzt vorerst die Stimme des Geräts. Dafür muss auf dem Gerät eine deutsche (und für English eine englische) Sprachausgabe installiert sein.

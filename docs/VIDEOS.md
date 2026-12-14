# Beispielvideos

Die App liefert zwei frei lizenzierte Filme als Belohnungsvideos mit. Sie werden beim ersten Start in den App-Speicher kopiert und lassen sich im Elternbereich ausschalten oder löschen.

| Datei | Titel | Quelle | Lizenz |
|---|---|---|---|
| `caminandes_1_gran_dillama.mp4` | Caminandes: Lama Lama (Gran Dillama) | https://download.blender.org/demo/movies/caminandes_gran_dillama.mp4.zip | CC BY 3.0, © Blender Foundation, caminandes.com |
| `big_buck_bunny.mp4` | Big Buck Bunny | https://download.blender.org/peach/bigbuckbunny_movies/BigBuckBunny_320x180.mp4.zip | CC BY 3.0, © Blender Foundation, peach.blender.org |

Beide Dateien wurden für die App verkleinert (320x180, H.264, Mono-Ton, zusammen ca. 10 MB). Es wurde nichts am Inhalt geändert. Ein Neuenkodieren mit ffmpeg:

```
ffmpeg -i quelle.mp4 -vf scale=320:180 -c:v libx264 -crf 30 -c:a aac -b:a 48k -ac 1 -movflags +faststart ziel.mp4
```

Neue Videos: Datei nach `assets/videos/` legen und in `manifest.json` eintragen. Hinweis: Wer die Videos anzeigt, muss die Urheber nennen (siehe Tabelle). Caminandes 2 und 3 liegen nicht auf dem freigegebenen Mirror und sind bisher nicht enthalten.

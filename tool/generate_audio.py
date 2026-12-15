"""Erzeugt die Sprachaufnahmen für Lerni mit den Microsoft-Edge-Stimmen.

Aufruf (im Repo-Hauptordner):
    pip install edge-tts
    python3 tool/generate_audio.py

Liest tool/audio_lines.json (kommt aus test/audio_lines_test.dart) und legt
je Satz assets/audio/<key>.mp3 an. Vorhandene Dateien werden übersprungen.
"""
import asyncio, json, pathlib, sys
import edge_tts

VOICES = {
    # Saurio: warme, freundliche Stimme, etwas höher und langsamer für Kinder.
    'de': dict(voice='de-DE-KatjaNeural', rate='-12%', pitch='+12Hz'),
    # Englische Wörter: klare Kinderstimme, langsam.
    'en': dict(voice='en-US-AnaNeural', rate='-20%', pitch='+0Hz'),
}
OUT = pathlib.Path('assets/audio')


async def one(sem, line):
    path = OUT / f"{line['key']}.mp3"
    if path.exists():
        return
    v = VOICES[line['lang']]
    async with sem:
        for attempt in range(4):
            try:
                await edge_tts.Communicate(line['text'], v['voice'], rate=v['rate'],
                                           pitch=v['pitch']).save(str(path))
                return
            except Exception as e:  # Netzwerkfehler: erneut versuchen
                print('Fehler', line['text'], e, file=sys.stderr)
                await asyncio.sleep(2 * (attempt + 1))
        path.unlink(missing_ok=True)


async def main():
    lines = json.load(open('tool/audio_lines.json', encoding='utf-8'))
    sem = asyncio.Semaphore(5)
    await asyncio.gather(*(one(sem, l) for l in lines))
    missing = [l for l in lines if not (OUT / f"{l['key']}.mp3").exists()]
    print(f'{len(lines) - len(missing)} von {len(lines)} Dateien fertig')
    sys.exit(1 if missing else 0)

asyncio.run(main())

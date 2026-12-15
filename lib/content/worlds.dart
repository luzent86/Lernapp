import '../domain/task_meta.dart';
import 'data.dart';
import 'task.dart';

class World {
  const World(this.id, this.name, this.emoji);
  final String id;
  final String name;
  final String emoji;
}

const worlds = <World>[
  World('zahlen', 'Zahlenwelt', '🔢'),
  World('deutsch', 'Sprachwelt', '🗣️'),
  World('englisch', 'English', '🇬🇧'),
  World('formen', 'Formen und Farben', '🔷'),
  World('denken', 'Denkspiele', '🧩'),
  World('gedaechtnis', 'Gedächtnis', '🧠'),
];

SpeechLine _de(String s) => SpeechLine(s);

/// Baut eine Aufgabe. [hint]/[tip]/[explain] sind Saurios Hilfe-Stufen.
ChoiceTask _task({
  required String world,
  required String type,
  required String skill,
  required int difficulty,
  required String key,
  required List<SpeechLine> intro,
  required List<Visual> options,
  required int correct,
  required String hint,
  required String tip,
  required String explain,
  Visual? stimulus,
  List<Visual>? memorize,
  List<SpeechLine>? explainExtra,
}) {
  return ChoiceTask(
    meta: TaskMeta(
      taskId: '$world/$type/$key',
      worldId: world,
      taskType: type,
      skillId: skill,
      difficulty: difficulty,
    ),
    intro: intro,
    stimulus: stimulus,
    memorize: memorize,
    options: options,
    correct: correct,
    hint: [_de(hint)],
    tip: [_de(tip)],
    explanation: [_de(explain), ...?explainExtra],
  );
}

/// Wählt [count] Antworten: die richtige plus Ablenker aus [pool], die sich
/// deterministisch aus [seed] ergeben. Gibt Optionen und Index der richtigen.
(List<Visual>, int) _options(
    Visual right, List<Visual> pool, int count, int seed) {
  final others = pool.where((v) => v.key != right.key).toList();
  final picked = <Visual>[];
  for (var i = 0; picked.length < count - 1; i++) {
    picked.add(others[(seed * 3 + i * 2 + 1) % others.length]);
    if (picked.map((p) => p.key).toSet().length != picked.length) {
      picked.removeLast();
      if (i > others.length * 2) break;
    }
  }
  final at = seed % count;
  picked.insert(at, right);
  return (picked, at);
}

int _optCount(int difficulty) => difficulty <= 2 ? 3 : 4;

List<ChoiceTask> zahlenTasks() {
  final out = <ChoiceTask>[];
  // Zählen: N Dinge zählen, passende Zahl wählen.
  for (var n = 1; n <= 10; n++) {
    for (var i = 0; i < 4; i++) {
      final item = countables[(n + i) % countables.length];
      final d = n <= 3 ? 1 : n <= 5 ? 2 : n <= 7 ? 3 : n <= 9 ? 4 : 5;
      final (opts, c) = _options(NumberVisual(n),
          [for (var k = 1; k <= 10; k++) NumberVisual(k)], _optCount(d), n + i);
      out.add(_task(
        world: 'zahlen', type: 'zaehlen', skill: 'zaehlen',
        difficulty: d, key: '$n-$i',
        intro: [_de('Wie viele ${item.de} siehst du? Tippe auf die richtige Zahl.')],
        stimulus: GroupVisual(item.emoji, n), options: opts, correct: c,
        hint: 'Schau noch einmal genau hin und zähle mit dem Finger.',
        tip: 'Tippe jedes Ding einmal an und zähle leise mit.',
        explain: 'Das sind $n ${item.de}. Wir zählen zusammen bis $n.',
      ));
    }
  }
  // Menge zur Zahl: passende Gruppe wählen.
  for (var n = 1; n <= 8; n++) {
    final item = countables[(n * 2) % countables.length];
    final d = n <= 3 ? 1 : n <= 5 ? 2 : 3;
    final (opts, c) = _options(GroupVisual(item.emoji, n),
        [for (var k = 1; k <= 9; k++) GroupVisual(item.emoji, k)],
        _optCount(d), n);
    out.add(_task(
      world: 'zahlen', type: 'menge', skill: 'menge_zur_zahl',
      difficulty: d, key: '$n',
      intro: [_de('Welche Gruppe hat $n ${item.de}?')],
      stimulus: NumberVisual(n), options: opts, correct: c,
      hint: 'Zähle bei jeder Gruppe nach.',
      tip: 'Die richtige Gruppe hat genau $n ${item.de}.',
      explain: 'Hier sind $n ${item.de}. Das passt zur Zahl $n.',
    ));
  }
  // Mehr oder weniger.
  for (var a = 1; a <= 8; a++) {
    for (var b = a + 1; b <= 8; b++) {
      final item = countables[(a + b) % countables.length];
      final more = (a + b) % 2 == 0;
      final right = more ? b : a;
      final wrong = more ? a : b;
      final d = (b - a) >= 4 ? 1 : (b - a) >= 3 ? 2 : (b - a) == 2 ? 3 : 4;
      out.add(_task(
        world: 'zahlen', type: 'vergleich', skill: 'mengen_vergleichen',
        difficulty: d, key: '$a-$b-${more ? "mehr" : "weniger"}',
        intro: [_de(more
            ? 'Wo sind mehr ${item.de}? Tippe auf die größere Gruppe.'
            : 'Wo sind weniger ${item.de}? Tippe auf die kleinere Gruppe.')],
        options: (a + b) % 4 < 2
            ? [GroupVisual(item.emoji, right), GroupVisual(item.emoji, wrong)]
            : [GroupVisual(item.emoji, wrong), GroupVisual(item.emoji, right)],
        correct: (a + b) % 4 < 2 ? 0 : 1,
        hint: 'Zähle beide Gruppen nacheinander.',
        tip: 'Eine Gruppe hat $a, die andere $b ${item.de}.',
        explain: more
            ? '$b ist mehr als $a. Die Gruppe mit $b hat mehr.'
            : '$a ist weniger als $b. Die Gruppe mit $a hat weniger.',
      ));
    }
  }
  // Erste Rechnungen mit Bildern.
  for (var a = 1; a <= 5; a++) {
    for (var b = 1; b <= 5 && a + b <= 8; b++) {
      final item = countables[(a * b) % countables.length];
      final sum = a + b;
      final d = sum <= 4 ? 3 : sum <= 6 ? 4 : 5;
      final (opts, c) = _options(NumberVisual(sum),
          [for (var k = 1; k <= 10; k++) NumberVisual(k)], 4, a + b * 2);
      out.add(_task(
        world: 'zahlen', type: 'rechnen', skill: 'plus_bis_8',
        difficulty: d, key: '$a+$b',
        intro: [_de('Hier sind $a ${item.de}. Es kommen $b dazu. Wie viele sind es zusammen?')],
        stimulus: GroupVisual(item.emoji, sum), options: opts, correct: c,
        hint: 'Zähle alle ${item.de} zusammen.',
        tip: 'Erst $a, dann zählst du $b weiter.',
        explain: '$a und $b sind zusammen $sum.',
      ));
    }
  }
  return out;
}

List<ChoiceTask> deutschTasks() {
  final out = <ChoiceTask>[];
  final letters = {for (final w in wordItems) w.letter}.toList()..sort();
  for (var i = 0; i < wordItems.length; i++) {
    final w = wordItems[i];
    final d = 1 + i % 3 + (i % 5 == 0 ? 1 : 0);
    // Anfangslaut.
    final (lOpts, lc) = _options(LetterVisual(w.letter),
        [for (final l in letters) LetterVisual(l)], _optCount(d), i);
    out.add(_task(
      world: 'deutsch', type: 'anlaut', skill: 'anlaute',
      difficulty: d + 1 > 5 ? 5 : d + 1, key: w.de,
      intro: [_de('Womit fängt das Wort ${w.de} an? Tippe auf den Anfangsbuchstaben.')],
      stimulus: EmojiVisual(w.emoji), options: lOpts, correct: lc,
      hint: 'Sprich das Wort langsam und höre auf den ersten Laut.',
      tip: 'Das Wort ${w.de} fängt an mit ${w.letter}.',
      explain: 'Das Wort ${w.de} beginnt mit dem Buchstaben ${w.letter}.',
    ));
    // Wort zu Bild.
    final (pOpts, pc) = _options(EmojiVisual(w.emoji),
        [for (final x in wordItems) EmojiVisual(x.emoji)], _optCount(d), i);
    out.add(_task(
      world: 'deutsch', type: 'wort_bild', skill: 'woerter_bilder',
      difficulty: d, key: w.de,
      intro: [_de('Wo ist ${w.withArt}? Tippe auf das richtige Bild.')],
      options: pOpts, correct: pc,
      hint: 'Höre noch einmal genau hin: ${w.withArt}.',
      tip: 'Schau dir jedes Bild in Ruhe an.',
      explain: 'Das hier ist ${w.withArt}.',
    ));
  }
  return out;
}

List<ChoiceTask> englischTasks() {
  final out = <ChoiceTask>[];
  for (var i = 0; i < englishItems.length; i++) {
    final w = englishItems[i];
    final d = 1 + i % 4;
    final (opts, c) = _options(EmojiVisual(w.emoji),
        [for (final x in englishItems) EmojiVisual(x.emoji)], _optCount(d), i);
    out.add(_task(
      world: 'englisch', type: 'vokabel', skill: 'vokabeln',
      difficulty: d, key: w.en,
      intro: [const SpeechLine('Tippe auf'), SpeechLine(w.en, lang: 'en')],
      options: opts, correct: c,
      hint: 'Höre das Wort noch einmal.',
      tip: 'Schau dir die Bilder an. Welches passt?',
      explain: 'Auf Englisch heißt ${w.withArt} ',
      explainExtra: [SpeechLine(w.en, lang: 'en')],
    ));
  }
  for (var i = 0; i < colors.length; i++) {
    final col = colors[i];
    final (opts, c) = _options(ColorVisual(col.argb),
        [for (final x in colors) ColorVisual(x.argb)], 3, i);
    out.add(_task(
      world: 'englisch', type: 'farbe_en', skill: 'farben_englisch',
      difficulty: 2 + i % 2, key: col.en,
      intro: [const SpeechLine('Tippe auf'), SpeechLine(col.en, lang: 'en')],
      options: opts, correct: c,
      hint: 'Höre das Wort noch einmal.',
      tip: 'Es ist die Farbe ${col.de}.',
      explain: 'Auf Englisch heißt ${col.de} ',
      explainExtra: [SpeechLine(col.en, lang: 'en')],
    ));
  }
  for (var n = 1; n <= 10; n++) {
    final item = countables[n % countables.length];
    final (opts, c) = _options(GroupVisual(item.emoji, n),
        [for (var k = 1; k <= 10; k++) GroupVisual(item.emoji, k)],
        n <= 4 ? 3 : 4, n);
    out.add(_task(
      world: 'englisch', type: 'zahl_en', skill: 'zahlen_englisch',
      difficulty: n <= 3 ? 2 : n <= 6 ? 3 : 4, key: englishNumbers[n - 1],
      intro: [const SpeechLine('Tippe auf'), SpeechLine(englishNumbers[n - 1], lang: 'en')],
      options: opts, correct: c,
      hint: 'Höre die Zahl noch einmal und zähle mit.',
      tip: 'Zähle bei jeder Gruppe nach.',
      explain: 'Auf Englisch heißt $n ',
      explainExtra: [SpeechLine(englishNumbers[n - 1], lang: 'en')],
    ));
  }
  return out;
}

List<ChoiceTask> formenTasks() {
  final out = <ChoiceTask>[];
  const base = 0xFF1E88E5;
  // Farben erkennen.
  for (var i = 0; i < colors.length; i++) {
    final col = colors[i];
    final (opts, c) = _options(ColorVisual(col.argb),
        [for (final x in colors) ColorVisual(x.argb)], i < 4 ? 3 : 4, i);
    out.add(_task(
      world: 'formen', type: 'farbe', skill: 'farben',
      difficulty: i < 4 ? 1 : 2, key: col.de,
      intro: [_de('Tippe auf die Farbe ${col.de}.')],
      options: opts, correct: c,
      hint: 'Schau dir alle Farben noch einmal an.',
      tip: 'Das ist die Farbe ${col.de}, wie ${_colorThing(i)}.',
      explain: 'Das hier ist ${col.de}.',
    ));
  }
  // Formen erkennen.
  for (var i = 0; i < shapes.length; i++) {
    final s = shapes[i];
    final (opts, c) = _options(ShapeVisual(s.kind, base),
        [for (final x in shapes) ShapeVisual(x.kind, base)], i < 4 ? 3 : 4, i);
    out.add(_task(
      world: 'formen', type: 'form', skill: 'formen',
      difficulty: i < 3 ? 1 : i < 5 ? 2 : 3, key: s.de,
      intro: [_de('Suche ${s.article} ${s.de}.')],
      options: opts, correct: c,
      hint: 'Schau dir die Formen noch einmal genau an.',
      tip: 'Fahre mit dem Finger die Kanten nach.',
      explain: 'Das ist ${s.article} ${s.de}.',
    ));
  }
  // Gleiche Form finden.
  for (var i = 0; i < shapes.length; i++) {
    final s = shapes[i];
    final col = colors[(i + 2) % colors.length];
    final (opts, c) = _options(ShapeVisual(s.kind, colors[(i + 5) % colors.length].argb),
        [for (final x in shapes) ShapeVisual(x.kind, colors[(i + 5) % colors.length].argb)],
        3, i);
    out.add(_task(
      world: 'formen', type: 'form_gleich', skill: 'formen_zuordnen',
      difficulty: 2 + i % 2, key: s.de,
      intro: [_de('Welche Form sieht genauso aus? Tippe darauf.')],
      stimulus: ShapeVisual(s.kind, col.argb), options: opts, correct: c,
      hint: 'Achte nur auf die Form, nicht auf die Farbe.',
      tip: 'Die Form hat ${s.de == 'Kreis' ? 'keine Ecken' : 'die gleiche Gestalt'}.',
      explain: 'Beide Formen sind gleich: ${s.de}.',
    ));
  }
  // Form und Farbe kombiniert.
  for (var si = 0; si < shapes.length; si++) {
    for (var ci = 0; ci < colors.length; ci++) {
      final s = shapes[si];
      final col = colors[ci];
      final right = ShapeVisual(s.kind, col.argb);
      final pool = <Visual>[
        ShapeVisual(s.kind, colors[(ci + 1) % colors.length].argb),
        ShapeVisual(shapes[(si + 1) % shapes.length].kind, col.argb),
        ShapeVisual(shapes[(si + 3) % shapes.length].kind,
            colors[(ci + 2) % colors.length].argb),
      ];
      final at = (si + ci) % 4;
      final opts = [...pool]..insert(at, right);
      out.add(_task(
        world: 'formen', type: 'form_farbe', skill: 'form_und_farbe',
        difficulty: 3 + (si + ci) % 3, key: '${s.de}-${col.de}',
        intro: [_de('Suche ${s.article} ${_adj(col.de, s.article)} ${s.de}.')],
        options: opts, correct: at,
        hint: 'Die Form und die Farbe müssen beide stimmen.',
        tip: 'Suche erst die Farbe ${col.de}, dann die Form ${s.de}.',
        explain: 'Das ist ${s.article == 'einen' ? 'ein' : s.article} ${_adj(col.de, s.article == 'einen' ? 'ein' : s.article)} ${s.de}.',
      ));
    }
  }
  return out;
}

/// Farbadjektiv passend zum Artikel (einen/ein/eine).
String _adj(String color, String article) {
  if (const {'rosa', 'lila'}.contains(color)) return color;
  final stem = color == 'orange' ? 'orang' : color;
  return switch (article) {
    'einen' => '${stem}en',
    'ein' => '${stem}es',
    _ => '${stem}e',
  };
}

String _colorThing(int i) => const [
      'ein Apfel', 'der Himmel', 'eine Banane', 'das Gras', 'eine Orange',
      'eine Pflaume', 'ein Schweinchen', 'ein Baumstamm'
    ][i];

const _catNo = {
  'Tiere': 'kein Tier',
  'Früchte': 'keine Frucht',
  'Fahrzeuge': 'kein Fahrzeug',
  'Kleidung': 'kein Kleidungsstück',
};
const _catOne = {
  'Tiere': 'ein Tier',
  'Früchte': 'eine Frucht',
  'Fahrzeuge': 'ein Fahrzeug',
  'Kleidung': 'ein Kleidungsstück',
};
const _catMany = {
  'Tiere': 'Tiere',
  'Früchte': 'Früchte',
  'Fahrzeuge': 'Fahrzeuge',
  'Kleidung': 'Kleidungsstücke',
};

List<ChoiceTask> denkenTasks() {
  final out = <ChoiceTask>[];
  const objs = ['🍎', '🍌', '⭐', '🌸', '🐟', '❤️', '⚽', '🚗'];
  // Muster fortsetzen: AB, AAB, ABC.
  for (var a = 0; a < objs.length; a++) {
    for (var b = 0; b < objs.length; b++) {
      if (a == b) continue;
      final type = (a + b) % 2;
      // Muster ABAB oder AABAAB: gezeigt wird, gesucht das nächste Element.
      final seq = type == 0 ? [a, b, a, b, a] : [a, a, b, a, a];
      final next = type == 0 ? b : b;
      final (opts, c) = _options(EmojiVisual(objs[next]),
          [for (final o in objs) EmojiVisual(o)], 3 + (a + b) % 2, a * 8 + b);
      out.add(_task(
        world: 'denken', type: 'muster', skill: 'muster',
        difficulty: type == 0 ? 1 + (a + b) % 2 : 3 + (a + b) % 2,
        key: '$a-$b-$type',
        intro: [_de('Was kommt als Nächstes? Tippe auf das richtige Bild.')],
        stimulus: SequenceVisual([for (final s in seq) objs[s]]), options: opts, correct: c,
        hint: 'Schau, wie sich die Bilder abwechseln.',
        tip: 'Das Muster fängt immer wieder von vorne an.',
        explain: 'Das Muster geht so weiter: Als Nächstes kommt ${objs[next]}.',
      ));
    }
  }
  // Was passt nicht?
  final catNames = categories.keys.toList();
  for (var ci = 0; ci < catNames.length; ci++) {
    final own = categories[catNames[ci]]!;
    final other = categories[catNames[(ci + 1) % catNames.length]]!;
    for (var k = 0; k < own.length; k++) {
      final odd = other[k];
      final three = [own[k], own[(k + 1) % own.length], own[(k + 2) % own.length]];
      final at = (k + ci) % 4;
      final opts = <Visual>[for (final e in three) EmojiVisual(e)]
        ..insert(at, EmojiVisual(odd));
      out.add(_task(
        world: 'denken', type: 'aussortieren', skill: 'zusammenhaenge',
        difficulty: 2 + k % 3, key: '${catNames[ci]}-$k',
        intro: [_de('Welches Bild passt nicht dazu? Tippe darauf.')],
        options: opts, correct: at,
        hint: 'Drei Bilder gehören zusammen. Eines nicht.',
        tip: 'Überlege, was die drei gemeinsam haben.',
        explain: 'Das passt nicht dazu, weil es ${_catNo[catNames[ci]]} ist. '
            'Es ist ${_catOne[catNames[(ci + 1) % catNames.length]]}. '
            'Die anderen drei sind ${_catMany[catNames[ci]]}.',
      ));
    }
  }
  // Was gehört zusammen?
  for (var i = 0; i < pairs.length; i++) {
    final p = pairs[i];
    final (opts, c) = _options(EmojiVisual(p.$2),
        [for (final x in pairs) EmojiVisual(x.$2)], 3, i);
    out.add(_task(
      world: 'denken', type: 'paare', skill: 'zusammenhaenge',
      difficulty: 2 + i % 3, key: '$i',
      intro: [_de('Was gehört zusammen? Tippe auf das passende Bild.')],
      stimulus: EmojiVisual(p.$1), options: opts, correct: c,
      hint: 'Überlege, was zusammen benutzt wird.',
      tip: 'Schau dir jedes Bild an und denke nach.',
      explain: p.$3,
    ));
  }
  return out;
}

List<ChoiceTask> gedaechtnisTasks() {
  final out = <ChoiceTask>[];
  const items = ['🐶', '🐱', '🐮', '🐷', '🦁', '🍎', '🍌', '🍓', '🚗', '🚌', '⚽', '🌸'];
  // Ein Bild merken.
  for (var i = 0; i < items.length; i++) {
    final (opts, c) = _options(EmojiVisual(items[i]),
        [for (final e in items) EmojiVisual(e)], 3, i);
    out.add(_task(
      world: 'gedaechtnis', type: 'merken1', skill: 'merken_eins',
      difficulty: 1 + i % 2, key: '$i',
      intro: [_de('Schau dir das Bild gut an. Gleich ist es weg. Dann tippst du auf das Bild, das du gesehen hast.')],
      memorize: [EmojiVisual(items[i])], options: opts, correct: c,
      hint: 'Denk an das Bild, das du gesehen hast.',
      tip: 'Es war ein Bild aus der gleichen Gruppe.',
      explain: 'Das war das Bild, das du gesehen hast.',
    ));
  }
  // Zwei Bilder merken, das erste wiederfinden.
  for (var i = 0; i < items.length; i++) {
    final j = (i + 5) % items.length;
    final (opts, c) = _options(EmojiVisual(items[i]),
        [for (final e in items) EmojiVisual(e)], 4, i + j);
    out.add(_task(
      world: 'gedaechtnis', type: 'merken2', skill: 'merken_zwei',
      difficulty: 2 + i % 2, key: '$i-$j',
      intro: [_de('Schau dir beide Bilder gut an. Danach suchst du das erste Bild.')],
      memorize: [EmojiVisual(items[i]), EmojiVisual(items[j])],
      options: opts, correct: c,
      hint: 'Welches Bild war zuerst dran?',
      tip: 'Es war das Bild links.',
      explain: 'Das erste Bild war dieses hier.',
    ));
  }
  // Drei Bilder merken: Was fehlt?
  for (var i = 0; i < items.length; i++) {
    for (var k = 0; k < 3; k++) {
      final a = items[i];
      final b = items[(i + 3) % items.length];
      final c3 = items[(i + 7) % items.length];
      final all = [a, b, c3];
      final missing = all[k];
      final shown = [for (final e in all) if (e != missing) e];
      final (opts, c) = _options(EmojiVisual(missing),
          [for (final e in items) EmojiVisual(e)], 4, i + k);
      out.add(_task(
        world: 'gedaechtnis', type: 'was_fehlt', skill: 'merken_drei',
        difficulty: 3 + k % 3, key: '$i-$k',
        intro: [_de('Merke dir die drei Bilder. Danach fehlt eins. Welches fehlt?')],
        stimulus: SequenceVisual(shown),
        memorize: [for (final e in all) EmojiVisual(e)],
        options: opts, correct: c,
        hint: 'Zähle in Gedanken die drei Bilder durch.',
        tip: 'Zwei Bilder sind noch da, eines fehlt.',
        explain: 'Dieses Bild hat gefehlt.',
      ));
    }
  }
  return out;
}

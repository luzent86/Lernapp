import 'dart:math';

import '../domain/task_meta.dart';

/// Etwas, das Saurio sagt. [lang] ist 'de' oder 'en'.
class SpeechLine {
  const SpeechLine(this.text, {this.lang = 'de'});
  final String text;
  final String lang;
}

/// Bildhafte Darstellung ohne Text, damit Aufgaben ohne Lesen lösbar sind.
sealed class Visual {
  const Visual();
  String get key;
}

class EmojiVisual extends Visual {
  const EmojiVisual(this.emoji);
  final String emoji;
  @override
  String get key => 'emoji:$emoji';
}

/// [count] gleiche Symbole, zum Zählen und Vergleichen.
class GroupVisual extends Visual {
  const GroupVisual(this.emoji, this.count);
  final String emoji;
  final int count;
  @override
  String get key => 'group:$emoji:$count';
}

class ColorVisual extends Visual {
  const ColorVisual(this.argb);
  final int argb;
  @override
  String get key => 'color:$argb';
}

enum ShapeKind { kreis, quadrat, dreieck, rechteck, stern, herz, oval, raute }

class ShapeVisual extends Visual {
  const ShapeVisual(this.shape, this.argb);
  final ShapeKind shape;
  final int argb;
  @override
  String get key => 'shape:${shape.name}:$argb';
}

class NumberVisual extends Visual {
  const NumberVisual(this.number);
  final int number;
  @override
  String get key => 'number:$number';
}

class LetterVisual extends Visual {
  const LetterVisual(this.letter);
  final String letter;
  @override
  String get key => 'letter:$letter';
}

/// Mehrere Symbole in einer Reihe (für Muster und Gedächtnis).
class SequenceVisual extends Visual {
  const SequenceVisual(this.emojis);
  final List<String> emojis;
  @override
  String get key => 'seq:${emojis.join()}';
}

/// Eine Aufgabe, bei der das Kind genau eine von mehreren Antworten antippt.
class ChoiceTask {
  const ChoiceTask({
    required this.meta,
    required this.intro,
    required this.options,
    required this.correct,
    required this.hint,
    required this.tip,
    required this.explanation,
    this.stimulus,
    this.memorize,
  });

  final TaskMeta meta;

  /// Aufgabenstellung, von Saurio gesprochen.
  final List<SpeechLine> intro;

  /// Bild oberhalb der Antworten (z. B. das Wort, das gesucht wird).
  final Visual? stimulus;

  /// Bei Gedächtnisaufgaben: wird zuerst gezeigt, dann ausgeblendet.
  final List<Visual>? memorize;

  final List<Visual> options;
  final int correct;
  final List<SpeechLine> hint;
  final List<SpeechLine> tip;
  final List<SpeechLine> explanation;

  String get id => meta.taskId;

  /// Alle gesprochenen Zeilen, z. B. um Audiodateien zu erzeugen.
  Iterable<SpeechLine> get allSpeech =>
      [...intro, ...hint, ...tip, ...explanation];

  /// Kopie mit gemischter Antwortreihenfolge.
  ChoiceTask shuffled(Random rng) {
    final order = List<int>.generate(options.length, (i) => i)..shuffle(rng);
    return ChoiceTask(
      meta: meta,
      intro: intro,
      options: [for (final i in order) options[i]],
      correct: order.indexOf(correct),
      hint: hint,
      tip: tip,
      explanation: explanation,
      stimulus: stimulus,
      memorize: memorize,
    );
  }
}

import 'task.dart';

class Item {
  const Item(this.de, this.emoji, {this.en = '', this.letter = ''});
  final String de;
  final String emoji;
  final String en;
  final String letter;
}

/// Wörter mit Anfangsbuchstabe, für die Sprachwelt.
const wordItems = <Item>[
  Item('Apfel', '🍎', letter: 'A'),
  Item('Auto', '🚗', letter: 'A'),
  Item('Ball', '⚽', letter: 'B'),
  Item('Baum', '🌳', letter: 'B'),
  Item('Blume', '🌸', letter: 'B'),
  Item('Dino', '🦕', letter: 'D'),
  Item('Elefant', '🐘', letter: 'E'),
  Item('Ente', '🦆', letter: 'E'),
  Item('Eis', '🍦', letter: 'E'),
  Item('Fisch', '🐟', letter: 'F'),
  Item('Fuchs', '🦊', letter: 'F'),
  Item('Giraffe', '🦒', letter: 'G'),
  Item('Hund', '🐶', letter: 'H'),
  Item('Haus', '🏠', letter: 'H'),
  Item('Igel', '🦔', letter: 'I'),
  Item('Katze', '🐱', letter: 'K'),
  Item('Kuh', '🐮', letter: 'K'),
  Item('Löwe', '🦁', letter: 'L'),
  Item('Maus', '🐭', letter: 'M'),
  Item('Mond', '🌙', letter: 'M'),
  Item('Nase', '👃', letter: 'N'),
  Item('Orange', '🍊', letter: 'O'),
  Item('Pinguin', '🐧', letter: 'P'),
  Item('Rakete', '🚀', letter: 'R'),
  Item('Sonne', '☀️', letter: 'S'),
  Item('Stern', '⭐', letter: 'S'),
  Item('Tiger', '🐯', letter: 'T'),
  Item('Vogel', '🐦', letter: 'V'),
];

/// Englische Vokabeln.
const englishItems = <Item>[
  Item('Katze', '🐱', en: 'cat'),
  Item('Hund', '🐶', en: 'dog'),
  Item('Vogel', '🐦', en: 'bird'),
  Item('Fisch', '🐟', en: 'fish'),
  Item('Kuh', '🐮', en: 'cow'),
  Item('Schwein', '🐷', en: 'pig'),
  Item('Pferd', '🐴', en: 'horse'),
  Item('Ente', '🦆', en: 'duck'),
  Item('Frosch', '🐸', en: 'frog'),
  Item('Löwe', '🦁', en: 'lion'),
  Item('Apfel', '🍎', en: 'apple'),
  Item('Banane', '🍌', en: 'banana'),
  Item('Orange', '🍊', en: 'orange'),
  Item('Erdbeere', '🍓', en: 'strawberry'),
  Item('Trauben', '🍇', en: 'grapes'),
  Item('Kirsche', '🍒', en: 'cherry'),
  Item('Brot', '🍞', en: 'bread'),
  Item('Milch', '🥛', en: 'milk'),
  Item('Ei', '🥚', en: 'egg'),
  Item('Käse', '🧀', en: 'cheese'),
  Item('Ball', '⚽', en: 'ball'),
  Item('Auto', '🚗', en: 'car'),
  Item('Bus', '🚌', en: 'bus'),
  Item('Zug', '🚂', en: 'train'),
  Item('Boot', '⛵', en: 'boat'),
  Item('Flugzeug', '✈️', en: 'plane'),
  Item('Haus', '🏠', en: 'house'),
  Item('Baum', '🌳', en: 'tree'),
  Item('Blume', '🌸', en: 'flower'),
  Item('Sonne', '☀️', en: 'sun'),
  Item('Mond', '🌙', en: 'moon'),
  Item('Stern', '⭐', en: 'star'),
  Item('Buch', '📖', en: 'book'),
  Item('Hut', '🎩', en: 'hat'),
  Item('Schuh', '👟', en: 'shoe'),
  Item('Herz', '❤️', en: 'heart'),
];

class NamedColor {
  const NamedColor(this.de, this.en, this.argb);
  final String de;
  final String en;
  final int argb;
}

const colors = <NamedColor>[
  NamedColor('rot', 'red', 0xFFE53935),
  NamedColor('blau', 'blue', 0xFF1E88E5),
  NamedColor('gelb', 'yellow', 0xFFFDD835),
  NamedColor('grün', 'green', 0xFF43A047),
  NamedColor('orange', 'orange', 0xFFFB8C00),
  NamedColor('lila', 'purple', 0xFF8E24AA),
  NamedColor('rosa', 'pink', 0xFFF48FB1),
  NamedColor('braun', 'brown', 0xFF6D4C41),
];

class NamedShape {
  const NamedShape(this.kind, this.de, this.article);
  final ShapeKind kind;
  final String de;

  /// "ein" oder "eine" für Sätze wie "Suche einen Kreis".
  final String article;
}

const shapes = <NamedShape>[
  NamedShape(ShapeKind.kreis, 'Kreis', 'einen'),
  NamedShape(ShapeKind.quadrat, 'Quadrat', 'ein'),
  NamedShape(ShapeKind.dreieck, 'Dreieck', 'ein'),
  NamedShape(ShapeKind.rechteck, 'Rechteck', 'ein'),
  NamedShape(ShapeKind.stern, 'Stern', 'einen'),
  NamedShape(ShapeKind.herz, 'Herz', 'ein'),
  NamedShape(ShapeKind.oval, 'Oval', 'ein'),
  NamedShape(ShapeKind.raute, 'Raute', 'eine'),
];

/// Dinge zum Zählen.
const countables = <Item>[
  Item('Äpfel', '🍎'),
  Item('Bälle', '⚽'),
  Item('Sterne', '⭐'),
  Item('Blumen', '🌸'),
  Item('Fische', '🐟'),
  Item('Herzen', '❤️'),
];

const englishNumbers = [
  'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'
];

/// Kategorien für "Was passt nicht?".
const categories = <String, List<String>>{
  'Tiere': ['🐶', '🐱', '🐮', '🐷', '🐴', '🦁'],
  'Früchte': ['🍎', '🍌', '🍊', '🍓', '🍇', '🍒'],
  'Fahrzeuge': ['🚗', '🚌', '🚂', '⛵', '✈️', '🚲'],
  'Kleidung': ['👟', '🎩', '👕', '🧦', '🧤', '👖'],
};

/// Was zusammengehört: (links, rechts, Erklärung).
const pairs = <(String, String, String)>[
  ('👟', '🧦', 'Zum Schuh gehört die Socke.'),
  ('🐶', '🦴', 'Der Hund mag einen Knochen.'),
  ('🐱', '🥛', 'Die Katze trinkt Milch.'),
  ('🐝', '🍯', 'Die Biene macht Honig.'),
  ('🌧️', '☂️', 'Bei Regen brauchst du einen Schirm.'),
  ('🪥', '🦷', 'Mit der Zahnbürste putzt man die Zähne.'),
  ('🔑', '🚪', 'Mit dem Schlüssel öffnet man die Tür.'),
  ('🐦', '🪺', 'Der Vogel wohnt im Nest.'),
  ('🐟', '🌊', 'Der Fisch lebt im Wasser.'),
  ('🌙', '⭐', 'Nachts sieht man Mond und Sterne.'),
  ('🧢', '🧑', 'Die Mütze trägt man auf dem Kopf.'),
  ('🍞', '🧈', 'Aufs Brot kommt Butter.'),
];

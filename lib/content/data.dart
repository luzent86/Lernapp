import 'task.dart';

class Item {
  const Item(this.de, this.emoji, {this.en = '', this.letter = '', this.art = ''});
  final String de;
  final String emoji;
  final String en;
  final String letter;

  /// Bestimmter Artikel (der, die, das); leer bei Mehrzahl-Gruppen.
  final String art;

  /// z. B. „die Katze“.
  String get withArt => art.isEmpty ? de : '$art $de';
}

/// Wörter mit Anfangsbuchstabe, für die Sprachwelt.
const wordItems = <Item>[
  Item('Apfel', '🍎', letter: 'A', art: 'der'),
  Item('Auto', '🚗', letter: 'A', art: 'das'),
  Item('Ball', '⚽', letter: 'B', art: 'der'),
  Item('Baum', '🌳', letter: 'B', art: 'der'),
  Item('Blume', '🌸', letter: 'B', art: 'die'),
  Item('Dino', '🦕', letter: 'D', art: 'der'),
  Item('Elefant', '🐘', letter: 'E', art: 'der'),
  Item('Ente', '🦆', letter: 'E', art: 'die'),
  Item('Eis', '🍦', letter: 'E', art: 'das'),
  Item('Fisch', '🐟', letter: 'F', art: 'der'),
  Item('Fuchs', '🦊', letter: 'F', art: 'der'),
  Item('Giraffe', '🦒', letter: 'G', art: 'die'),
  Item('Hund', '🐶', letter: 'H', art: 'der'),
  Item('Haus', '🏠', letter: 'H', art: 'das'),
  Item('Igel', '🦔', letter: 'I', art: 'der'),
  Item('Katze', '🐱', letter: 'K', art: 'die'),
  Item('Kuh', '🐮', letter: 'K', art: 'die'),
  Item('Löwe', '🦁', letter: 'L', art: 'der'),
  Item('Maus', '🐭', letter: 'M', art: 'die'),
  Item('Mond', '🌙', letter: 'M', art: 'der'),
  Item('Nase', '👃', letter: 'N', art: 'die'),
  Item('Orange', '🍊', letter: 'O', art: 'die'),
  Item('Pinguin', '🐧', letter: 'P', art: 'der'),
  Item('Rakete', '🚀', letter: 'R', art: 'die'),
  Item('Sonne', '☀️', letter: 'S', art: 'die'),
  Item('Stern', '⭐', letter: 'S', art: 'der'),
  Item('Tiger', '🐯', letter: 'T', art: 'der'),
  Item('Vogel', '🐦', letter: 'V', art: 'der'),
];

/// Englische Vokabeln.
const englishItems = <Item>[
  Item('Katze', '🐱', en: 'cat', art: 'die'),
  Item('Hund', '🐶', en: 'dog', art: 'der'),
  Item('Vogel', '🐦', en: 'bird', art: 'der'),
  Item('Fisch', '🐟', en: 'fish', art: 'der'),
  Item('Kuh', '🐮', en: 'cow', art: 'die'),
  Item('Schwein', '🐷', en: 'pig', art: 'das'),
  Item('Pferd', '🐴', en: 'horse', art: 'das'),
  Item('Ente', '🦆', en: 'duck', art: 'die'),
  Item('Frosch', '🐸', en: 'frog', art: 'der'),
  Item('Löwe', '🦁', en: 'lion', art: 'der'),
  Item('Apfel', '🍎', en: 'apple', art: 'der'),
  Item('Banane', '🍌', en: 'banana', art: 'die'),
  Item('Orange', '🍊', en: 'orange', art: 'die'),
  Item('Erdbeere', '🍓', en: 'strawberry', art: 'die'),
  Item('Trauben', '🍇', en: 'grapes', art: 'die'),
  Item('Kirsche', '🍒', en: 'cherry', art: 'die'),
  Item('Brot', '🍞', en: 'bread', art: 'das'),
  Item('Milch', '🥛', en: 'milk', art: 'die'),
  Item('Ei', '🥚', en: 'egg', art: 'das'),
  Item('Käse', '🧀', en: 'cheese', art: 'der'),
  Item('Ball', '⚽', en: 'ball', art: 'der'),
  Item('Auto', '🚗', en: 'car', art: 'das'),
  Item('Bus', '🚌', en: 'bus', art: 'der'),
  Item('Zug', '🚂', en: 'train', art: 'der'),
  Item('Boot', '⛵', en: 'boat', art: 'das'),
  Item('Flugzeug', '✈️', en: 'plane', art: 'das'),
  Item('Haus', '🏠', en: 'house', art: 'das'),
  Item('Baum', '🌳', en: 'tree', art: 'der'),
  Item('Blume', '🌸', en: 'flower', art: 'die'),
  Item('Sonne', '☀️', en: 'sun', art: 'die'),
  Item('Mond', '🌙', en: 'moon', art: 'der'),
  Item('Stern', '⭐', en: 'star', art: 'der'),
  Item('Buch', '📖', en: 'book', art: 'das'),
  Item('Hut', '🎩', en: 'hat', art: 'der'),
  Item('Schuh', '👟', en: 'shoe', art: 'der'),
  Item('Herz', '❤️', en: 'heart', art: 'das'),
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

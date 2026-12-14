/// Feste Sätze außerhalb der Aufgaben. Stehen hier, damit für jeden Satz
/// eine Audiodatei erzeugt werden kann (siehe tool/generate_audio.py).
const praiseLines = [
  'Super gemacht!',
  'Toll! Das ist richtig!',
  'Prima, weiter so!',
  'Ja, genau!',
  'Das hast du klasse gelöst!',
];

const welcomeLine = 'Hallo! Ich bin Saurio. Was möchtest du heute lernen?';
const retryLine = 'Probieren wir noch eine ähnliche Aufgabe.';
const settingsTestLine = 'Hallo, ich bin Saurio!';

const roundEndLines = [
  'Geschafft! Du hast ein Video freigeschaltet!',
  'Geschafft! Die Runde ist fertig!',
  'Gut durchgehalten! Beim nächsten Mal klappt es noch besser.',
  'Das war heute ganz schön knifflig. Macht nichts! Wir suchen uns etwas Neues aus.',
];

const allUiLines = [
  ...praiseLines,
  welcomeLine,
  retryLine,
  settingsTestLine,
  ...roundEndLines,
];

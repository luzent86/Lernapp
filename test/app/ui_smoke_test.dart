import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart' show FilledButton, Size, Text;
import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/app/services.dart';
import 'package:lerni/audio/speech_service.dart';
import 'package:lerni/data/database.dart';
import 'package:lerni/main.dart';
import 'package:lerni/ui/parent_entry.dart';

void main() {
  parentGateTest();
  testWidgets('Startseite zeigt sechs Lernwelten, Runde startet in beiden Ausrichtungen',
      (tester) async {
    late AppServices services;
    late AppDatabase db;
    await tester.runAsync(() async {
      db = AppDatabase(NativeDatabase.memory());
      services = await AppServices.create(db, SilentSpeech());
    });

    for (final size in const [Size(1280, 800), Size(400, 800)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      await tester.pumpWidget(LerniApp(services: services));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump(const Duration(milliseconds: 100));

      for (final name in ['Zahlenwelt', 'Sprachwelt', 'English', 'Formen und Farben', 'Denkspiele', 'Gedächtnis']) {
        expect(find.text(name), findsOneWidget, reason: '$name bei $size');
      }

      await tester.tap(find.text('Zahlenwelt'));
      await tester.pump();
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(Text), findsWidgets);
      expect(tester.takeException(), isNull);

      // Zurück zur Startseite über das Beenden-Dialog.
      await tester.tap(find.byTooltip('Beenden'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Aufhören'));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    }
    addTearDown(tester.view.reset);
    await tester.runAsync(db.close);
  });
}

/// Ziffernknopf (nicht die Anzeige der Eingabe, die denselben Text zeigen kann).
Finder _key(String d) => find
    .ancestor(of: find.text(d), matching: find.byType(FilledButton))
    .first;

void parentGateTest() {
  testWidgets('Elternzugang: lange drücken, Rechenaufgabe, PIN anlegen', (tester) async {
    late AppServices services;
    late AppDatabase db;
    await tester.runAsync(() async {
      db = AppDatabase(NativeDatabase.memory());
      services = await AppServices.create(db, SilentSpeech());
    });
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(LerniApp(services: services));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump(const Duration(milliseconds: 100));

    await tester.longPress(find.byType(ParentEntryHotspot));
    await tester.pump(const Duration(milliseconds: 500));
    final question = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data ?? '')
        .firstWhere((t) => t.contains('Wie viel ist'));
    final m = RegExp(r'(\d+) \+ (\d+)').firstMatch(question)!;
    final sum = int.parse(m.group(1)!) + int.parse(m.group(2)!);
    for (final d in sum.toString().split('')) {
      await tester.tap(_key(d));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.textContaining('PIN festlegen'), findsOneWidget);
    for (var round = 0; round < 2; round++) {
      for (final d in ['1', '2', '3', '4']) {
        await tester.tap(_key(d));
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Fortschritt'), findsOneWidget);
    expect(find.text('Videos'), findsOneWidget);
    await tester.runAsync(() async {
      expect(await services.checkPin('1234'), isTrue);
      await db.close();
    });
  });
}

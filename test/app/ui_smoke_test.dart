import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart' show Size, Text;
import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/app/services.dart';
import 'package:lerni/audio/speech_service.dart';
import 'package:lerni/data/database.dart';
import 'package:lerni/main.dart';

void main() {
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

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/app/services.dart';
import 'package:lerni/audio/speech_service.dart';
import 'package:lerni/data/database.dart';

void main() {
  late AppDatabase db;
  late AppServices s;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    s = await AppServices.create(db, SilentSpeech());
  });
  tearDown(() => db.close());

  test('PIN wird gehasht gespeichert und geprüft', () async {
    expect(await s.hasPin(), isFalse);
    await s.setPin('1234');
    expect(await s.hasPin(), isTrue);
    expect(await s.checkPin('1234'), isTrue);
    expect(await s.checkPin('4321'), isFalse);
    expect(await s.repo.setting('pin_hash'), isNot(contains('1234')));
  });

  test('Lernwelten lassen sich aktivieren und deaktivieren', () async {
    expect(await s.enabledWorlds(), hasLength(6));
    await s.setEnabledWorlds({'zahlen', 'formen'});
    expect(await s.enabledWorlds(), {'zahlen', 'formen'});
  });

  test('Audioeinstellungen bleiben erhalten', () async {
    await s.saveAudioSettings(volume: 0.4, speechOn: false);
    final speech = SilentSpeech();
    final s2 = AppServices(
        repo: s.repo, catalog: s.catalog, speech: speech, profile: s.profile);
    await s2.loadAudioSettings();
    expect(speech.volume, 0.4);
    expect(speech.enabled, isFalse);
  });

  test('Alter lässt sich ändern', () async {
    await s.setAge(5);
    expect(s.profile.ageYears, 5);
  });
}

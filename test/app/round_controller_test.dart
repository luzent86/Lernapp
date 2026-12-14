import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/app/round_controller.dart';
import 'package:lerni/content/catalog.dart';
import 'package:lerni/domain/round_session.dart';

void main() {
  final catalog = TaskCatalog.build();

  RoundController make({String world = 'zahlen', void Function(RoundSession)? done}) {
    final builder = RoundBuilder(catalog, random: Random(1));
    final tasks = builder.build(world, levelFor: (_) => 2);
    return RoundController(
      worldId: world,
      tasks: tasks,
      builder: builder,
      onFinished: (r, _) async {
        done?.call(r);
        return false;
      },
    );
  }

  int wrongIndex(RoundController c) =>
      List.generate(c.current.options.length, (i) => i)
          .firstWhere((i) => i != c.current.correct && !c.disabled.contains(i));

  Future<void> finishMemorize(RoundController c) async {
    if (c.stage == RoundStage.memorize) c.doneMemorizing();
  }

  test('sechs richtige Antworten ergeben eine erfolgreiche Runde', () async {
    RoundSession? saved;
    final c = make(done: (r) => saved = r);
    for (var i = 0; i < 6; i++) {
      await finishMemorize(c);
      c.answer(c.current.correct);
      expect(c.stage, RoundStage.celebrate);
      await c.advance();
    }
    expect(c.stage, RoundStage.finished);
    expect(saved!.status, RoundStatus.succeeded);
  });

  test('Hilfekette: Hinweis, Tipp, Erklärung, Übung', () async {
    final c = make(world: 'deutsch');
    final first = c.current.id;
    await finishMemorize(c);
    c.answer(wrongIndex(c)); // Hinweis
    expect(c.stage, RoundStage.answering);
    expect(c.disabled, isEmpty);
    c.answer(wrongIndex(c)); // Tipp blendet eine falsche aus, eine bleibt
    expect(c.disabled.length, lessThanOrEqualTo(c.current.options.length - 2));
    c.answer(wrongIndex(c)); // Erklärung
    expect(c.stage, RoundStage.explain);
    await c.advance();
    expect(c.isPractice, isTrue);
    expect(c.current.id, isNot(first));
    expect(c.disabled, isEmpty);
    c.answer(c.current.correct);
    expect(c.stage, RoundStage.celebrate);
    await c.advance();
    expect(c.taskNumber, 2);
    expect(c.isPractice, isFalse);
  });

  test('drei nicht bewältigte Aufgaben brechen ab', () async {
    RoundSession? saved;
    final c = make(done: (r) => saved = r);
    for (var i = 0; i < 3; i++) {
      await finishMemorize(c);
      c.skip();
      expect(c.stage, RoundStage.showSolution);
      await c.advance();
    }
    expect(c.stage, RoundStage.finished);
    expect(saved!.status, RoundStatus.aborted);
  });

  test('Gedächtnisaufgaben starten mit Merkphase', () {
    final c = make(world: 'gedaechtnis');
    expect(c.stage, RoundStage.memorize);
    c.answer(0); // wird ignoriert
    expect(c.session.currentTask.attempts, isEmpty);
    c.doneMemorizing();
    expect(c.stage, RoundStage.answering);
  });
}

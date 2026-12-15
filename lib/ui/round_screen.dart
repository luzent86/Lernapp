import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../audio/speech_service.dart' show successJingleAsset;
import '../audio/ui_lines.dart';
import '../app/round_controller.dart';
import '../app/services.dart';
import '../content/catalog.dart';
import '../content/task.dart';
import '../content/worlds.dart';
import '../domain/round_session.dart';
import '../domain/task_session.dart';
import 'home_screen.dart' show worldColors;
import 'saurio.dart';
import 'visual_widgets.dart';

const _praise = praiseLines;

class RoundScreen extends StatefulWidget {
  const RoundScreen({super.key, required this.services, required this.worldId});

  final AppServices services;
  final String worldId;

  @override
  State<RoundScreen> createState() => _RoundScreenState();
}

class _RoundScreenState extends State<RoundScreen> {
  RoundController? _c;
  Map<String, int> _levels = {};
  int _praiseIndex = 0;
  List<SpeechLine> _lastLines = const [];
  SaurioMood _mood = SaurioMood.idle;
  String _bubble = '';
  Timer? _timer;
  RoundStage? _lastStage;
  String? _lastTaskId;
  TaskFeedback? _lastFeedback;

  AppServices get s => widget.services;
  World get world => worlds.firstWhere((w) => w.id == widget.worldId);

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    final profile = s.profile;
    final levels = <String, int>{};
    for (final t in s.catalog.tasksFor(widget.worldId)) {
      levels[t.meta.skillId] ??= await s.repo.levelFor(profile, t.meta.skillId);
    }
    _levels = levels;
    final builder = RoundBuilder(s.catalog, random: Random());
    final tasks = builder.build(
      widget.worldId,
      levelFor: (skill) => _levels[skill] ?? 1,
    );
    final c = RoundController(
      worldId: widget.worldId,
      tasks: tasks,
      builder: builder,
      onFinished: (round, startedAt) => s.repo.saveFinishedRound(
        profile: profile,
        worldId: widget.worldId,
        round: round,
        metas: {for (final t in tasks) t.id: t.meta},
        startedAt: startedAt,
      ),
    );
    c.addListener(_onChange);
    if (!mounted) return;
    setState(() => _c = c);
    _onChange();
  }

  void _say(String text, List<SpeechLine> lines, SaurioMood mood) {
    setState(() {
      _bubble = text;
      _mood = mood;
    });
    _lastLines = lines;
    unawaited(s.speech.speak(lines));
  }

  /// Sagt den letzten Satz noch einmal (Wiederholknopf, Tipp auf Saurio).
  void _repeat() {
    if (_lastLines.isEmpty) return;
    setState(() => _mood = SaurioMood.wave);
    unawaited(s.speech.speak(_lastLines));
  }

  /// Englische Wörter der Aufgabe, damit sie bei Hilfen erneut zu hören sind.
  List<SpeechLine> _englishOf(ChoiceTask t) =>
      t.intro.where((l) => l.lang == 'en').toList();

  /// Reagiert auf Zustandsänderungen des Controllers mit Sprache und Animation.
  void _onChange() {
    final c = _c;
    if (c == null || !mounted) return;
    final stageChanged = c.stage != _lastStage || c.current.id != _lastTaskId;
    final feedbackChanged = c.lastFeedback != _lastFeedback;
    _lastStage = c.stage;
    _lastTaskId = c.current.id;
    _lastFeedback = c.lastFeedback;
    _timer?.cancel();

    if (feedbackChanged && c.lastFeedback != null) {
      switch (c.lastFeedback!) {
        case TaskFeedback.correct:
        case TaskFeedback.practiceCorrect:
          final line = _praise[_praiseIndex++ % _praise.length];
          // In der Denk-Welt erklärt Saurio auch nach richtigen Antworten, warum.
          final why = c.current.meta.worldId == 'denken' &&
              c.current.meta.taskType != 'muster';
          if (why) {
            final ex = c.current.explanation;
            _say('$line ${ex.first.text}', [SpeechLine(line), ...ex], SaurioMood.cheer);
          } else {
            _say(line, [SpeechLine(line)], SaurioMood.cheer);
          }
          _timer = Timer(Duration(milliseconds: why ? 7000 : 2200), c.advance);
        case TaskFeedback.hint:
        case TaskFeedback.practiceHint:
          _say(c.current.hint.first.text,
              [...c.current.hint, ..._englishOf(c.current)], SaurioMood.nod);
        case TaskFeedback.tip:
          _say(c.current.tip.first.text,
              [...c.current.tip, ..._englishOf(c.current)], SaurioMood.nod);
        case TaskFeedback.explainAndPractice:
        case TaskFeedback.failed:
          _say(c.current.explanation.first.text, c.current.explanation, SaurioMood.nod);
      }
      return;
    }
    if (stageChanged && (c.stage == RoundStage.answering || c.stage == RoundStage.memorize)) {
      final t = c.current;
      final intro = c.isPractice
          ? [const SpeechLine(retryLine), ...t.intro]
          : t.intro;
      _say(t.intro.first.text, intro, SaurioMood.wave);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    s.speech.stop();
    _c?.removeListener(_onChange);
    _c?.dispose();
    super.dispose();
  }

  Future<void> _confirmExit() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Aufhören?', style: TextStyle(fontSize: 28)),
        content: const Text('Die Runde ist dann nicht geschafft.', style: TextStyle(fontSize: 20)),
        actions: [
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(140, 56)),
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Weiterspielen', style: TextStyle(fontSize: 20)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Aufhören', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
    if (leave == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    final color = worldColors[widget.worldId] ?? Colors.blue;
    if (c == null) {
      return Scaffold(
        backgroundColor: color.withValues(alpha: 0.15),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return PopScope(
      canPop: c.stage == RoundStage.finished,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmExit();
      },
      child: Scaffold(
        backgroundColor: color.withValues(alpha: 0.15),
        body: SafeArea(
          child: ListenableBuilder(
            listenable: c,
            builder: (context, _) => c.stage == RoundStage.finished
                ? _ResultView(
                    controller: c,
                    services: s,
                    worldId: widget.worldId,
                    onExit: () => Navigator.of(context).pop(),
                    onRetry: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            RoundScreen(services: s, worldId: widget.worldId),
                      ),
                    ),
                  )
                : _TaskView(
                    controller: c,
                    color: color,
                    mood: _mood,
                    bubble: _bubble,
                    onExit: _confirmExit,
                    onRepeat: _repeat,
                  ),
          ),
        ),
      ),
    );
  }
}

class _TaskView extends StatelessWidget {
  const _TaskView({
    required this.controller,
    required this.color,
    required this.mood,
    required this.bubble,
    required this.onExit,
    required this.onRepeat,
  });

  final VoidCallback onRepeat;
  final RoundController controller;
  final Color color;
  final SaurioMood mood;
  final String bubble;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final task = c.current;
    final showingSolution = c.stage == RoundStage.explain || c.stage == RoundStage.showSolution;
    final memorizing = c.stage == RoundStage.memorize;

    final header = Row(
      children: [
        IconButton(
          iconSize: 40,
          onPressed: onExit,
          icon: const Icon(Icons.close_rounded),
          tooltip: 'Beenden',
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < c.taskCount; i++)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < c.session.finishedTasks.length
                        ? (c.session.finishedTasks[i].session.outcome == TaskOutcome.failed
                            ? Colors.orange
                            : Colors.green)
                        : (i == c.session.index ? color : Colors.white),
                    border: Border.all(color: color, width: 3),
                  ),
                ),
            ],
          ),
        ),
        IconButton(
          iconSize: 40,
          onPressed: c.stage == RoundStage.answering || memorizing ? c.skip : null,
          icon: const Icon(Icons.skip_next_rounded),
          tooltip: 'Überspringen',
        ),
      ],
    );

    Widget bubbleBox() => Container(
          padding: const EdgeInsets.all(12),
          constraints: const BoxConstraints(maxWidth: 260),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(bubble,
              style: const TextStyle(fontSize: 18), textAlign: TextAlign.center),
        );
    Widget repeatButton() => Padding(
          padding: const EdgeInsets.only(top: 8),
          child: FilledButton.tonalIcon(
            style: FilledButton.styleFrom(minimumSize: const Size(64, 56)),
            onPressed: onRepeat,
            icon: const Icon(Icons.volume_up_rounded, size: 32),
            label: const Text('Nochmal hören', style: TextStyle(fontSize: 18)),
          ),
        );
    Widget saurioPanel(bool wide) => wide
        ? SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(onTap: onRepeat, child: Saurio(mood: mood, size: 150)),
                if (bubble.isNotEmpty)
                  Padding(padding: const EdgeInsets.only(top: 8), child: bubbleBox()),
                repeatButton(),
              ],
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(onTap: onRepeat, child: Saurio(mood: mood, size: 100)),
              const SizedBox(width: 8),
              if (bubble.isNotEmpty) Flexible(child: bubbleBox()),
              IconButton.filledTonal(
                iconSize: 36,
                onPressed: onRepeat,
                icon: const Icon(Icons.volume_up_rounded),
                tooltip: 'Nochmal hören',
              ),
            ],
          );

    final Widget play;
    if (memorizing) {
      play = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [for (final v in task.memorize!) VisualView(v, size: 150)],
          ),
          const SizedBox(height: 32),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(220, 72)),
            onPressed: c.doneMemorizing,
            child: const Text('Weiter', style: TextStyle(fontSize: 28)),
          ),
        ],
      );
    } else {
      play = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (task.stimulus != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: VisualView(task.stimulus!, size: 120),
              ),
            ),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              for (var i = 0; i < task.options.length; i++)
                _OptionTile(
                  visual: task.options[i],
                  hidden: c.disabled.contains(i),
                  highlight: showingSolution && i == task.correct,
                  dimmed: showingSolution && i != task.correct,
                  onTap: () => c.answer(i),
                ),
            ],
          ),
          if (showingSolution)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(220, 72)),
                onPressed: c.advance,
                child: const Text('Weiter', style: TextStyle(fontSize: 28)),
              ),
            ),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          header,
          Expanded(
            child: LayoutBuilder(builder: (context, box) {
              final wide = box.maxWidth > box.maxHeight;
              return wide
                  ? Row(children: [
                      SizedBox(width: 280, child: saurioPanel(true)),
                      Expanded(child: Center(child: SingleChildScrollView(child: play))),
                    ])
                  : Column(children: [
                      SizedBox(height: 110, child: saurioPanel(false)),
                      Expanded(child: Center(child: SingleChildScrollView(child: play))),
                    ]);
            }),
          ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.visual,
    required this.hidden,
    required this.highlight,
    required this.dimmed,
    required this.onTap,
  });

  final Visual visual;
  final bool hidden;
  final bool highlight;
  final bool dimmed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: hidden ? 0 : (dimmed ? 0.35 : 1),
      child: IgnorePointer(
        ignoring: hidden,
        child: Material(
          color: Colors.white,
          elevation: highlight ? 8 : 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: BorderSide(
              color: highlight ? Colors.green : Colors.black12,
              width: highlight ? 8 : 2,
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: onTap,
            child: SizedBox(
              width: 150,
              height: 150,
              child: Center(child: FittedBox(child: Padding(
                padding: const EdgeInsets.all(10),
                child: VisualView(visual, size: 120),
              ))),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultView extends StatefulWidget {
  const _ResultView({
    required this.controller,
    required this.services,
    required this.worldId,
    required this.onExit,
    required this.onRetry,
  });

  final RoundController controller;
  final AppServices services;
  final String worldId;
  final VoidCallback onExit;
  final VoidCallback onRetry;

  @override
  State<_ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends State<_ResultView> {
  late final String _say;

  @override
  void initState() {
    super.initState();
    _say = _title();
    final speech = widget.services.speech;
    if (widget.controller.session.status == RoundStatus.succeeded) {
      unawaited(speech.playEffect(successJingleAsset).then((_) => speech.speak([SpeechLine(_say)])));
    } else {
      unawaited(speech.speak([SpeechLine(_say)]));
    }
  }

  String _title() {
    switch (widget.controller.session.status) {
      case RoundStatus.succeeded:
        return widget.controller.rewardUnlocked
            ? roundEndLines[0]
            : roundEndLines[1];
      case RoundStatus.completedWithFailures:
        return roundEndLines[2];
      case RoundStatus.aborted:
        return roundEndLines[3];
      case RoundStatus.running:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.controller.session.status;
    final title = _say;
    final onRetry = widget.onRetry;
    final onExit = widget.onExit;
    final aborted = status == RoundStatus.aborted;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Saurio(
              mood: status == RoundStatus.succeeded ? SaurioMood.cheer : SaurioMood.nod,
              size: 200,
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 24),
            if (aborted) ...[
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(280, 72)),
                onPressed: onRetry,
                icon: const Icon(Icons.replay_rounded, size: 32),
                label: const Text('Nochmal versuchen', style: TextStyle(fontSize: 24)),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(280, 72)),
                onPressed: onExit,
                icon: const Icon(Icons.apps_rounded, size: 32),
                label: const Text('Etwas Neues aussuchen', style: TextStyle(fontSize: 24)),
              ),
            ] else
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(280, 72)),
                onPressed: onExit,
                icon: const Icon(Icons.home_rounded, size: 32),
                label: const Text('Weiter', style: TextStyle(fontSize: 24)),
              ),
          ],
        ),
      ),
    );
  }
}

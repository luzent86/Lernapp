import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../audio/ui_lines.dart';
import '../app/services.dart';
import '../content/task.dart';
import '../content/worlds.dart';
import '../domain/reward_tracker.dart';
import 'parent_entry.dart';
import 'reward_flow.dart';
import 'round_screen.dart';
import 'saurio.dart';

const worldColors = <String, Color>{
  'zahlen': Color(0xFFFFB74D),
  'deutsch': Color(0xFF64B5F6),
  'englisch': Color(0xFFE57373),
  'formen': Color(0xFF81C784),
  'denken': Color(0xFFBA68C8),
  'gedaechtnis': Color(0xFF4DB6AC),
};

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.services});

  final AppServices services;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  RewardTracker? _reward;
  Set<String> _enabled = {for (final w in worlds) w.id};
  bool _greeted = false;
  SaurioMood _mood = SaurioMood.wave;

  AppServices get s => widget.services;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final reward = await s.repo.rewardTracker(s.profile.id);
    final enabled = await s.enabledWorlds();
    if (!mounted) return;
    setState(() {
      _reward = reward;
      _enabled = enabled;
    });
    if (!_greeted) {
      _greeted = true;
      unawaited(s.speech
          .speak(const [SpeechLine(welcomeLine)]));
    }
  }

  Future<void> _openWorld(World w) async {
    await s.speech.stop();
    if (!mounted) return;
    await Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => RoundScreen(services: s, worldId: w.id),
    ));
    await _refresh();
  }

  Future<void> _openRewards() async {
    await Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => RewardFlow(services: s),
    ));
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final reward = _reward;
    final visible = [for (final w in worlds) if (_enabled.contains(w.id)) w];
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      body: SafeArea(
        child: Stack(
          children: [
            LayoutBuilder(builder: (context, c) {
              final wide = c.maxWidth > c.maxHeight;
              // FittedBox: Saurio, Fortschritt und Video-Knopf schrumpfen
              // gemeinsam, damit sie nie in die Lernwelten hineinragen.
              final saurioColumn = Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _mood = SaurioMood.hop),
                    child: Saurio(
                      mood: _mood,
                      size: wide ? c.maxHeight * 0.3 : c.maxWidth * 0.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (reward != null) _RewardProgress(reward: reward, onTap: _openRewards),
                ],
              );
              final saurio = Padding(
                padding: const EdgeInsets.all(8),
                child: Center(
                  child: FittedBox(fit: BoxFit.scaleDown, child: saurioColumn),
                ),
              );
              final grid = _WorldGrid(
                worlds: visible,
                columns: wide ? 3 : 2,
                onTap: _openWorld,
              );
              return wide
                  ? Row(children: [
                      Expanded(flex: 2, child: saurio),
                      Expanded(flex: 5, child: grid),
                    ])
                  : Column(children: [
                      Expanded(flex: 3, child: saurio),
                      Expanded(flex: 6, child: grid),
                    ]);
            }),
            // Versteckter Zugang zum Elternbereich: unten rechts lange drücken.
            Positioned(
              right: 0,
              bottom: 0,
              child: ParentEntryHotspot(services: s, onReturn: _refresh),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorldGrid extends StatelessWidget {
  const _WorldGrid({required this.worlds, required this.columns, required this.onTap});

  final List<World> worlds;
  final int columns;
  final ValueChanged<World> onTap;

  @override
  Widget build(BuildContext context) {
    final rows = (worlds.length / columns).ceil().clamp(1, 6);
    return LayoutBuilder(builder: (context, c) {
      const gap = 16.0;
      final w = (c.maxWidth - gap * (columns + 1)) / columns;
      final h = (c.maxHeight - gap * (rows + 1)) / rows;
      return Padding(
        padding: const EdgeInsets.all(gap),
        child: Wrap(
          spacing: gap,
          runSpacing: gap,
          alignment: WrapAlignment.center,
          runAlignment: WrapAlignment.center,
          children: [
            for (final world in worlds)
              SizedBox(
                width: w,
                height: h,
                child: _WorldTile(world: world, onTap: () => onTap(world)),
              ),
          ],
        ),
      );
    });
  }
}

class _WorldTile extends StatelessWidget {
  const _WorldTile({required this.world, required this.onTap});

  final World world;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = worldColors[world.id] ?? Colors.blue;
    return Semantics(
      button: true,
      label: world.name,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(28),
        elevation: 4,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onTap,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(world.emoji, style: const TextStyle(fontSize: 64)),
                  Text(world.name,
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RewardProgress extends StatelessWidget {
  const _RewardProgress({required this.reward, required this.onTap});

  final RewardTracker reward;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final total = reward.config.roundsPerReward;
    final dots = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < total; i++)
          Padding(
            padding: const EdgeInsets.all(3),
            child: Icon(
              i < reward.progress ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 36,
              color: const Color(0xFFFFB300),
            ),
          ),
      ],
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        dots,
        Text('${reward.progress} von $total Runden',
            style: const TextStyle(fontSize: 16, color: Colors.black54)),
        if (reward.hasReward)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size(220, 64),
                backgroundColor: const Color(0xFFE53935),
              ),
              onPressed: onTap,
              icon: const Icon(Icons.play_circle_fill_rounded, size: 36),
              label: const Text('Video ansehen', style: TextStyle(fontSize: 22)),
            ),
          ),
      ],
    );
  }
}

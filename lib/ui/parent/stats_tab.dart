import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../content/skills.dart';
import '../../content/worlds.dart';
import '../../data/database.dart';
import '../../data/stats_repository.dart';

class _StatsData {
  _StatsData(this.today, this.week, this.series, this.worlds, this.types,
      this.skills, this.rounds, this.progress, this.rewards);
  final PeriodStats today;
  final PeriodStats week;
  final List<({DateTime day, int tasks, int solvedWithoutHelp})> series;
  final List<GroupStats> worlds;
  final List<GroupStats> types;
  final List<SkillSummary> skills;
  final List<Round> rounds;
  final int progress;
  final int rewards;
}

class StatsTab extends StatefulWidget {
  const StatsTab({super.key, required this.services});

  final AppServices services;

  @override
  State<StatsTab> createState() => _StatsTabState();
}

class _StatsTabState extends State<StatsTab> {
  late final Future<_StatsData> _data = _load();

  Future<_StatsData> _load() async {
    final s = widget.services;
    final stats = StatsRepository(s.repo.db);
    final now = DateTime.now();
    final reward = await s.repo.rewardTracker(s.profile.id);
    return _StatsData(
      await stats.day(now),
      await stats.period(
          DateTime(now.year, now.month, now.day).subtract(const Duration(days: 6)),
          now.add(const Duration(minutes: 1))),
      await stats.dailySeries(30),
      await stats.byWorld(),
      await stats.byTaskType(),
      await stats.skills(s.profile.id),
      await stats.recentRounds(),
      reward.progress,
      reward.availableRewards,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_StatsData>(
      future: _data,
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final d = snap.data!;
        if (d.series.every((e) => e.tasks == 0)) {
          return const Center(
              child: Padding(
            padding: EdgeInsets.all(24),
            child: Text('Noch keine Lernrunden. Sobald das Kind gespielt hat, erscheint hier der Fortschritt.',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
          ));
        }
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _PeriodCard(title: 'Heute', stats: d.today),
            _PeriodCard(title: 'Letzte 7 Tage', stats: d.week),
            _Card(title: 'Verlauf der letzten 30 Tage', child: _Bars(series: d.series)),
            _Card(
              title: 'Belohnung',
              child: Text('${d.progress} von 5 erfolgreichen Runden bis zum nächsten Video. '
                  '${d.rewards} Video(s) freigeschaltet und noch nicht angesehen.'),
            ),
            _SkillsCard(skills: d.skills),
            _Card(
              title: 'Nach Lernwelt',
              child: Column(children: [
                for (final g in d.worlds)
                  _RateRow(
                    label: worlds.where((w) => w.id == g.key).map((w) => w.name).firstOrNull ?? g.key,
                    group: g,
                  ),
              ]),
            ),
            _Card(
              title: 'Nach Aufgabentyp',
              child: Column(children: [
                for (final g in d.types)
                  _RateRow(label: taskTypeLabels[g.key] ?? g.key, group: g),
              ]),
            ),
            _Card(
              title: 'Letzte Runden',
              child: Column(children: [
                for (final r in d.rounds)
                  ListTile(
                    dense: true,
                    leading: Icon(
                      switch (r.status) {
                        'succeeded' => Icons.check_circle_rounded,
                        'aborted' => Icons.stop_circle_outlined,
                        _ => Icons.timelapse_rounded,
                      },
                      color: switch (r.status) {
                        'succeeded' => Colors.green,
                        'aborted' => Colors.orange,
                        _ => Colors.blueGrey,
                      },
                    ),
                    title: Text(worlds.where((w) => w.id == r.worldId).map((w) => w.name).firstOrNull ?? r.worldId),
                    subtitle: Text(_statusText(r.status)),
                    trailing: Text(_date(r.startedAt)),
                  ),
              ]),
            ),
          ],
        );
      },
    );
  }

  static String _statusText(String s) => switch (s) {
        'succeeded' => 'Geschafft, zählt für das Video',
        'aborted' => 'Abgebrochen',
        _ => 'Beendet, nicht alle Aufgaben geschafft',
      };

  static String _date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}. '
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              child,
            ],
          ),
        ),
      );
}

class _PeriodCard extends StatelessWidget {
  const _PeriodCard({required this.title, required this.stats});
  final String title;
  final PeriodStats stats;

  @override
  Widget build(BuildContext context) {
    if (stats.tasks == 0) {
      return _Card(title: title, child: const Text('Keine Aufgaben in diesem Zeitraum.'));
    }
    final pct = (stats.successRate * 100).round();
    return _Card(
      title: title,
      child: Wrap(spacing: 24, runSpacing: 8, children: [
        _Fact('${stats.tasks}', 'Aufgaben'),
        _Fact('$pct %', 'ohne Hilfe gelöst'),
        _Fact('${stats.solvedWithHelp}', 'mit Hilfe gelöst'),
        _Fact('${stats.failed}', 'nicht bewältigt'),
        _Fact('${stats.wrongAttempts}', 'Fehlversuche'),
        _Fact('${stats.hints}', 'Hinweise'),
        _Fact('${stats.roundsSucceeded}', 'Runden geschafft'),
        _Fact('${stats.roundsAborted}', 'Runden abgebrochen'),
        _Fact('${stats.learningMinutes} min', 'Lernzeit'),
      ]),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact(this.value, this.label);
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 130,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          Text(label, style: const TextStyle(color: Colors.black54)),
        ]),
      );
}

class _Bars extends StatelessWidget {
  const _Bars({required this.series});
  final List<({DateTime day, int tasks, int solvedWithoutHelp})> series;

  @override
  Widget build(BuildContext context) {
    final max = series.map((e) => e.tasks).fold(1, (a, b) => a > b ? a : b);
    return SizedBox(
      height: 110,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final e in series)
            Expanded(
              child: Tooltip(
                message: '${e.day.day}.${e.day.month}.: ${e.tasks} Aufgaben, '
                    '${e.solvedWithoutHelp} ohne Hilfe',
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  height: 4 + 100 * e.tasks / max,
                  decoration: BoxDecoration(
                    color: e.tasks == 0 ? Colors.black12 : Colors.green,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RateRow extends StatelessWidget {
  const _RateRow({required this.label, required this.group});
  final String label;
  final GroupStats group;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Expanded(flex: 3, child: Text(label)),
          Expanded(
            flex: 3,
            child: LinearProgressIndicator(
              value: group.rate,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          SizedBox(
            width: 120,
            child: Text('  ${(group.rate * 100).round()} % von ${group.tasks}',
                textAlign: TextAlign.end),
          ),
        ]),
      );
}

class _SkillsCard extends StatelessWidget {
  const _SkillsCard({required this.skills});
  final List<SkillSummary> skills;

  @override
  Widget build(BuildContext context) {
    Widget section(String title, SkillState state, IconData icon, Color color, String empty) {
      final list = skills.where((s) => s.state == state).toList();
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          ]),
          if (list.isEmpty)
            Padding(padding: const EdgeInsets.only(left: 32), child: Text(empty, style: const TextStyle(color: Colors.black45)))
          else
            Padding(
              padding: const EdgeInsets.only(left: 32, top: 4),
              child: Wrap(spacing: 8, runSpacing: 4, children: [
                for (final s in list)
                  Chip(label: Text('${skillLabels[s.skillId] ?? s.skillId} · Stufe ${s.level}')),
              ]),
            ),
        ]),
      );
    }

    return _Card(
      title: 'Fähigkeiten',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        section('Das kann das Kind sicher', SkillState.mastered, Icons.emoji_events_rounded,
            Colors.green, 'Noch nichts. Dafür braucht es ein paar Runden.'),
        section('Entwickelt sich gerade', SkillState.developing, Icons.trending_up_rounded,
            Colors.blue, 'Noch nichts.'),
        section('Braucht noch Übung', SkillState.needsPractice, Icons.fitness_center_rounded,
            Colors.orange, 'Aktuell nichts auffällig.'),
      ]),
    );
  }
}

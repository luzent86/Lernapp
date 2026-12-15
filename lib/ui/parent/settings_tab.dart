import 'package:material_ui/material_ui.dart';

import '../../audio/ui_lines.dart';
import '../../app/services.dart';
import '../../content/task.dart' show SpeechLine;
import '../../content/worlds.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key, required this.services});

  final AppServices services;

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  Set<String> _enabled = {};
  bool _loaded = false;

  AppServices get s => widget.services;

  @override
  void initState() {
    super.initState();
    s.enabledWorlds().then((v) {
      if (mounted) {
        setState(() {
          _enabled = v;
          _loaded = true;
        });
      }
    });
  }

  Future<void> _toggleWorld(String id, bool on) async {
    final next = {..._enabled};
    on ? next.add(id) : next.remove(id);
    if (next.isEmpty) return; // Mindestens eine Lernwelt bleibt aktiv.
    setState(() => _enabled = next);
    await s.setEnabledWorlds(next);
  }

  Future<void> _changePin() async {
    final old = TextEditingController();
    final next = TextEditingController();
    String? error;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('PIN ändern'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
              controller: old,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: const InputDecoration(labelText: 'Aktueller PIN'),
            ),
            TextField(
              controller: next,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: const InputDecoration(labelText: 'Neuer PIN (4 Ziffern)'),
            ),
            if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Abbrechen')),
            FilledButton(
              onPressed: () async {
                if (!RegExp(r'^\d{4}$').hasMatch(next.text)) {
                  setLocal(() => error = 'Der neue PIN braucht genau 4 Ziffern.');
                  return;
                }
                if (!await s.checkPin(old.text)) {
                  setLocal(() => error = 'Der aktuelle PIN stimmt nicht.');
                  return;
                }
                await s.setPin(next.text);
                if (ctx.mounted) Navigator.pop(ctx);
                if (mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('PIN geändert.')));
                }
              },
              child: const Text('Speichern'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const Center(child: CircularProgressIndicator());
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Alter des Kindes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 3, label: Text('3 Jahre')),
            ButtonSegment(value: 4, label: Text('4 Jahre')),
            ButtonSegment(value: 5, label: Text('5 Jahre')),
          ],
          selected: {s.profile.ageYears},
          onSelectionChanged: (v) async {
            await s.setAge(v.first);
            if (mounted) setState(() {});
          },
        ),
        const Padding(
          padding: EdgeInsets.only(top: 4),
          child: Text('Bestimmt die Startschwierigkeit. Danach passt sich Lerni an die Leistung an.',
              style: TextStyle(color: Colors.black54)),
        ),
        const Divider(height: 32),
        const Text('Lernwelten', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        for (final w in worlds)
          SwitchListTile(
            title: Text('${w.emoji}  ${w.name}'),
            value: _enabled.contains(w.id),
            onChanged: (on) => _toggleWorld(w.id, on),
          ),
        const Divider(height: 32),
        const Text('Ton', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        SwitchListTile(
          title: const Text('Sprachausgabe (Saurio spricht)'),
          value: s.speech.enabled,
          onChanged: (v) async {
            await s.saveAudioSettings(speechOn: v);
            if (mounted) setState(() {});
          },
        ),
        ListTile(
          title: const Text('Lautstärke'),
          subtitle: Slider(
            value: s.speech.volume,
            onChanged: (v) => setState(() => s.speech.volume = v),
            onChangeEnd: (v) => s.saveAudioSettings(volume: v),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.volume_up_rounded),
            tooltip: 'Probe hören',
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              await s.speech.speak(const [SpeechLine(settingsTestLine)]);
              final err = s.speech.lastError;
              if (err != null) {
                messenger.showSnackBar(SnackBar(
                    content: Text('Aufnahme nicht abspielbar, Gerätestimme genutzt: $err')));
              }
            },
          ),
        ),
        const Divider(height: 32),
        ListTile(
          leading: const Icon(Icons.lock_reset_rounded),
          title: const Text('PIN ändern'),
          onTap: _changePin,
        ),
      ],
    );
  }
}

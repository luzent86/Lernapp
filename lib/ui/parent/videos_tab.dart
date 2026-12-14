import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../data/database.dart';
import '../../video/local_video_store.dart';
import '../../video/youtube_link.dart';

class VideosTab extends StatefulWidget {
  const VideosTab({super.key, required this.services});

  final AppServices services;

  @override
  State<VideosTab> createState() => _VideosTabState();
}

class _VideosTabState extends State<VideosTab> {
  List<Video>? _videos;

  AppServices get s => widget.services;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final v = await s.repo.allVideos();
    if (mounted) setState(() => _videos = v);
  }

  Future<void> _addYoutube() async {
    final title = TextEditingController();
    final link = TextEditingController();
    String? error;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('YouTube-Video hinzufügen'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: 'Titel (nur für dich sichtbar)'),
            ),
            TextField(
              controller: link,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(labelText: 'YouTube-Link'),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(error!, style: const TextStyle(color: Colors.red)),
              ),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Abbrechen')),
            FilledButton(
              onPressed: () async {
                final id = parseYoutubeId(link.text);
                if (id == null) {
                  setLocal(() => error = 'Das ist kein Link zu einem einzelnen YouTube-Video.');
                  return;
                }
                if (title.text.trim().isEmpty) {
                  setLocal(() => error = 'Bitte einen Titel eingeben.');
                  return;
                }
                await s.repo.addVideo(title: title.text.trim(), source: 'youtube', reference: id);
                if (ctx.mounted) Navigator.pop(ctx);
                await _reload();
              },
              child: const Text('Hinzufügen'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addLocal() async {
    try {
      final picked = await LocalVideoStore.pickAndImport();
      if (picked == null) return;
      await s.repo.addVideo(title: picked.title, source: 'local', reference: picked.path);
      await _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Die Videodatei konnte nicht hinzugefügt werden.')));
    }
  }

  Future<void> _confirmDelete(Video v) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('„${v.title}“ löschen?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Abbrechen')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Löschen')),
        ],
      ),
    );
    if (ok == true) {
      if (v.source == 'local') await LocalVideoStore.delete(v.reference);
      await s.repo.deleteVideo(v.id);
      await _reload();
    }
  }

  @override
  Widget build(BuildContext context) {
    final videos = _videos;
    if (videos == null) return const Center(child: CircularProgressIndicator());
    return Scaffold(
      floatingActionButton: PopupMenuButton<String>(
        onSelected: (v) => v == 'youtube' ? _addYoutube() : _addLocal(),
        itemBuilder: (_) => const [
          PopupMenuItem(value: 'youtube', child: Text('YouTube-Link')),
          PopupMenuItem(value: 'local', child: Text('Videodatei vom Gerät')),
        ],
        child: const IgnorePointer(
          child: FloatingActionButton.extended(
            onPressed: null,
            icon: Icon(Icons.add),
            label: Text('Video hinzufügen'),
          ),
        ),
      ),
      body: videos.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Noch keine Videos. Füge Videos hinzu, die das Kind als Belohnung wählen darf.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.only(bottom: 96),
              children: [
                for (final v in videos)
                  ListTile(
                    leading: Icon(v.source == 'youtube'
                        ? Icons.smart_display_rounded
                        : Icons.video_file_rounded),
                    title: Text(v.title),
                    subtitle: Text(v.source == 'youtube' ? 'YouTube' : 'Datei auf dem Gerät'),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      Switch(
                        value: v.active,
                        onChanged: (on) async {
                          await s.repo.setVideoActive(v.id, on);
                          await _reload();
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: 'Löschen',
                        onPressed: () => _confirmDelete(v),
                      ),
                    ]),
                  ),
              ],
            ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../app/services.dart';
import '../data/database.dart';
import '../video/local_video_screen.dart';
import '../video/youtube_screen.dart';
import 'saurio.dart';

/// Das Kind wählt ein freigegebenes Video aus und sieht es einmal an.
class RewardFlow extends StatefulWidget {
  const RewardFlow({super.key, required this.services});

  final AppServices services;

  @override
  State<RewardFlow> createState() => _RewardFlowState();
}

class _RewardFlowState extends State<RewardFlow> {
  List<Video>? _videos;
  bool _hasReward = true;

  AppServices get s => widget.services;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final videos = await s.repo.activeVideos();
    final reward = await s.repo.rewardTracker(s.profile.id);
    if (!mounted) return;
    setState(() {
      _videos = videos;
      _hasReward = reward.hasReward;
    });
  }

  Future<void> _play(Video v) async {
    await s.speech.stop();
    if (!mounted) return;
    final started = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => v.source == 'youtube'
            ? YoutubeScreen(videoId: v.reference)
            : LocalVideoScreen(path: v.reference),
      ),
    );
    if (started == true) {
      // Belohnung ist verbraucht, sobald das Video angesehen wurde.
      await s.repo.redeemReward(s.profile.id, v.id);
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final videos = _videos;
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          iconSize: 36,
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: videos == null
          ? const Center(child: CircularProgressIndicator())
          : !_hasReward
              ? const _Message(text: 'Du hast gerade kein Video frei. Lerne weiter!')
              : videos.isEmpty
                  ? const _Message(text: 'Hier ist noch kein Video. Bitte frag Mama oder Papa.')
                  : Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: Column(children: [
                          const Text('Such dir ein Video aus!',
                              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            alignment: WrapAlignment.center,
                            children: [for (final v in videos) _VideoTile(video: v, onTap: () => _play(v))],
                          ),
                        ]),
                      ),
                    ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Saurio(size: 160),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(text, style: const TextStyle(fontSize: 24), textAlign: TextAlign.center),
          ),
        ]),
      );
}

class _VideoTile extends StatelessWidget {
  const _VideoTile({required this.video, required this.onTap});
  final Video video;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isYoutube = video.source == 'youtube';
    return Material(
      color: Colors.white,
      elevation: 4,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 240,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: isYoutube
                  ? Image.network(
                      'https://img.youtube.com/vi/${video.reference}/mqdefault.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const _Placeholder(),
                    )
                  : const _Placeholder(),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(children: [
                const Icon(Icons.play_circle_fill_rounded, size: 36, color: Color(0xFFE53935)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(video.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) => const ColoredBox(
        color: Color(0xFFFFCC80),
        child: Center(child: Icon(Icons.movie_rounded, size: 56, color: Colors.white)),
      );
}

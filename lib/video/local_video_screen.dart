import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import 'playback_guard.dart';

/// Spielt eine lokale Videodatei ab. Kein Netz, keine Vorschläge.
/// Gibt über `Navigator.pop` zurück, ob die Wiedergabe begonnen hat.
class LocalVideoScreen extends StatefulWidget {
  const LocalVideoScreen({super.key, required this.path});

  final String path;

  @override
  State<LocalVideoScreen> createState() => _LocalVideoScreenState();
}

class _LocalVideoScreenState extends State<LocalVideoScreen> with WidgetsBindingObserver {
  late final VideoPlayerController _c;
  late final PlaybackGuard _guard;
  bool _ready = false;
  bool _failed = false;
  bool _popped = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _guard = PlaybackGuard(expectedId: widget.path);
    _c = VideoPlayerController.file(File(widget.path));
    _c.addListener(_onTick);
    _c.initialize().then((_) {
      if (!mounted) return;
      setState(() => _ready = true);
      _c.play();
    }).catchError((Object _) {
      if (mounted) setState(() => _failed = true);
    });
  }

  void _onTick() {
    final v = _c.value;
    if (v.isPlaying) _guard.onPlaying();
    if (v.isInitialized && v.duration > Duration.zero && v.position >= v.duration) {
      _guard.onEnded();
      _finish();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _c.pause();
    }
  }

  void _finish() {
    if (_popped || !mounted) return;
    _popped = true;
    Navigator.of(context).pop(_guard.started);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _c.removeListener(_onTick);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _guard.onClosed();
        _finish();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Center(
            child: _failed
                ? const Text('Das Video konnte nicht abgespielt werden.',
                    style: TextStyle(color: Colors.white, fontSize: 22))
                : !_ready
                    ? const CircularProgressIndicator()
                    : GestureDetector(
                        onTap: () => _c.value.isPlaying ? _c.pause() : _c.play(),
                        child: AspectRatio(
                          aspectRatio: _c.value.aspectRatio,
                          child: VideoPlayer(_c),
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}

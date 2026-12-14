import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import 'playback_guard.dart';

/// Spielt ein YouTube-Video über den offiziellen eingebetteten Player.
///
/// Wichtig: Der Player wird nicht überdeckt oder verändert (YouTube-Regeln).
/// Lerni beendet die Wiedergabe, sobald das Video endet, ein anderes Video
/// geladen wird oder die App in den Hintergrund geht. Details und Grenzen
/// stehen in docs/YOUTUBE.md.
///
/// Gibt über `Navigator.pop` zurück, ob die Wiedergabe begonnen hat.
class YoutubeScreen extends StatefulWidget {
  const YoutubeScreen({super.key, required this.videoId});

  final String videoId;

  @override
  State<YoutubeScreen> createState() => _YoutubeScreenState();
}

class _YoutubeScreenState extends State<YoutubeScreen> with WidgetsBindingObserver {
  late final YoutubePlayerController _controller;
  late final PlaybackGuard _guard;
  StreamSubscription<YoutubePlayerValue>? _sub;
  bool _popped = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _guard = PlaybackGuard(expectedId: widget.videoId);
    _controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: false,
        strictRelatedVideos: true, // rel=0: Vorschläge nur vom selben Kanal
        enableCaption: false,
        interfaceLanguage: 'de',
        playsInline: true,
        loop: false,
      ),
    );
    _controller.loadVideoById(videoId: widget.videoId);
    _sub = _controller.stream.listen(_onValue);
  }

  void _onValue(YoutubePlayerValue v) {
    if (_guard.finished) return;
    if (_guard.onVideoId(v.metaData.videoId)) {
      _controller.pauseVideo();
      _finish();
      return;
    }
    switch (v.playerState) {
      case PlayerState.playing:
        _guard.onPlaying();
      case PlayerState.ended:
        _guard.onEnded();
        _finish();
      default:
        break;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _controller.pauseVideo();
      _guard.onLeftApp();
    } else if (state == AppLifecycleState.resumed && _guard.finished) {
      _finish();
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
    _sub?.cancel();
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _guard.onClosed();
        _controller.pauseVideo();
        _finish();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Center(
            child: YoutubePlayer(controller: _controller, aspectRatio: 16 / 9),
          ),
        ),
      ),
    );
  }
}

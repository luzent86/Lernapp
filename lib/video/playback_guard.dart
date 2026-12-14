/// Regeln für die Wiedergabe einer Videobelohnung, unabhängig vom Player.
///
/// - Ein Video zählt als angesehen, sobald die Wiedergabe begonnen hat.
/// - Wechselt der Player auf ein anderes Video (z. B. weil das Kind einen
///   Vorschlag antippt), wird sofort beendet.
/// - Verlässt die App den Vordergrund, wird beendet, damit das Kind nach
///   der Rückkehr nicht in einem fremden Video landet.
class PlaybackGuard {
  PlaybackGuard({required this.expectedId});

  final String expectedId;

  bool _started = false;
  bool _finished = false;
  String? _finishReason;

  bool get started => _started;
  bool get finished => _finished;
  String? get finishReason => _finishReason;

  /// Kind hat das Video gesehen (Wiedergabe begann).
  void onPlaying() {
    if (!_finished) _started = true;
  }

  /// Das Video ist zu Ende gelaufen.
  void onEnded() => _finish('ended');

  /// Der Player meldet die aktuell geladene Video-ID. Gibt true zurück, wenn
  /// ein anderes Video läuft und die Wiedergabe beendet werden muss.
  bool onVideoId(String id) {
    if (id.isEmpty || id == expectedId) return false;
    _finish('diverted');
    return true;
  }

  /// App ging in den Hintergrund.
  void onLeftApp() => _finish('left_app');

  /// Das Kind hat die Wiedergabe selbst verlassen.
  void onClosed() => _finish('closed');

  void _finish(String reason) {
    if (_finished) return;
    _finished = true;
    _finishReason = reason;
  }
}

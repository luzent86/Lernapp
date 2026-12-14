import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/video/playback_guard.dart';

void main() {
  test('zählt erst als angesehen, wenn die Wiedergabe begann', () {
    final g = PlaybackGuard(expectedId: 'abc');
    g.onClosed();
    expect(g.started, isFalse);
    expect(g.finishReason, 'closed');
  });

  test('Ende nach Wiedergabe', () {
    final g = PlaybackGuard(expectedId: 'abc')..onPlaying();
    g.onEnded();
    expect(g.started, isTrue);
    expect(g.finished, isTrue);
    expect(g.finishReason, 'ended');
  });

  test('anderes Video beendet die Wiedergabe sofort', () {
    final g = PlaybackGuard(expectedId: 'abc')..onPlaying();
    expect(g.onVideoId(''), isFalse);
    expect(g.onVideoId('abc'), isFalse);
    expect(g.onVideoId('xyz'), isTrue);
    expect(g.finishReason, 'diverted');
    expect(g.started, isTrue);
  });

  test('App im Hintergrund beendet, erster Grund bleibt erhalten', () {
    final g = PlaybackGuard(expectedId: 'abc')..onPlaying();
    g.onLeftApp();
    g.onEnded();
    expect(g.finishReason, 'left_app');
  });

  test('nach dem Ende wird nichts mehr als gestartet gezählt', () {
    final g = PlaybackGuard(expectedId: 'abc')..onClosed();
    g.onPlaying();
    expect(g.started, isFalse);
  });
}

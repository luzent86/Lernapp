import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/video/youtube_link.dart';

void main() {
  const id = 'dQw4w9WgXcQ';
  test('erkennt übliche Link-Formen', () {
    for (final link in [
      'https://www.youtube.com/watch?v=$id',
      'https://youtube.com/watch?v=$id&t=10s',
      'https://m.youtube.com/watch?v=$id',
      'https://youtu.be/$id',
      'https://youtu.be/$id?si=abc',
      'https://www.youtube.com/embed/$id',
      'https://www.youtube.com/shorts/$id',
      'youtube.com/watch?v=$id',
      id,
    ]) {
      expect(parseYoutubeId(link), id, reason: link);
    }
  });

  test('lehnt Suche, Kanäle und fremde Seiten ab', () {
    for (final link in [
      'https://www.youtube.com/results?search_query=dino',
      'https://www.youtube.com/@kanal',
      'https://www.youtube.com/playlist?list=PL123',
      'https://example.com/watch?v=$id',
      'https://evil.com/youtu.be/$id',
      'hallo',
      '',
    ]) {
      expect(parseYoutubeId(link), isNull, reason: link);
    }
  });
}

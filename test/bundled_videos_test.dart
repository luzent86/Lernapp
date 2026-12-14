import 'package:flutter_test/flutter_test.dart';
import 'package:lerni/video/bundled_videos.dart';

void main() {
  test('Manifest wird gelesen', () {
    final v = BundledVideos.parseManifest(
        '[{"file":"a.mp4","title":"Lama","license":"CC-BY 3.0"}]');
    expect(v.single.file, 'a.mp4');
    expect(v.single.title, 'Lama');
    expect(v.single.license, 'CC-BY 3.0');
  });
}

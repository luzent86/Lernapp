/// Liest die Video-ID aus einem YouTube-Link. Gibt null zurück, wenn der Link
/// kein einzelnes YouTube-Video ist (z. B. Suche, Kanal, Playlist ohne Video).
String? parseYoutubeId(String input) {
  final text = input.trim();
  if (RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(text)) return text;
  final withScheme = text.contains('://') ? text : 'https://$text';
  final uri = Uri.tryParse(withScheme);
  if (uri == null || uri.host.isEmpty) return null;
  final host = uri.host.toLowerCase().replaceFirst('www.', '').replaceFirst('m.', '');
  final id11 = RegExp(r'^[A-Za-z0-9_-]{11}$');
  String? candidate;
  if (host == 'youtu.be') {
    candidate = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
  } else if (host == 'youtube.com' || host == 'youtube-nocookie.com') {
    final segs = uri.pathSegments;
    if (uri.path == '/watch') {
      candidate = uri.queryParameters['v'];
    } else if (segs.length >= 2 && const {'embed', 'shorts', 'live', 'v'}.contains(segs.first)) {
      candidate = segs[1];
    }
  }
  return candidate != null && id11.hasMatch(candidate) ? candidate : null;
}

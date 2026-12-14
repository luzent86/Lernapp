import 'package:material_ui/material_ui.dart';

import '../app/services.dart';

/// Videoauswahl und Wiedergabe. Platzhalter, wird im Video-PR ersetzt.
class RewardFlow extends StatelessWidget {
  const RewardFlow({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Videos folgen bald')));
}

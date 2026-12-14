import 'package:material_ui/material_ui.dart';

import '../app/services.dart';

/// Unsichtbare Fläche unten rechts. Platzhalter, wird im Elternbereich-PR ersetzt.
class ParentEntryHotspot extends StatelessWidget {
  const ParentEntryHotspot({super.key, required this.services, required this.onReturn});

  final AppServices services;
  final Future<void> Function() onReturn;

  @override
  Widget build(BuildContext context) => const SizedBox(width: 72, height: 72);
}

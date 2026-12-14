import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import 'settings_tab.dart';
import 'stats_tab.dart';
import 'videos_tab.dart';

class ParentArea extends StatelessWidget {
  const ParentArea({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Elternbereich'),
          bottom: const TabBar(tabs: [
            Tab(icon: Icon(Icons.insights_rounded), text: 'Fortschritt'),
            Tab(icon: Icon(Icons.video_library_rounded), text: 'Videos'),
            Tab(icon: Icon(Icons.settings_rounded), text: 'Einstellungen'),
          ]),
          actions: [
            TextButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.child_care_rounded),
              label: const Text('Zurück zu Lerni'),
            ),
          ],
        ),
        body: TabBarView(children: [
          StatsTab(services: services),
          VideosTab(services: services),
          SettingsTab(services: services),
        ]),
      ),
    );
  }
}

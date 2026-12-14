import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app/services.dart';
import 'audio/speech_service.dart';
import 'data/database.dart';
import 'ui/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(DeviceOrientation.values);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  final services = await AppServices.create(AppDatabase.onDevice(), RecordedSpeech());
  runApp(LerniApp(services: services));
}

class LerniApp extends StatelessWidget {
  const LerniApp({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lerni',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF43A047),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: HomeScreen(services: services),
    );
  }
}

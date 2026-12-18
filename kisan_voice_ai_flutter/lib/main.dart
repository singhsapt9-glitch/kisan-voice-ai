import 'package:flutter/material.dart';
import 'package:kisan_voice_ai_client/kisan_voice_ai_client.dart';

import 'screens/home_screen.dart';

late Client client;

/// ਸਰਵਰ ਦਾ ਪਤਾ ਬਦਲਣ ਲਈ:
/// flutter run --dart-define=SERVER_URL=http://192.168.x.x:8080/
const serverUrl = String.fromEnvironment(
  'SERVER_URL',
  defaultValue: 'http://localhost:8080/',
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  client = Client(serverUrl);
  runApp(const KisanVoiceApp());
}

class KisanVoiceApp extends StatelessWidget {
  const KisanVoiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kisan Voice AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
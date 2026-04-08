import 'package:flutter/material.dart';

import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'services/local_storage_service.dart';

final _storage = LocalStorageService();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(WeatherRouteApp(storage: _storage));
}

class WeatherRouteApp extends StatelessWidget {
  const WeatherRouteApp({super.key, required this.storage});

  final LocalStorageService storage;

  @override
  Widget build(BuildContext context) {
    final seed = const Color(0xFF1565C0);
    return MaterialApp(
      title: 'Weather Route Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      home: HomeScreen(storage: storage),
      routes: {
        '/history': (context) => HistoryScreen(storage: storage),
      },
    );
  }
}

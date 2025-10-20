// lib/main.dart
// Entry point do aplicativo Flutter

import 'package:flutter/material.dart';
import 'services/firebase_service.dart';
import 'screens/home_screen.dart';
import 'screens/familias_list_screen.dart';
import 'screens/familia_detail_screen.dart';

void main() async {
  // Garante inicialização dos bindings do Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa Firebase
  await FirebaseService.initialize();

  // Descomentar para usar emulador local (desenvolvimento)
  // FirebaseService.useEmulator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CEPAS Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 2,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/familias': (context) => const FamiliasListScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/familia-detail') {
          final familiaId = settings.arguments as int;
          return MaterialPageRoute(
            builder: (context) => FamiliaDetailScreen(familiaId: familiaId),
          );
        }
        return null;
      },
    );
  }
}

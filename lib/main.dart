import 'package:flutter/material.dart';
import 'package:assignment2/screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment 2 App',
      debugShowCheckedModeBanner: true, // Keep the DEBUG banner visible as requested
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5C6BC0), // Accent color matching palette
          primary: const Color(0xFF5C6BC0),
          secondary: const Color(0xFF666666),
          surface: const Color(0xFFF9F9F9),
        ),
        scaffoldBackgroundColor: const Color(0xFFF9F9F9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF212121),
          elevation: 0,
          iconTheme: IconThemeData(color: Color(0xFF212121)),
        ),
        fontFamily: 'sans-serif',
      ),
      home: const HomeScreen(),
    );
  }
}

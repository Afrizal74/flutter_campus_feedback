import 'package:flutter/material.dart';
import 'home_page.dart';
import 'theme_service.dart';

void main() {
  runApp(const MyApp());
}

//  StatefulWidget
class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeService _themeService = ThemeService();

  @override
  void initState() {
    super.initState();

    _themeService.addListener(_onThemeChanged);
  }

  @override
  void dispose() {
    _themeService.removeListener(_onThemeChanged);
    super.dispose();
  }

  void _onThemeChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kuisioner Mahasiswa',
      debugShowCheckedModeBanner: false,

      // 7. tema terang (default)
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        brightness: Brightness.light,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.indigo),
      ),

      // 8.  tema gelap
      darkTheme: ThemeData(
        primarySwatch: Colors.indigo,
        brightness: Brightness.dark,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.black),
      ),

      themeMode: _themeService.themeMode,
      home: const HomePage(), // Start from HomePage
    );
  }
}

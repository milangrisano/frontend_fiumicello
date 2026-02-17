import 'package:flutter/material.dart';
import 'theme/fiumicello_theme.dart';
import 'screens/landing_page.dart';

void main() {
  runApp(const FiumicelloApp());
}

class FiumicelloApp extends StatelessWidget {
  const FiumicelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fiumicello Trattoria',
      theme: FiumicelloTheme.lightTheme,
      home: const LandingPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

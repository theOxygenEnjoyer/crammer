import 'package:flutter/material.dart';

import 'screens/home_shell.dart';

void main() => runApp(const CrammerApp());

class CrammerApp extends StatelessWidget {
  const CrammerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crammer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomeShell(),
    );
  }
}

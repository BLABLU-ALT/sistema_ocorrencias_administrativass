import 'package:flutter/material.dart';

import 'telas/login.dart';

void main() {
  runApp(const ControleOcorrenciasApp());
}

class ControleOcorrenciasApp extends StatelessWidget {
  const ControleOcorrenciasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ocorrencias Administrativas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const Login(),
    );
  }
}

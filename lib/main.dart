import 'package:flutter/material.dart';
import 'screens/jogo_jokenpo_screen.dart'; // Importa a nossa nova tela

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jo-Ken-Pô',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      home: JogoJokenpoScreen(),
    );
  }
}
import 'package:flutter/material.dart';

import "classes/pergunta.dart";
import 'classes/globals.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: color1),
      home: const PaginaQuiz(),
    );
  }
}

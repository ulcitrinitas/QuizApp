import 'package:flutter/material.dart';

import "classes/pergunta.dart";

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Quiz Flutter - Aula 03",
      theme: ThemeData(useMaterial3: true, colorScheme: Colors.indigo),
      home: const PaginaQuiz(),
    );
  }
}

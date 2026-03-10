import 'package:flutter/material.dart';

class Pergunta {
  final String enunciado;
  final List<String> alternativas;
  final int correta;

  const Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.correta,
  });
}

const List<Pergunta> perguntas = [
  Pergunta(
    enunciado: "Qual é a capital do Brasil?",
    alternativas: ["São Paulo", "Brasília", "Rio de Janeiro", "Salvador"],
    correta: 2,
  ),

  Pergunta(
    enunciado: "Quanto é 7 X 8?",
    alternativas: ["48", "54", "56", "64"],
    correta: 2,
  ),

  Pergunta(
    enunciado: "Quem criou o sistema operacional Linux?",
    alternativas: [
      "Bill Gates",
      "Steve Jobs",
      "Linus Torvalds",
      "Ada Lovelace",
    ],
    correta: 3,
  ),
];

class PaginaQuiz extends StatefulWidget {
  const PaginaQuiz({super.key});

  //@override
  //State<StatefulWidget> createState() => _PaginaQuizState();
}

class _PaginaQuizState extends State<PaginaQuiz> {
  int indice = 0;
  int pontuacao = 0;
  int? selecionada;
  bool respondeu = false;

  void selecionarAlternativa(int i) {
    if (this.respondeu) return;

    setState(() {
      selecionada = i;
      respondeu = true;
      if (i == perguntas[indice].correta) pontuacao++;
    });
  }
}

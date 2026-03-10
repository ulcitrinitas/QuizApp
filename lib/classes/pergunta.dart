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


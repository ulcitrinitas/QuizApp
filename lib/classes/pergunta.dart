import 'package:flutter/material.dart';

import 'globals.dart';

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
    if (respondeu) return;

    setState(() {
      selecionada = i;
      respondeu = true;
      if (i == perguntas[indice].correta) pontuacao++;
    });
  }

  void proximaPergunta() {
    if (!respondeu) return;

    if (indice < perguntas.length - 1) {
      setState(() {
        indice++;
        selecionada = null;
        respondeu = false;
      });
    }
    else {
      Navigator.push(
        context, 
        MaterialPageRoute(builder: (_) -> PaginaResultado(
          pontuacao: pontuacao,
          total: perguntas.length,
          reiniciar: reiniciarQuiz
        )))
    }
  }

  
    void reiniciarQuiz(){
      setState(() {
        indice = 0;
        pontuacao = 0;
        selecionada = null;
        respondeu = false;
      });

      Navigator.pop(context);
    }

    @override
  Widget build(BuildContext context) {
    
    final pergunta = perguntas[indice];

    return Scaffold(
      appBar: AppBar(title: Text(appTitle)),
      body: Padding(padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
                    Text("Pergunta ${indice + 1} / ${perguntas.length}"),
          Text("Pontos: ${pontuacao}")
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(padding: const EdgeInsets.all(16), child: Text(pergunta.enunciado),)
            
          )
        ],
      )
    ));   

  }

}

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

  @override
  State<StatefulWidget> createState() => _PaginaQuizState();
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
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PaginaResultado(
            pontuacao: pontuacao,
            total: perguntas.length,
            reiniciar: reiniciarQuiz,
          ),
        ),
      );
    }
  }

  void reiniciarQuiz() {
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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Pergunta ${indice + 1} / ${perguntas.length}"),
                Text("Pontos: ${pontuacao}"),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(pergunta.enunciado),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemCount: pergunta.alternativas.length,
                itemBuilder: (context, i) {
                  final estaSelecionada = selecionada == i;
                  final correta = i == pergunta.correta;
                  final mostrarFeedback = respondeu;

                  Icon? incone;

                  if (mostrarFeedback) {
                    if (correta)
                      incone = const Icon(Icons.check_circle);
                    else if (estaSelecionada)
                      incone = const Icon(Icons.cancel);
                  }

                  final estilo = FilledButton.styleFrom(
                    backgroundColor: mostrarFeedback && estaSelecionada
                        ? (correta ? Colors.green : Colors.red)
                        : null,
                  );

                  return FilledButton(
                    style: estilo,
                    onPressed: () => selecionarAlternativa(i),
                    child: Row(
                      children: [
                        CircleAvatar(child: Text(String.fromCharCode(65 + i))),
                        const SizedBox(width: 12),
                        Expanded(child: Text(pergunta.alternativas[i])),
                        if (incone != null) incone,
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.tonal(
              onPressed: respondeu ? proximaPergunta : null,
              child: Text(
                indice < perguntas.length - 1 ? "Próxima" : "Finalizar",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PaginaResultado extends StatelessWidget {
  final int pontuacao;
  final int total;
  final VoidCallback reiniciar;

  const PaginaResultado({
    super.key,
    required this.pontuacao,
    required this.total,
    required this.reiniciar,
  });

  @override
  Widget build(BuildContext context) {
    final percentual = (pontuacao / total) * 100;

    return Scaffold(
      appBar: AppBar(title: const Text("Resultado")),
      body: Center(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Você Acertou $pontuacao de $total"),
              Text("Aproveitamento: ${percentual.toStringAsFixed(2)}%"),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: reiniciar,
                child: const Text("Refazer Quiz"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

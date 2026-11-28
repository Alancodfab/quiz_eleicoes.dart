/// Representa uma pergunta do quiz.
class Pergunta {
  final String enunciado;
  final List<String> alternativas;
  final int indiceCorreto;
  final String explicacao;

  Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.indiceCorreto,
    required this.explicacao,
  });

  String get respostaCorreta => alternativas[indiceCorreto];

  /// Devolve uma cópia da pergunta com as alternativas em ordem aleatória,
  /// ajustando o índice da alternativa correta.
  Pergunta embaralharAlternativas() {
    final correta = respostaCorreta;
    final novas = List<String>.from(alternativas)..shuffle();
    return Pergunta(
      enunciado: enunciado,
      alternativas: novas,
      indiceCorreto: novas.indexOf(correta),
      explicacao: explicacao,
    );
  }
}

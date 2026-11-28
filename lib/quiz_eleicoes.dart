import 'dart:io';

import 'banco_perguntas.dart';
import 'pergunta.dart';

/// Resultado de uma partida (usado no ranking).
class Resultado {
  final String nome;
  final int acertos;
  final int total;

  const Resultado(this.nome, this.acertos, this.total);
}

void exibirBoasVindas() {
  print('==========================================');
  print('    QUIZ ELEIÇÕES NO BRASIL  ');
  print('==========================================');
  print('Teste o que você sabe sobre vereadores,');
  print('deputados, senadores, mandatos e idades!');
  print('==========================================\n');
}

/// Lê o nome do jogador, repetindo até receber algo não vazio.
String lerNome() {
  while (true) {
    stdout.write('Digite seu nome: ');
    final entrada = stdin.readLineSync();
    if (entrada == null) {
      print('\nEntrada encerrada. Até logo!');
      exit(0);
    }
    final nome = entrada.trim();
    if (nome.isNotEmpty) return nome;
    print('  O nome não pode ficar vazio.');
  }
}

/// Lê uma alternativa (A, B, C, D), aceitando maiúsculas e minúsculas.
/// Repete a pergunta se a entrada for vazia ou inválida.
String lerAlternativa(int quantidade) {
  final validas =
      List.generate(quantidade, (i) => String.fromCharCode(65 + i));
  while (true) {
    stdout.write('Sua resposta (${validas.join('/')}): ');
    final entrada = stdin.readLineSync();
    if (entrada == null) {
      print('\nEntrada encerrada. Até logo!');
      exit(0);
    }
    final resposta = entrada.trim().toUpperCase();
    if (validas.contains(resposta)) return resposta;
    if (resposta.isEmpty) {
      print(' Você não digitou nada. Escolha uma alternativa.');
    } else {
      print(' Alternativa inválida. Use ${validas.join(', ')}.');
    }
  }
}

String mensagemFinal(String nome, int acertos, int total) {
  final percentual = acertos * 100 ~/ total;
  if (percentual == 100) {
    return ' Perfeito, $nome! Você é um verdadeiro mestre da democracia!';
  } else if (percentual >= 70) {
    return ' Muito bem, $nome! Você conhece bem o sistema eleitoral.';
  } else if (percentual >= 50) {
    return ' Bom começo, $nome! Revise os mandatos e tente de novo.';
  } else {
    return ' Continue estudando, $nome! Você vai melhorar na próxima.';
  }
}

/// Executa uma rodada completa do quiz e devolve o resultado.
Resultado jogarRodada(String nome) {
  // Embaralha a ordem das perguntas a cada partida.
  final perguntas = List<Pergunta>.of(bancoDePerguntas)..shuffle();
  var acertos = 0;

  for (var i = 0; i < perguntas.length; i++) {
    // Embaralha também a ordem das alternativas.
    final p = perguntas[i].embaralharAlternativas();

    print('\n--- Pergunta ${i + 1} de ${perguntas.length} ---');
    print(p.enunciado);
    for (var j = 0; j < p.alternativas.length; j++) {
      print('  ${String.fromCharCode(65 + j)}) ${p.alternativas[j]}');
    }

    final letra = lerAlternativa(p.alternativas.length);
    final indice = letra.codeUnitAt(0) - 65;

    if (indice == p.indiceCorreto) {
      acertos++;
      print(' Acertou, $nome!');
    } else {
      final letraCorreta = String.fromCharCode(65 + p.indiceCorreto);
      print(' Errou! A resposta correta é $letraCorreta) ${p.respostaCorreta}.');
    }
    print(' ${p.explicacao}');
  }

  print('\n==========================================');
  print('Resultado de $nome: $acertos de ${perguntas.length} perguntas corretas.');
  print(mensagemFinal(nome, acertos, perguntas.length));
  print('==========================================');

  return Resultado(nome, acertos, perguntas.length);
}

void exibirRanking(List<Resultado> ranking) {
  final ordenado = List<Resultado>.of(ranking)
    ..sort((a, b) => b.acertos.compareTo(a.acertos));

  print('\n RANKING DA SESSÃO');
  for (var i = 0; i < ordenado.length; i++) {
    final r = ordenado[i];
    print('${i + 1}º - ${r.nome}: ${r.acertos}/${r.total}');
  }
}

/// Pergunta se o jogador quer jogar de novo (S/N).
bool jogarNovamente() {
  while (true) {
    stdout.write('\nJogar novamente? (S/N): ');
    final entrada = stdin.readLineSync();
    if (entrada == null) return false;
    final resposta = entrada.trim().toUpperCase();
    if (resposta == 'S') return true;
    if (resposta == 'N') return false;
    print('  Digite sim para s ou não para n.');
  }
}

void iniciarQuiz() {
  exibirBoasVindas();
  final nome = lerNome();
  print('\nOlá, $nome! Vamos começar. Boa sorte! ');

  final ranking = <Resultado>[];
  do {
    ranking.add(jogarRodada(nome));
    exibirRanking(ranking);
  } while (jogarNovamente());

  print('\nObrigado por jogar, $nome! Vote com consciência. 🇧🇷');
}

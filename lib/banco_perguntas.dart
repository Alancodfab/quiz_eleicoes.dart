import 'pergunta.dart';

/// Banco de perguntas do quiz (tema: eleições no Brasil).
final List<Pergunta> bancoDePerguntas = [
  Pergunta(
    enunciado: 'Quantos anos dura o mandato de um deputado federal?',
    alternativas: ['2 anos', '4 anos', '6 anos', '8 anos'],
    indiceCorreto: 1,
    explicacao: 'O mandato de deputado federal é de 4 anos.',
  ),
  Pergunta(
    enunciado: 'Qual é a idade mínima para se candidatar a deputado federal?',
    alternativas: ['18 anos', '21 anos', '30 anos', '35 anos'],
    indiceCorreto: 1,
    explicacao: 'Deputado federal exige idade mínima de 21 anos.',
  ),
  Pergunta(
    enunciado: 'Qual é o número MÍNIMO de deputados federais por estado?',
    alternativas: ['4', '8', '10', '12'],
    indiceCorreto: 1,
    explicacao: 'Cada estado (e o DF) tem no mínimo 8 deputados federais.',
  ),
  Pergunta(
    enunciado: 'Qual é o número MÁXIMO de deputados federais por estado?',
    alternativas: ['50', '60', '70', '81'],
    indiceCorreto: 2,
    explicacao: 'O máximo é 70 deputados federais por estado (caso de São Paulo).',
  ),
  Pergunta(
    enunciado: 'Quantos deputados federais existem no total no Brasil?',
    alternativas: ['81', '257', '513', '594'],
    indiceCorreto: 2,
    explicacao: 'A Câmara dos Deputados tem 513 deputados federais.',
  ),
  Pergunta(
    enunciado: 'Quantos anos dura o mandato de um senador?',
    alternativas: ['4 anos', '6 anos', '8 anos', '10 anos'],
    indiceCorreto: 2,
    explicacao:
        'O mandato de senador é de 8 anos, com renovação de 1/3 e 2/3 a cada 4 anos.',
  ),
  Pergunta(
    enunciado: 'Qual é a idade mínima para se candidatar a senador?',
    alternativas: ['21 anos', '30 anos', '35 anos', '40 anos'],
    indiceCorreto: 2,
    explicacao: 'Senador exige idade mínima de 35 anos.',
  ),
  Pergunta(
    enunciado: 'Quantos senadores cada estado e o Distrito Federal elegem?',
    alternativas: ['1', '2', '3', '4'],
    indiceCorreto: 2,
    explicacao: 'Cada estado e o DF têm 3 senadores, totalizando 81 no Senado.',
  ),
  Pergunta(
    enunciado: 'Quantos anos dura o mandato de um deputado estadual?',
    alternativas: ['2 anos', '4 anos', '6 anos', '8 anos'],
    indiceCorreto: 1,
    explicacao: 'O mandato de deputado estadual é de 4 anos.',
  ),
  Pergunta(
    enunciado: 'Qual é a idade mínima para se candidatar a deputado estadual?',
    alternativas: ['18 anos', '21 anos', '25 anos', '30 anos'],
    indiceCorreto: 1,
    explicacao: 'Deputado estadual (e distrital) exige idade mínima de 21 anos.',
  ),
  Pergunta(
    enunciado:
        'Um estado com 8 deputados federais elege quantos deputados estaduais?',
    alternativas: ['8', '16', '24', '32'],
    indiceCorreto: 2,
    explicacao:
        'Até 12 deputados federais, o número de estaduais é o triplo: 8 x 3 = 24.',
  ),
  Pergunta(
    enunciado:
        'O Maranhão tem 18 deputados federais. Quantos deputados estaduais ele elege?',
    alternativas: ['18', '36', '42', '54'],
    indiceCorreto: 2,
    explicacao:
        'Acima de 12 federais, soma-se o excedente a 36: 36 + (18 - 12) = 42.',
  ),
  Pergunta(
    enunciado: 'Quantos anos dura o mandato de um vereador?',
    alternativas: ['2 anos', '4 anos', '6 anos', '8 anos'],
    indiceCorreto: 1,
    explicacao: 'O mandato de vereador é de 4 anos.',
  ),
  Pergunta(
    enunciado: 'Qual é a idade mínima para se candidatar a vereador?',
    alternativas: ['16 anos', '18 anos', '21 anos', '25 anos'],
    indiceCorreto: 1,
    explicacao: 'Vereador exige idade mínima de 18 anos.',
  ),
  Pergunta(
    enunciado: 'Qual é o número MÍNIMO de vereadores em um município?',
    alternativas: ['5', '7', '9', '11'],
    indiceCorreto: 2,
    explicacao:
        'Municípios de até 15 mil habitantes têm 9 vereadores. O número cresce com a população.',
  ),
  Pergunta(
    enunciado: 'Qual é o número MÁXIMO de vereadores em um município?',
    alternativas: ['35', '45', '55', '65'],
    indiceCorreto: 2,
    explicacao:
        'O máximo é 55 vereadores, para municípios com mais de 8 milhões de habitantes.',
  ),
];

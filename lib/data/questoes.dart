class Questao {
  final String assunto;
  final String pergunta;
  final List<String> alternativas;
  final int correta;
  final String explicacao;

  const Questao({
    required this.assunto,
    required this.pergunta,
    required this.alternativas,
    required this.correta,
    required this.explicacao,
  });
}

/// O campo "assunto" precisa ser igual ao título do conteúdo em conteudos.dart.
const questoes = <Questao>[
  // Classes Gramaticais
  Questao(
    assunto: 'Classes Gramaticais',
    pergunta: 'Qual palavra é um substantivo?',
    alternativas: ['Bonito', 'Escola', 'Rapidamente', 'Correr'],
    correta: 1,
    explicacao: '“Escola” é um substantivo porque nomeia um lugar.',
  ),
  Questao(
    assunto: 'Classes Gramaticais',
    pergunta: 'Na frase “O aluno estudou”, qual palavra é um verbo?',
    alternativas: ['O', 'aluno', 'estudou', 'frase'],
    correta: 2,
    explicacao: '“Estudou” é o verbo e indica uma ação.',
  ),
  Questao(
    assunto: 'Classes Gramaticais',
    pergunta: 'Na frase “A prova foi difícil”, a palavra “difícil” é:',
    alternativas: ['Substantivo', 'Adjetivo', 'Advérbio', 'Preposição'],
    correta: 1,
    explicacao: '“Difícil” é adjetivo porque caracteriza o substantivo “prova”.',
  ),

  // Pontuação
  Questao(
    assunto: 'Pontuação',
    pergunta: 'Qual sinal normalmente encerra uma frase declarativa?',
    alternativas: ['Vírgula', 'Ponto final', 'Dois-pontos', 'Parênteses'],
    correta: 1,
    explicacao:
        'O ponto final é usado, em geral, para encerrar frases declarativas.',
  ),
  Questao(
    assunto: 'Pontuação',
    pergunta: 'Qual frase usa a vírgula corretamente?',
    alternativas: [
      'Comprei arroz, feijão e macarrão.',
      'O professor, explicou a matéria.',
      'Eu gosto, de estudar.',
      'A turma, foi ao jogo.',
    ],
    correta: 0,
    explicacao:
        'A vírgula separa os itens de uma enumeração. Nas outras frases ela separa o sujeito do verbo ou o verbo do complemento, o que não se faz.',
  ),
  Questao(
    assunto: 'Pontuação',
    pergunta: 'Em “Pedro, venha aqui!”, a vírgula separa:',
    alternativas: [
      'o sujeito do verbo',
      'o vocativo',
      'uma enumeração',
      'o objeto direto',
    ],
    correta: 1,
    explicacao:
        '“Pedro” é vocativo: é o nome de quem está sendo chamado. O vocativo sempre vem separado por vírgula.',
  ),

  // Acentuação
  Questao(
    assunto: 'Acentuação',
    pergunta: 'Qual palavra está corretamente acentuada?',
    alternativas: ['lapis', 'árvore', 'cafe', 'voce'],
    correta: 1,
    explicacao:
        '“Árvore” é proparoxítona (ÁR-vo-re), e toda proparoxítona é acentuada.',
  ),
  Questao(
    assunto: 'Acentuação',
    pergunta: 'Qual destas palavras é proparoxítona?',
    alternativas: ['caderno', 'lâmpada', 'café', 'janela'],
    correta: 1,
    explicacao:
        'Em “lâmpada” a sílaba mais forte é a antepenúltima (LÂM-pa-da). Por isso ela é proparoxítona.',
  ),
  Questao(
    assunto: 'Acentuação',
    pergunta: 'Por que a palavra “café” tem acento?',
    alternativas: [
      'É paroxítona terminada em e',
      'É oxítona terminada em e',
      'É proparoxítona',
      'Toda palavra com duas sílabas tem acento',
    ],
    correta: 1,
    explicacao:
        'Oxítonas terminadas em a(s), e(s), o(s), em e ens são acentuadas. “Café” é oxítona (ca-FÉ) terminada em e.',
  ),

  // Concordância
  Questao(
    assunto: 'Concordância',
    pergunta: 'Qual frase apresenta concordância adequada?',
    alternativas: [
      'Os aluno estudou.',
      'As meninas estudam.',
      'A meninas estudam.',
      'Os meninas estudou.',
    ],
    correta: 1,
    explicacao:
        '“As meninas estudam” apresenta concordância nominal e verbal adequada.',
  ),
  Questao(
    assunto: 'Concordância',
    pergunta: 'Qual frase está de acordo com a norma-padrão?',
    alternativas: [
      'Fazem dois anos que moro aqui.',
      'Faz dois anos que moro aqui.',
      'Fazem dois ano que moro aqui.',
      'Faz dois ano que moro aqui.',
    ],
    correta: 1,
    explicacao:
        'Quando indica tempo que passou, o verbo “fazer” é impessoal e fica no singular: faz dois anos.',
  ),
  Questao(
    assunto: 'Concordância',
    pergunta: 'Qual opção está correta?',
    alternativas: [
      'Elas mesmo fizeram o trabalho.',
      'Elas mesmas fizeram o trabalho.',
      'Ela mesmos fez o trabalho.',
      'Elas mesma fizeram o trabalho.',
    ],
    correta: 1,
    explicacao:
        '“Mesmo” concorda com a palavra a que se refere. Com “elas”, fica “mesmas”.',
  ),

  // Regência
  Questao(
    assunto: 'Regência',
    pergunta: 'Na norma-padrão, qual construção está adequada?',
    alternativas: [
      'Eu assisti o filme.',
      'Eu assisti ao filme.',
      'Eu assisti no filme.',
      'Eu assisti pelo filme.',
    ],
    correta: 1,
    explicacao:
        'No sentido de ver, “assistir” pede a preposição “a”: assistir ao filme.',
  ),
  Questao(
    assunto: 'Regência',
    pergunta: 'Qual frase segue a norma-padrão?',
    alternativas: [
      'Prefiro estudar do que jogar.',
      'Prefiro estudar a jogar.',
      'Prefiro mais estudar do que jogar.',
      'Prefiro estudar que jogar.',
    ],
    correta: 1,
    explicacao:
        'Na norma-padrão, prefere-se uma coisa “a” outra, sem “mais” e sem “do que”.',
  ),
  Questao(
    assunto: 'Regência',
    pergunta: 'O verbo “obedecer” pede preposição. Qual frase está adequada?',
    alternativas: [
      'Os alunos obedecem o regulamento.',
      'Os alunos obedecem ao regulamento.',
      'Os alunos obedecem no regulamento.',
      'Os alunos obedecem com o regulamento.',
    ],
    correta: 1,
    explicacao: 'Quem obedece, obedece “a” alguma coisa: obedecer ao regulamento.',
  ),
];

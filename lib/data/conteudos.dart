import 'package:flutter/material.dart';

class Conteudo {
  final String titulo;
  final String categoria;
  final String resumo;
  final String texto;
  final List<String> exemplos;
  final IconData icon;

  const Conteudo({
    required this.titulo,
    required this.categoria,
    required this.resumo,
    required this.texto,
    required this.exemplos,
    required this.icon,
  });
}

const conteudos = <Conteudo>[
  Conteudo(
    titulo: 'Classes Gramaticais',
    categoria: 'Morfologia',
    resumo: 'Conheça as principais classes de palavras da Língua Portuguesa.',
    texto:
        'As classes gramaticais organizam as palavras de acordo com sua função e características. Entre elas estão substantivo, adjetivo, artigo, pronome, verbo, advérbio, preposição, conjunção e interjeição.\n\n'
        'Substantivos nomeiam seres, objetos, lugares, sentimentos e ideias. Adjetivos caracterizam os substantivos. Verbos indicam ações, estados ou fenômenos. Advérbios modificam verbos, adjetivos ou outros advérbios, indicando tempo, lugar, modo, intensidade e outras circunstâncias.',
    exemplos: [
      'Substantivo: escola, amizade, Brasil',
      'Adjetivo: bonito, difícil, corajoso',
      'Verbo: estudar, ser, chover',
      'Advérbio: ontem, aqui, rapidamente',
    ],
    icon: Icons.category_outlined,
  ),
  Conteudo(
    titulo: 'Pontuação',
    categoria: 'Sintaxe',
    resumo: 'Aprenda a usar vírgula, ponto, dois-pontos e outros sinais.',
    texto:
        'A pontuação ajuda a organizar as ideias e a indicar pausas, relações e intenções no texto. A vírgula pode separar elementos de uma enumeração, o vocativo e algumas estruturas sintáticas, mas não deve separar sujeito e predicado sem justificativa.',
    exemplos: [
      'Enumeração: Comprei arroz, feijão e macarrão.',
      'Vocativo: Pedro, venha aqui!',
      'Erro comum: O professor, explicou a matéria. (não separe sujeito e verbo)',
    ],
    icon: Icons.format_quote_outlined,
  ),
  Conteudo(
    titulo: 'Acentuação',
    categoria: 'Ortografia',
    resumo: 'Revise as principais regras de acentuação gráfica.',
    texto:
        'A acentuação gráfica segue regras relacionadas à posição da sílaba tônica e às terminações das palavras. Oxítonas, paroxítonas e proparoxítonas possuem regras próprias. Todas as proparoxítonas são acentuadas.',
    exemplos: [
      'Oxítonas: café, você, armazém',
      'Paroxítonas: lápis, fácil, açúcar',
      'Proparoxítonas (todas acentuadas): lâmpada, árvore, música',
    ],
    icon: Icons.spellcheck_outlined,
  ),
  Conteudo(
    titulo: 'Concordância',
    categoria: 'Sintaxe',
    resumo: 'Estude concordância verbal e nominal com exemplos.',
    texto:
        'Concordância é a relação entre palavras de uma oração. Na concordância verbal, o verbo se relaciona com o sujeito. Na nominal, artigos, adjetivos e outros termos concordam com o substantivo em gênero e número.',
    exemplos: [
      'Verbal: Os alunos chegaram cedo.',
      'Nominal: As provas difíceis.',
      'Verbo impessoal: Faz dois anos que moro aqui.',
    ],
    icon: Icons.link_outlined,
  ),
  Conteudo(
    titulo: 'Regência',
    categoria: 'Sintaxe',
    resumo: 'Entenda a relação entre verbos, nomes e seus complementos.',
    texto:
        'Regência estuda a relação de dependência entre palavras e a necessidade de determinados complementos ou preposições. É importante observar a norma-padrão em contextos formais.',
    exemplos: [
      'Assistir (no sentido de ver) pede “a”: Assisti ao jogo.',
      'Preferir: Prefiro suco a refrigerante.',
      'Obedecer pede “a”: Obedeça às regras.',
    ],
    icon: Icons.account_tree_outlined,
  ),
];

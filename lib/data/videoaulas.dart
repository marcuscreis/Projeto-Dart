class Videoaula {
  final String titulo;
  final String descricao;
  final String url;

  const Videoaula({
    required this.titulo,
    required this.descricao,
    required this.url,
  });
}

/// Os links abrem uma busca no YouTube. Troque pelos vídeos escolhidos para o trabalho.
const videoaulas = <Videoaula>[
  Videoaula(
    titulo: 'Classes Gramaticais',
    descricao: 'Uma revisão das principais classes de palavras.',
    url: 'https://www.youtube.com/results?search_query=classes+gramaticais',
  ),
  Videoaula(
    titulo: 'Pontuação',
    descricao: 'Aprenda os principais sinais de pontuação.',
    url:
        'https://www.youtube.com/results?search_query=pontuacao+lingua+portuguesa',
  ),
  Videoaula(
    titulo: 'Acentuação',
    descricao: 'Regras para oxítonas, paroxítonas e proparoxítonas.',
    url: 'https://www.youtube.com/results?search_query=acentuacao+grafica',
  ),
  Videoaula(
    titulo: 'Concordância',
    descricao: 'Concordância verbal e nominal explicada.',
    url:
        'https://www.youtube.com/results?search_query=concordancia+verbal+nominal',
  ),
  Videoaula(
    titulo: 'Regência',
    descricao: 'Regência verbal e nominal com exemplos do dia a dia.',
    url: 'https://www.youtube.com/results?search_query=regencia+verbal',
  ),
];

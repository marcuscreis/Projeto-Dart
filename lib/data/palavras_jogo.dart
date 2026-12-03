/// Palavras do jogo "Classe Certa". Escolhemos palavras que, sozinhas,
/// têm uma classe clara (sem depender da frase).
enum ClassePalavra {
  substantivo('Substantivo'),
  adjetivo('Adjetivo'),
  verbo('Verbo'),
  adverbio('Advérbio');

  const ClassePalavra(this.rotulo);
  final String rotulo;
}

class PalavraJogo {
  final String palavra;
  final ClassePalavra classe;

  const PalavraJogo(this.palavra, this.classe);
}

const palavrasJogo = <PalavraJogo>[
  // Substantivos
  PalavraJogo('escola', ClassePalavra.substantivo),
  PalavraJogo('amizade', ClassePalavra.substantivo),
  PalavraJogo('janela', ClassePalavra.substantivo),
  PalavraJogo('cidade', ClassePalavra.substantivo),
  PalavraJogo('livro', ClassePalavra.substantivo),
  PalavraJogo('professor', ClassePalavra.substantivo),
  PalavraJogo('felicidade', ClassePalavra.substantivo),
  PalavraJogo('caderno', ClassePalavra.substantivo),
  PalavraJogo('montanha', ClassePalavra.substantivo),
  PalavraJogo('coragem', ClassePalavra.substantivo),

  // Adjetivos
  PalavraJogo('bonito', ClassePalavra.adjetivo),
  PalavraJogo('inteligente', ClassePalavra.adjetivo),
  PalavraJogo('gentil', ClassePalavra.adjetivo),
  PalavraJogo('enorme', ClassePalavra.adjetivo),
  PalavraJogo('corajoso', ClassePalavra.adjetivo),
  PalavraJogo('delicioso', ClassePalavra.adjetivo),
  PalavraJogo('barulhento', ClassePalavra.adjetivo),
  PalavraJogo('preguiçoso', ClassePalavra.adjetivo),
  PalavraJogo('feliz', ClassePalavra.adjetivo),
  PalavraJogo('difícil', ClassePalavra.adjetivo),

  // Verbos
  PalavraJogo('correr', ClassePalavra.verbo),
  PalavraJogo('estudar', ClassePalavra.verbo),
  PalavraJogo('escrever', ClassePalavra.verbo),
  PalavraJogo('sorrir', ClassePalavra.verbo),
  PalavraJogo('viajar', ClassePalavra.verbo),
  PalavraJogo('construir', ClassePalavra.verbo),
  PalavraJogo('aprender', ClassePalavra.verbo),
  PalavraJogo('dormir', ClassePalavra.verbo),
  PalavraJogo('cantar', ClassePalavra.verbo),
  PalavraJogo('pensar', ClassePalavra.verbo),

  // Advérbios
  PalavraJogo('ontem', ClassePalavra.adverbio),
  PalavraJogo('rapidamente', ClassePalavra.adverbio),
  PalavraJogo('sempre', ClassePalavra.adverbio),
  PalavraJogo('nunca', ClassePalavra.adverbio),
  PalavraJogo('aqui', ClassePalavra.adverbio),
  PalavraJogo('devagar', ClassePalavra.adverbio),
  PalavraJogo('talvez', ClassePalavra.adverbio),
  PalavraJogo('cedo', ClassePalavra.adverbio),
  PalavraJogo('felizmente', ClassePalavra.adverbio),
  PalavraJogo('jamais', ClassePalavra.adverbio),
];

import '../data/questoes.dart';

/// O que o aluno escolheu no formulário "Montar simulado".
/// Esse objeto é enviado como argumento da rota de questões.
class SimuladoConfig {
  final Set<String> assuntos;
  final int quantidade;
  final bool embaralhar;
  final bool mostrarExplicacao;

  const SimuladoConfig({
    required this.assuntos,
    required this.quantidade,
    this.embaralhar = true,
    this.mostrarExplicacao = true,
  });

  /// Simulado com todos os assuntos (usado se a rota abrir sem argumentos).
  factory SimuladoConfig.padrao() {
    return SimuladoConfig(
      assuntos: questoes.map((q) => q.assunto).toSet(),
      quantidade: 5,
    );
  }

  /// Todas as questões de um assunto só, na ordem (botão "Praticar questões").
  factory SimuladoConfig.doAssunto(String assunto) {
    final total = questoes.where((q) => q.assunto == assunto).length;
    return SimuladoConfig(
      assuntos: {assunto},
      quantidade: total,
      embaralhar: false,
    );
  }

  List<Questao> montarLista() {
    final lista = questoes.where((q) => assuntos.contains(q.assunto)).toList();
    if (embaralhar) lista.shuffle();
    return lista.take(quantidade).toList();
  }
}

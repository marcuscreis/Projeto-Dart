import 'dart:math' as math;

/// CONCEITO (Interface Adaptativa): o app muda o layout conforme a largura.
///
///  compacta  → menos de 600 px  (celular em pé)       → menu embaixo
///  media     → 600 a 1023 px    (tablet, celular deitado) → menu lateral
///  expandida → 1024 px ou mais  (computador, tablet grande) → menu lateral aberto
enum TipoTela { compacta, media, expandida }

class Breakpoints {
  Breakpoints._();

  static const double media = 600;
  static const double expandida = 1024;

  /// Largura a partir da qual a tela de Conteúdos mostra lista e texto lado a lado.
  static const double ladoALado = 840;

  static TipoTela tipoDaTela(double largura) {
    if (largura >= expandida) return TipoTela.expandida;
    if (largura >= media) return TipoTela.media;
    return TipoTela.compacta;
  }

  /// Quantas colunas cabem numa grade, sabendo a largura mínima de cada item.
  static int colunas(
    double largura, {
    required double larguraMinimaItem,
    double espaco = 12,
    int maximo = 4,
  }) {
    final cabem = ((largura + espaco) / (larguraMinimaItem + espaco)).floor();
    return math.max(1, math.min(cabem, maximo));
  }
}

/// Regras de pontuação do jogo "Classe Certa".
/// Ficam separadas da tela para poderem ser testadas (test/app_test.dart).
///
/// Cada acerto vale 10 pontos. A cada 3 acertos seguidos, o acerto ganha
/// +5 de bônus, até no máximo +20.
///
///   sequência 1–2 → 10 | 3–5 → 15 | 6–8 → 20 | 9–11 → 25 | 12 ou mais → 30
int pontosPorAcerto(int sequencia) {
  final bonus = (sequencia ~/ 3) * 5;
  return 10 + (bonus > 20 ? 20 : bonus);
}

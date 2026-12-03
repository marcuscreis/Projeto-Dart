/// Nível do aluno. Ele muda o tempo do jogo "Classe Certa".
enum Nivel {
  iniciante('Iniciante', 60),
  intermediario('Intermediário', 45),
  avancado('Avançado', 30);

  const Nivel(this.rotulo, this.segundosDoJogo);
  final String rotulo;
  final int segundosDoJogo;

  /// Converte o texto salvo no aparelho de volta para o enum.
  static Nivel porNome(String? nome) {
    return Nivel.values.firstWhere(
      (n) => n.name == nome,
      orElse: () => Nivel.iniciante,
    );
  }
}

const cursos = <String>['Informática', 'Agropecuária', 'Alimentos', 'Outro'];

class Perfil {
  final String nome;
  final String email;
  final String curso;
  final Nivel nivel;
  final int metaDiaria;
  final bool vibrarNoJogo;

  const Perfil({
    required this.nome,
    required this.email,
    required this.curso,
    required this.nivel,
    required this.metaDiaria,
    required this.vibrarNoJogo,
  });

  static const padrao = Perfil(
    nome: 'Aluno',
    email: '',
    curso: 'Informática',
    nivel: Nivel.iniciante,
    metaDiaria: 10,
    vibrarNoJogo: true,
  );

  String get primeiroNome {
    final partes = nome.trim().split(RegExp(r'\s+'));
    return partes.first.isEmpty ? 'Aluno' : partes.first;
  }

  /// Iniciais para o avatar: "Marcus Reis" → "MR".
  String get iniciais {
    final partes =
        nome.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (partes.isEmpty) return 'A';
    if (partes.length == 1) return partes.first[0].toUpperCase();
    return (partes.first[0] + partes.last[0]).toUpperCase();
  }

  Perfil copyWith({
    String? nome,
    String? email,
    String? curso,
    Nivel? nivel,
    int? metaDiaria,
    bool? vibrarNoJogo,
  }) {
    return Perfil(
      nome: nome ?? this.nome,
      email: email ?? this.email,
      curso: curso ?? this.curso,
      nivel: nivel ?? this.nivel,
      metaDiaria: metaDiaria ?? this.metaDiaria,
      vibrarNoJogo: vibrarNoJogo ?? this.vibrarNoJogo,
    );
  }
}

// Testes da lógica do app (rode com: flutter test).
// O nome do arquivo é widget_test.dart para o "flutter create ." não criar
// o teste padrão do contador, que não existe neste app.
import 'package:flutter_test/flutter_test.dart';
import 'package:gramatica_facil/core/utils/validadores.dart';
import 'package:gramatica_facil/data/conteudos.dart';
import 'package:gramatica_facil/data/questoes.dart';
import 'package:gramatica_facil/models/perfil.dart';
import 'package:gramatica_facil/models/simulado_config.dart';
import 'package:gramatica_facil/presentation/pages/jogo/regras_jogo.dart';
import 'package:gramatica_facil/state/app_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Validadores', () {
    test('nome', () {
      expect(Validadores.nome(''), isNotNull);
      expect(Validadores.nome('  '), isNotNull);
      expect(Validadores.nome('Al'), isNotNull);
      expect(Validadores.nome('Ana'), isNull);
    });

    test('e-mail opcional', () {
      expect(Validadores.emailOpcional(''), isNull);
      expect(Validadores.emailOpcional('aluno@ifsuldeminas.edu.br'), isNull);
      expect(Validadores.emailOpcional('aluno.com'), isNotNull);
      expect(Validadores.emailOpcional('aluno@'), isNotNull);
    });
  });

  test('pontuação do jogo dá bônus por sequência', () {
    expect(pontosPorAcerto(1), 10);
    expect(pontosPorAcerto(2), 10);
    expect(pontosPorAcerto(3), 15);
    expect(pontosPorAcerto(6), 20);
    expect(pontosPorAcerto(12), 30);
    expect(pontosPorAcerto(40), 30);
  });

  group('Dados', () {
    test('toda questão pertence a um conteúdo que existe', () {
      final titulos = conteudos.map((c) => c.titulo).toSet();
      for (final q in questoes) {
        expect(titulos, contains(q.assunto), reason: q.pergunta);
      }
    });

    test('a alternativa correta existe', () {
      for (final q in questoes) {
        expect(q.correta, inInclusiveRange(0, q.alternativas.length - 1));
      }
    });

    test('simulado respeita assunto e quantidade', () {
      const config = SimuladoConfig(assuntos: {'Regência'}, quantidade: 2);
      final lista = config.montarLista();
      expect(lista.length, 2);
      expect(lista.every((q) => q.assunto == 'Regência'), isTrue);
    });
  });

  group('AppController', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('conta respostas e calcula aproveitamento', () async {
      final app = AppController();
      await app.carregar();

      app.registrarResposta(acertou: true);
      app.registrarResposta(acertou: true);
      app.registrarResposta(acertou: false);

      expect(app.questoesRespondidas, 3);
      expect(app.acertos, 2);
      expect(app.respondidasHoje, 3);
      expect(app.aproveitamento, closeTo(0.667, 0.001));
    });

    test('marca conteúdo como estudado e desmarca', () async {
      final app = AppController();
      await app.carregar();

      app.alternarEstudado('Pontuação');
      expect(app.foiEstudado('Pontuação'), isTrue);
      expect(app.progressoConteudos, 1 / conteudos.length);

      app.alternarEstudado('Pontuação');
      expect(app.foiEstudado('Pontuação'), isFalse);
    });

    test('recorde só muda quando a pontuação é maior', () async {
      final app = AppController();
      await app.carregar();

      expect(app.registrarPontuacaoJogo(50), isTrue);
      expect(app.registrarPontuacaoJogo(30), isFalse);
      expect(app.recordeJogo, 50);
    });

    test('perfil salvo é lido de novo', () async {
      final app = AppController();
      await app.carregar();
      app.salvarPerfil(
        app.perfil.copyWith(nome: 'Maria Souza', nivel: Nivel.avancado),
      );
      await Future<void>.delayed(Duration.zero);

      final outro = AppController();
      await outro.carregar();
      expect(outro.perfil.nome, 'Maria Souza');
      expect(outro.perfil.iniciais, 'MS');
      expect(outro.perfil.nivel, Nivel.avancado);
    });
  });
}

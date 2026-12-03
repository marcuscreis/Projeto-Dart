import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/palavras_jogo.dart';
import '../../../state/app_scope.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';
import '../../widgets/stat_card.dart';
import 'regras_jogo.dart';

/// CONCEITO (Desenvolvendo um Jogo): o jogo tem 3 fases (início, jogando, fim),
/// um Timer que conta o tempo, pontuação com bônus por sequência e recorde salvo.
enum _Fase { inicio, jogando, fim }

class JogoPage extends StatefulWidget {
  const JogoPage({super.key});

  @override
  State<JogoPage> createState() => _JogoPageState();
}

class _JogoPageState extends State<JogoPage> {
  final _sorteio = math.Random();

  _Fase _fase = _Fase.inicio;
  List<PalavraJogo> _fila = [];
  PalavraJogo? _atual;

  int _pontos = 0;
  int _acertos = 0;
  int _erros = 0;
  int _sequencia = 0;
  int _maiorSequencia = 0;
  bool _novoRecorde = false;

  int _duracaoMs = 45000;
  int _restanteMs = 45000;

  bool? _ultimoAcerto; // null = sem feedback na tela
  String _mensagem = '';
  bool _vibrar = true;

  Timer? _relogio;
  Timer? _timerFeedback;

  @override
  void dispose() {
    // Sempre cancele os Timers, senão eles continuam rodando depois que a
    // tela fecha e chamam setState numa tela que não existe mais.
    _relogio?.cancel();
    _timerFeedback?.cancel();
    super.dispose();
  }

  void _comecar() {
    final app = AppScope.read(context);
    _vibrar = app.perfil.vibrarNoJogo;
    _relogio?.cancel();
    _timerFeedback?.cancel();

    setState(() {
      _duracaoMs = app.perfil.nivel.segundosDoJogo * 1000;
      _restanteMs = _duracaoMs;
      _pontos = 0;
      _acertos = 0;
      _erros = 0;
      _sequencia = 0;
      _maiorSequencia = 0;
      _novoRecorde = false;
      _ultimoAcerto = null;
      _mensagem = '';
      _fila = [];
      _atual = null;
      _proximaPalavra();
      _fase = _Fase.jogando;
    });

    // A cada 100 ms tiramos 100 ms do tempo restante.
    _relogio = Timer.periodic(const Duration(milliseconds: 100), (_) {
      if (!mounted) return;
      setState(() => _restanteMs -= 100);
      if (_restanteMs <= 0) _terminar();
    });
  }

  void _proximaPalavra() {
    if (_fila.isEmpty) {
      _fila = List.of(palavrasJogo)..shuffle(_sorteio);
    }
    var proxima = _fila.removeLast();
    // Evita mostrar a mesma palavra duas vezes seguidas.
    if (proxima == _atual && _fila.isNotEmpty) {
      _fila.insert(0, proxima);
      proxima = _fila.removeLast();
    }
    _atual = proxima;
  }

  void _responder(ClassePalavra escolha) {
    final palavra = _atual;
    if (_fase != _Fase.jogando || palavra == null) return;

    final acertou = escolha == palavra.classe;
    setState(() {
      if (acertou) {
        _acertos++;
        _sequencia++;
        _maiorSequencia = math.max(_maiorSequencia, _sequencia);
        final ganho = pontosPorAcerto(_sequencia);
        _pontos += ganho;
        _mensagem = _sequencia >= 3
            ? '+$ganho  🔥 $_sequencia seguidas'
            : '+$ganho';
      } else {
        _erros++;
        _sequencia = 0;
        _mensagem =
            '“${palavra.palavra}” é ${palavra.classe.rotulo.toLowerCase()}';
      }
      _ultimoAcerto = acertou;
      _proximaPalavra();
    });

    if (!acertou && _vibrar) HapticFeedback.mediumImpact();

    // Apaga o feedback colorido depois de um tempinho.
    _timerFeedback?.cancel();
    _timerFeedback = Timer(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _ultimoAcerto = null);
    });
  }

  void _terminar() {
    _relogio?.cancel();
    _timerFeedback?.cancel();
    final recorde = AppScope.read(context).registrarPontuacaoJogo(_pontos);
    setState(() {
      _restanteMs = 0;
      _novoRecorde = recorde;
      _ultimoAcerto = null;
      _fase = _Fase.fim;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jogo: Classe Certa')),
      body: switch (_fase) {
        _Fase.inicio => _telaInicio(),
        _Fase.jogando => _telaJogando(),
        _Fase.fim => _telaFim(),
      },
    );
  }

  // ---------------- Fase 1: início ----------------

  Widget _telaInicio() {
    final app = AppScope.of(context);
    final nivel = app.perfil.nivel;

    return PaginaAdaptativa(
      larguraMaxima: 600,
      children: [
        const SizedBox(height: 12),
        const Icon(Icons.sports_esports, size: 72, color: AppColors.secondary),
        const SizedBox(height: 12),
        Text(
          'Classe Certa',
          textAlign: TextAlign.center,
          style: TextStyles.title,
        ),
        const SizedBox(height: 20),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Como jogar', style: TextStyles.heading),
              const SizedBox(height: 10),
              Text(
                '1. Aparece uma palavra.\n'
                '2. Toque na classe gramatical certa.\n'
                '3. Cada acerto vale 10 pontos. Acertos seguidos dão bônus.\n'
                '4. Você tem ${nivel.segundosDoJogo} segundos '
                '(nível ${nivel.rotulo}, dá para mudar no Perfil).',
                style: TextStyles.body,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          app.recordeJogo > 0
              ? 'Seu recorde: ${app.recordeJogo} pontos'
              : 'Você ainda não tem recorde. Bora?',
          textAlign: TextAlign.center,
          style: TextStyles.subtitle,
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 56,
          child: FilledButton.icon(
            onPressed: _comecar,
            icon: const Icon(Icons.play_arrow),
            label: const Text('Começar'),
          ),
        ),
      ],
    );
  }

  // ---------------- Fase 2: jogando ----------------

  Widget _telaJogando() {
    final palavra = _atual;
    if (palavra == null) return const SizedBox.shrink();

    final segundos = (_restanteMs / 1000).ceil();
    final acabando = segundos <= 5;

    Color corDoCartao = Colors.white;
    Color corDaBorda = AppColors.border;
    if (_ultimoAcerto == true) {
      corDoCartao = AppColors.success.withValues(alpha: .12);
      corDaBorda = AppColors.success;
    } else if (_ultimoAcerto == false) {
      corDoCartao = AppColors.error.withValues(alpha: .10);
      corDaBorda = AppColors.error;
    }

    return PaginaAdaptativa(
      larguraMaxima: 720,
      children: [
        Row(
          children: [
            _Placar(icone: Icons.star, texto: '$_pontos pts'),
            const SizedBox(width: 8),
            _Placar(
              icone: Icons.local_fire_department,
              texto: '$_sequencia',
            ),
            const Spacer(),
            Icon(
              Icons.timer_outlined,
              color: acabando ? AppColors.error : AppColors.textSecondary,
            ),
            const SizedBox(width: 4),
            Text(
              '${segundos}s',
              style: TextStyles.heading.copyWith(
                color: acabando ? AppColors.error : AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LinearProgressIndicator(
          value: (_restanteMs / _duracaoMs).clamp(0.0, 1.0).toDouble(),
          minHeight: 8,
          borderRadius: BorderRadius.circular(10),
          color: acabando ? AppColors.error : AppColors.secondary,
          backgroundColor: AppColors.border,
        ),
        const SizedBox(height: 24),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
          decoration: BoxDecoration(
            color: corDoCartao,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: corDaBorda, width: 1.5),
          ),
          child: Column(
            children: [
              Text('Qual é a classe desta palavra?', style: TextStyles.small),
              const SizedBox(height: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animacao) => ScaleTransition(
                  scale: animacao,
                  child: child,
                ),
                child: Text(
                  palavra.palavra,
                  // A key muda a cada resposta, então a animação sempre roda.
                  key: ValueKey(_acertos + _erros),
                  textAlign: TextAlign.center,
                  style: TextStyles.title.copyWith(fontSize: 38),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 44,
          child: Center(
            child: Text(
              _ultimoAcerto == null ? '' : _mensagem,
              textAlign: TextAlign.center,
              style: TextStyles.body.copyWith(
                fontWeight: FontWeight.w600,
                color: _ultimoAcerto == true
                    ? AppColors.success
                    : AppColors.error,
              ),
            ),
          ),
        ),

        // CONCEITO (Interface Adaptativa): botões em 2 colunas no celular
        // e em 4 colunas (uma linha só) quando a tela é larga.
        LayoutBuilder(
          builder: (context, constraints) {
            final colunas = constraints.maxWidth >= 560 ? 4 : 2;
            const espaco = 12.0;
            final largura =
                ((constraints.maxWidth - espaco * (colunas - 1)) / colunas)
                    .floorToDouble();
            return Wrap(
              spacing: espaco,
              runSpacing: espaco,
              children: [
                for (final classe in ClassePalavra.values)
                  SizedBox(
                    width: largura,
                    height: 64,
                    child: FilledButton.tonal(
                      onPressed: () => _responder(classe),
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: Text(
                        classe.rotulo,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  // ---------------- Fase 3: fim ----------------

  Widget _telaFim() {
    final recorde = AppScope.of(context).recordeJogo;
    final total = _acertos + _erros;
    final precisao = total == 0 ? 0 : (_acertos / total * 100).round();

    return PaginaAdaptativa(
      larguraMaxima: 600,
      children: [
        const SizedBox(height: 12),
        Icon(
          _novoRecorde ? Icons.emoji_events : Icons.flag,
          size: 72,
          color: _novoRecorde ? AppColors.warning : AppColors.primary,
        ),
        const SizedBox(height: 8),
        Text(
          _novoRecorde ? 'Novo recorde!' : 'Fim de jogo!',
          textAlign: TextAlign.center,
          style: TextStyles.title,
        ),
        const SizedBox(height: 4),
        Text(
          '$_pontos pontos',
          textAlign: TextAlign.center,
          style: TextStyles.title.copyWith(
            fontSize: 40,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 20),
        GradeAdaptativa(
          larguraMinimaItem: 120,
          maxColunas: 4,
          children: [
            StatCard(valor: '$_acertos', rotulo: 'Acertos'),
            StatCard(valor: '$_erros', rotulo: 'Erros'),
            StatCard(valor: '$precisao%', rotulo: 'Precisão'),
            StatCard(valor: '$_maiorSequencia', rotulo: 'Maior sequência'),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Recorde: $recorde pontos',
          textAlign: TextAlign.center,
          style: TextStyles.subtitle,
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 52,
          child: FilledButton.icon(
            onPressed: _comecar,
            icon: const Icon(Icons.replay),
            label: const Text('Jogar de novo'),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Voltar'),
        ),
      ],
    );
  }
}

class _Placar extends StatelessWidget {
  final IconData icone;
  final String texto;

  const _Placar({required this.icone, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: .10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, size: 18, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(
            texto,
            style: TextStyles.small.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

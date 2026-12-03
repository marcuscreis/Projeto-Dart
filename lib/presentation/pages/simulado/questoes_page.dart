import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/questoes.dart';
import '../../../models/simulado_config.dart';
import '../../../routes/app_routes.dart';
import '../../../state/app_scope.dart';
import '../../widgets/layout_adaptativo.dart';
import 'resultado_page.dart';

class QuestoesPage extends StatefulWidget {
  /// Recebida como argumento da rota (veja ConfigurarSimuladoPage._comecar).
  final SimuladoConfig config;

  const QuestoesPage({super.key, required this.config});

  @override
  State<QuestoesPage> createState() => _QuestoesPageState();
}

class _QuestoesPageState extends State<QuestoesPage> {
  late final List<Questao> lista;
  final List<Questao> erradas = [];
  int atual = 0;
  int? selecionada;
  int acertos = 0;
  bool respondeu = false;

  @override
  void initState() {
    super.initState();
    final montada = widget.config.montarLista();
    lista = montada.isEmpty ? List.of(questoes) : montada;
  }

  void responder(int index) {
    if (respondeu) return;
    final acertou = index == lista[atual].correta;
    setState(() {
      selecionada = index;
      respondeu = true;
      if (acertou) {
        acertos++;
      } else {
        erradas.add(lista[atual]);
      }
    });
    AppScope.read(context).registrarResposta(acertou: acertou);
  }

  void proxima() {
    if (atual == lista.length - 1) {
      // pushReplacementNamed troca esta tela pelo resultado. Assim, o botão
      // voltar do resultado não volta para uma prova já terminada.
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.resultado,
        arguments: ResultadoArgs(
          acertos: acertos,
          total: lista.length,
          erradas: erradas,
          config: widget.config,
        ),
      );
      return;
    }

    setState(() {
      atual++;
      selecionada = null;
      respondeu = false;
    });
  }

  /// Pergunta antes de sair no meio do simulado.
  Future<void> _confirmarSaida() async {
    final sair = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sair do simulado?'),
        content: const Text('Seu progresso neste simulado será perdido.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Continuar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sair'),
          ),
        ],
      ),
    );
    if (sair == true && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final q = lista[atual];
    final comecou = atual > 0 || respondeu;

    // CONCEITO (Navegação): PopScope intercepta o botão/gesto de voltar.
    return PopScope(
      canPop: !comecou,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _confirmarSaida();
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Questão ${atual + 1} de ${lista.length}')),
        body: PaginaAdaptativa(
          larguraMaxima: 720,
          children: [
            LinearProgressIndicator(
              value: (atual + 1) / lista.length,
              minHeight: 7,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 24),
            Text(
              q.assunto,
              style: TextStyles.small.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(q.pergunta, style: TextStyles.heading),
            const SizedBox(height: 20),
            for (var i = 0; i < q.alternativas.length; i++)
              _Alternativa(
                letra: String.fromCharCode(65 + i),
                texto: q.alternativas[i],
                respondeu: respondeu,
                correta: i == q.correta,
                escolhida: i == selecionada,
                onTap: () => responder(i),
              ),
            if (respondeu) ...[
              const SizedBox(height: 8),
              if (widget.config.mostrarExplicacao)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: (selecionada == q.correta
                            ? AppColors.success
                            : AppColors.error)
                        .withValues(alpha: .08),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(q.explicacao, style: TextStyles.body),
                ),
              const SizedBox(height: 18),
              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: proxima,
                  child: Text(
                    atual == lista.length - 1
                        ? 'Ver resultado'
                        : 'Próxima questão',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Alternativa extends StatelessWidget {
  final String letra;
  final String texto;
  final bool respondeu;
  final bool correta;
  final bool escolhida;
  final VoidCallback onTap;

  const _Alternativa({
    required this.letra,
    required this.texto,
    required this.respondeu,
    required this.correta,
    required this.escolhida,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color? fundo;
    Color? borda;

    if (respondeu && correta) {
      fundo = AppColors.success.withValues(alpha: .10);
      borda = AppColors.success;
    } else if (respondeu && escolhida) {
      fundo = AppColors.error.withValues(alpha: .10);
      borda = AppColors.error;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: fundo ?? Colors.white,
        borderRadius: BorderRadius.circular(17),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(17),
          child: Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17),
              border: Border.all(
                color: borda ?? AppColors.border,
                width: borda != null ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundColor:
                      (borda ?? AppColors.border).withValues(alpha: .35),
                  child: Text(
                    letra,
                    style: TextStyles.small.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(texto, style: TextStyles.body)),
                if (respondeu && correta)
                  const Icon(Icons.check_circle, color: AppColors.success),
                if (respondeu && escolhida && !correta)
                  const Icon(Icons.cancel, color: AppColors.error),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

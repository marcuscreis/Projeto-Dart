import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/questoes.dart';
import '../../../models/simulado_config.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';

/// Dados que a tela de questões manda para a tela de resultado.
class ResultadoArgs {
  final int acertos;
  final int total;
  final List<Questao> erradas;
  final SimuladoConfig config;

  const ResultadoArgs({
    required this.acertos,
    required this.total,
    required this.erradas,
    required this.config,
  });
}

class ResultadoPage extends StatelessWidget {
  final ResultadoArgs args;

  const ResultadoPage({super.key, required this.args});

  String get _mensagem {
    final nota = args.total == 0 ? 0 : args.acertos / args.total;
    if (nota == 1) return 'Perfeito! Você acertou tudo. 🏆';
    if (nota >= .7) return 'Muito bem! Só alguns detalhes para revisar.';
    if (nota >= .4) return 'Bom começo. Revise os erros abaixo.';
    return 'Vale a pena reler os conteúdos e tentar de novo.';
  }

  @override
  Widget build(BuildContext context) {
    final porcentagem =
        args.total == 0 ? 0 : (args.acertos / args.total * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Resultado')),
      body: PaginaAdaptativa(
        larguraMaxima: 720,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Text(
                  '${args.acertos} de ${args.total}',
                  style: TextStyles.title.copyWith(
                    color: Colors.white,
                    fontSize: 38,
                  ),
                ),
                Text(
                  '$porcentagem% de acertos',
                  style: TextStyles.subtitle.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 12),
                Text(
                  _mensagem,
                  textAlign: TextAlign.center,
                  style: TextStyles.body.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          if (args.erradas.isNotEmpty) ...[
            const SizedBox(height: 28),
            Text('Revise estas questões', style: TextStyles.heading),
            const SizedBox(height: 12),
            for (final q in args.erradas)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.assunto,
                        style: TextStyles.small.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(q.pergunta, style: TextStyles.body),
                      const SizedBox(height: 8),
                      Text(
                        'Resposta certa: ${q.alternativas[q.correta]}',
                        style: TextStyles.body.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(q.explicacao, style: TextStyles.small),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(
                onPressed: () => Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.questoes,
                  arguments: args.config,
                ),
                icon: const Icon(Icons.refresh),
                label: const Text('Refazer'),
              ),
              OutlinedButton.icon(
                onPressed: () => Navigator.popUntil(
                  context,
                  ModalRoute.withName(AppRoutes.inicio),
                ),
                icon: const Icon(Icons.home_outlined),
                label: const Text('Voltar ao início'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

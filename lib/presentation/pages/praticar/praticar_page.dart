import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../routes/app_routes.dart';
import '../../../state/app_scope.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';
import '../../widgets/section_title.dart';
import '../../widgets/stat_card.dart';

class PraticarPage extends StatelessWidget {
  const PraticarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    return PaginaAdaptativa(
      children: [
        Text('Praticar', style: TextStyles.title),
        const SizedBox(height: 4),
        Text('Treine com questões ou jogando.', style: TextStyles.subtitle),
        const SizedBox(height: 20),
        GradeAdaptativa(
          larguraMinimaItem: 300,
          maxColunas: 2,
          children: [
            _CartaoAtividade(
              icone: Icons.quiz,
              cor: AppColors.primary,
              titulo: 'Simulado personalizado',
              texto: 'Escolha os assuntos e quantas questões quer responder.',
              botao: 'Montar simulado',
              onTap: () => Navigator.pushNamed(context, AppRoutes.simulado),
            ),
            _CartaoAtividade(
              icone: Icons.sports_esports,
              cor: AppColors.secondary,
              titulo: 'Jogo: Classe Certa',
              texto: app.recordeJogo > 0
                  ? 'Classifique palavras contra o relógio. Seu recorde: ${app.recordeJogo} pontos.'
                  : 'Classifique palavras contra o relógio e bata seu recorde.',
              botao: 'Jogar',
              onTap: () => Navigator.pushNamed(context, AppRoutes.jogo),
            ),
          ],
        ),
        const SizedBox(height: 28),
        const SectionTitle(title: 'Seu desempenho'),
        const SizedBox(height: 14),
        GradeAdaptativa(
          larguraMinimaItem: 130,
          maxColunas: 4,
          children: [
            StatCard(
              valor: '${app.questoesRespondidas}',
              rotulo: 'Questões respondidas',
            ),
            StatCard(valor: '${app.acertos}', rotulo: 'Acertos'),
            StatCard(
              valor: '${(app.aproveitamento * 100).round()}%',
              rotulo: 'Aproveitamento',
            ),
            StatCard(valor: '${app.recordeJogo}', rotulo: 'Recorde no jogo'),
          ],
        ),
      ],
    );
  }
}

class _CartaoAtividade extends StatelessWidget {
  final IconData icone;
  final Color cor;
  final String titulo;
  final String texto;
  final String botao;
  final VoidCallback onTap;

  const _CartaoAtividade({
    required this.icone,
    required this.cor,
    required this.titulo,
    required this.texto,
    required this.botao,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cor.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icone, color: cor, size: 30),
          ),
          const SizedBox(height: 14),
          Text(titulo, style: TextStyles.heading.copyWith(fontSize: 17)),
          const SizedBox(height: 6),
          Text(texto, style: TextStyles.small),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: onTap,
            style: FilledButton.styleFrom(backgroundColor: cor),
            child: Text(botao),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/conteudos.dart';
import '../../../routes/app_routes.dart';
import '../../../state/app_scope.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';
import '../../widgets/section_title.dart';

class HomePage extends StatelessWidget {
  /// Função recebida do MainShell para trocar de aba (atalhos).
  final ValueChanged<int> onIrParaAba;

  const HomePage({super.key, required this.onIrParaAba});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    // Sugere o primeiro conteúdo que ainda não foi estudado.
    final proximo = conteudos.firstWhere(
      (c) => !app.foiEstudado(c.titulo),
      orElse: () => conteudos.first,
    );

    return PaginaAdaptativa(
      children: [
        Text('Olá, ${app.perfil.primeiroNome}! 👋', style: TextStyles.title),
        const SizedBox(height: 4),
        Text('Vamos estudar Gramática?', style: TextStyles.subtitle),
        const SizedBox(height: 22),

        // No celular os dois cartões ficam um embaixo do outro;
        // no tablet/computador ficam lado a lado.
        GradeAdaptativa(
          larguraMinimaItem: 300,
          maxColunas: 2,
          children: [
            _CartaoProgresso(
              valor: app.progressoConteudos,
              estudados: app.conteudosEstudados,
              total: conteudos.length,
            ),
            _CartaoMeta(
              respondidas: app.respondidasHoje,
              meta: app.perfil.metaDiaria,
              progresso: app.progressoMeta,
            ),
          ],
        ),
        const SizedBox(height: 28),
        const SectionTitle(title: 'Acesso rápido'),
        const SizedBox(height: 14),
        GradeAdaptativa(
          larguraMinimaItem: 140,
          maxColunas: 4,
          children: [
            _Atalho(
              icone: Icons.menu_book,
              rotulo: 'Conteúdos',
              onTap: () => onIrParaAba(1),
            ),
            _Atalho(
              icone: Icons.quiz,
              rotulo: 'Simulado',
              onTap: () => Navigator.pushNamed(context, AppRoutes.simulado),
            ),
            _Atalho(
              icone: Icons.sports_esports,
              rotulo: 'Jogo',
              onTap: () => Navigator.pushNamed(context, AppRoutes.jogo),
            ),
            _Atalho(
              icone: Icons.play_circle,
              rotulo: 'Vídeos',
              onTap: () => onIrParaAba(3),
            ),
          ],
        ),
        const SizedBox(height: 28),
        const SectionTitle(title: 'Continue estudando'),
        const SizedBox(height: 14),
        AppCard(
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.conteudo,
            arguments: proximo,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: .10),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(proximo.icon, color: AppColors.primary, size: 30),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      proximo.titulo,
                      style: TextStyles.heading.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      app.foiEstudado(proximo.titulo)
                          ? 'Você já estudou todos. Que tal revisar?'
                          : proximo.categoria,
                      style: TextStyles.small,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ],
    );
  }
}

class _CartaoProgresso extends StatelessWidget {
  final double valor;
  final int estudados;
  final int total;

  const _CartaoProgresso({
    required this.valor,
    required this.estudados,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Seu progresso',
            style: TextStyles.subtitle.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Text(
            '${(valor * 100).round()}%',
            style: TextStyles.title.copyWith(color: Colors.white, fontSize: 34),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: valor,
              minHeight: 8,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$estudados de $total conteúdos estudados',
            style: TextStyles.small.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _CartaoMeta extends StatelessWidget {
  final int respondidas;
  final int meta;
  final double progresso;

  const _CartaoMeta({
    required this.respondidas,
    required this.meta,
    required this.progresso,
  });

  @override
  Widget build(BuildContext context) {
    final bateu = respondidas >= meta;

    return AppCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Meta de hoje', style: TextStyles.subtitle),
          const SizedBox(height: 8),
          Text(
            '$respondidas / $meta',
            style: TextStyles.title.copyWith(
              color: bateu ? AppColors.success : AppColors.primary,
              fontSize: 34,
            ),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progresso,
            minHeight: 8,
            borderRadius: BorderRadius.circular(20),
            color: bateu ? AppColors.success : AppColors.primary,
            backgroundColor: AppColors.border,
          ),
          const SizedBox(height: 12),
          Text(
            bateu ? 'Meta batida! 🎉' : 'questões respondidas hoje',
            style: TextStyles.small,
          ),
        ],
      ),
    );
  }
}

class _Atalho extends StatelessWidget {
  final IconData icone;
  final String rotulo;
  final VoidCallback onTap;

  const _Atalho({
    required this.icone,
    required this.rotulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          Icon(icone, color: AppColors.primary, size: 30),
          const SizedBox(height: 9),
          Text(
            rotulo,
            style: TextStyles.small.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

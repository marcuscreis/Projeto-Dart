import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/conteudos.dart';
import '../../../models/simulado_config.dart';
import '../../../routes/app_routes.dart';
import '../../../state/app_scope.dart';
import '../../widgets/layout_adaptativo.dart';

/// Tela própria do conteúdo (usada no celular, aberta pela rota /conteudo).
class ConteudoDetalhePage extends StatelessWidget {
  final Conteudo conteudo;

  const ConteudoDetalhePage({super.key, required this.conteudo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(conteudo.titulo)),
      body: ConteudoDetalheView(conteudo: conteudo),
    );
  }
}

/// O texto do conteúdo, sem AppBar. Fica separado para ser usado em dois
/// lugares: na tela própria (celular) e ao lado da lista (tablet/computador).
class ConteudoDetalheView extends StatelessWidget {
  final Conteudo conteudo;

  const ConteudoDetalheView({super.key, required this.conteudo});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final estudado = app.foiEstudado(conteudo.titulo);

    return PaginaAdaptativa(
      larguraMaxima: 760,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: .08),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              Icon(conteudo.icon, size: 42, color: AppColors.primary),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      conteudo.categoria,
                      style: TextStyles.small.copyWith(color: AppColors.primary),
                    ),
                    Text(conteudo.titulo, style: TextStyles.heading),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text('Resumo', style: TextStyles.heading),
        const SizedBox(height: 8),
        Text(conteudo.resumo, style: TextStyles.body),
        const SizedBox(height: 24),
        Text('Conteúdo', style: TextStyles.heading),
        const SizedBox(height: 8),
        Text(conteudo.texto, style: TextStyles.body),
        const SizedBox(height: 24),
        Text('Exemplos', style: TextStyles.heading),
        const SizedBox(height: 8),
        for (final exemplo in conteudo.exemplos)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Icon(Icons.circle, size: 8, color: AppColors.primary),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(exemplo, style: TextStyles.body)),
              ],
            ),
          ),
        const SizedBox(height: 28),

        // Os dois botões ficam lado a lado se couber, ou um embaixo do outro.
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            estudado
                ? FilledButton.tonalIcon(
                    onPressed: () =>
                        AppScope.read(context).alternarEstudado(conteudo.titulo),
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Estudado'),
                  )
                : FilledButton.icon(
                    onPressed: () =>
                        AppScope.read(context).alternarEstudado(conteudo.titulo),
                    icon: const Icon(Icons.check),
                    label: const Text('Marcar como estudado'),
                  ),
            OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(
                context,
                AppRoutes.questoes,
                arguments: SimuladoConfig.doAssunto(conteudo.titulo),
              ),
              icon: const Icon(Icons.quiz_outlined),
              label: const Text('Praticar questões'),
            ),
          ],
        ),
      ],
    );
  }
}

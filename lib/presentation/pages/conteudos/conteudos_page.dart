import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/conteudos.dart';
import '../../../routes/app_routes.dart';
import '../../../state/app_scope.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';
import 'conteudo_detalhe_page.dart';

/// CONCEITO (Interface Adaptativa) – padrão "lista e detalhe":
///  - tela estreita: só a lista; tocar num item abre outra tela (rota).
///  - tela larga: lista à esquerda e o texto à direita, sem trocar de tela.
class ConteudosPage extends StatefulWidget {
  const ConteudosPage({super.key});

  @override
  State<ConteudosPage> createState() => _ConteudosPageState();
}

class _ConteudosPageState extends State<ConteudosPage> {
  Conteudo _selecionado = conteudos.first;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final ladoALado = constraints.maxWidth >= Breakpoints.ladoALado;

        if (!ladoALado) {
          return _ListaDeConteudos(
            onEscolher: (c) =>
                Navigator.pushNamed(context, AppRoutes.conteudo, arguments: c),
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 380,
              child: _ListaDeConteudos(
                selecionado: _selecionado,
                onEscolher: (c) => setState(() => _selecionado = c),
              ),
            ),
            const VerticalDivider(width: 1, thickness: 1),
            Expanded(
              // A key faz o detalhe voltar ao topo quando troca de conteúdo.
              child: ConteudoDetalheView(
                key: ValueKey(_selecionado.titulo),
                conteudo: _selecionado,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ListaDeConteudos extends StatelessWidget {
  final Conteudo? selecionado;
  final ValueChanged<Conteudo> onEscolher;

  const _ListaDeConteudos({this.selecionado, required this.onEscolher});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    return PaginaAdaptativa(
      larguraMaxima: 760,
      children: [
        Text('Conteúdos', style: TextStyles.title),
        const SizedBox(height: 4),
        Text('Escolha um assunto para estudar.', style: TextStyles.subtitle),
        const SizedBox(height: 20),
        for (final conteudo in conteudos)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AppCard(
              selecionado: conteudo == selecionado,
              onTap: () => onEscolher(conteudo),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: .10),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(conteudo.icon, color: AppColors.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          conteudo.titulo,
                          style: TextStyles.heading.copyWith(fontSize: 16),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          conteudo.categoria,
                          style: TextStyles.small.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          conteudo.resumo,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.small,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  app.foiEstudado(conteudo.titulo)
                      ? const Icon(Icons.check_circle, color: AppColors.success)
                      : const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

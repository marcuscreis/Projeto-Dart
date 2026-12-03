import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/conteudos.dart';
import '../../../models/perfil.dart';
import '../../../routes/app_routes.dart';
import '../../../state/app_scope.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';
import '../../widgets/stat_card.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  Future<void> _editarPerfil(BuildContext context) async {
    final app = AppScope.read(context);

    // CONCEITO (Navegação): abrimos o formulário e ESPERAMOS (await) ele
    // fechar. Se o aluno salvar, a tela de edição devolve o Perfil novo
    // com Navigator.pop(context, perfil).
    final resultado = await Navigator.pushNamed(
      context,
      AppRoutes.editarPerfil,
      arguments: app.perfil,
    );

    if (resultado is Perfil) {
      app.salvarPerfil(resultado);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Perfil atualizado!')),
        );
      }
    }
  }

  Future<void> _confirmarZerar(BuildContext context) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Zerar progresso?'),
        content: const Text(
          'Conteúdos estudados, questões respondidas e o recorde do jogo voltam para zero.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Zerar'),
          ),
        ],
      ),
    );
    if (confirmar == true && context.mounted) {
      AppScope.read(context).zerarProgresso();
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final perfil = app.perfil;

    return PaginaAdaptativa(
      larguraMaxima: 760,
      children: [
        Text('Meu perfil', style: TextStyles.title),
        const SizedBox(height: 22),
        Center(
          child: Container(
            width: 92,
            height: 92,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
            ),
            child: Text(
              perfil.iniciais,
              style: TextStyles.title.copyWith(color: Colors.white, fontSize: 32),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(perfil.nome, textAlign: TextAlign.center, style: TextStyles.heading),
        Text(
          '${perfil.curso} • ${perfil.nivel.rotulo}',
          textAlign: TextAlign.center,
          style: TextStyles.small,
        ),
        if (perfil.email.isNotEmpty)
          Text(perfil.email, textAlign: TextAlign.center, style: TextStyles.small),
        const SizedBox(height: 24),
        GradeAdaptativa(
          larguraMinimaItem: 130,
          maxColunas: 4,
          children: [
            StatCard(
              valor: '${app.questoesRespondidas}',
              rotulo: 'Questões',
              icone: Icons.quiz_outlined,
            ),
            StatCard(
              valor: '${(app.aproveitamento * 100).round()}%',
              rotulo: 'Aproveitamento',
              icone: Icons.trending_up,
            ),
            StatCard(
              valor: '${app.conteudosEstudados}/${conteudos.length}',
              rotulo: 'Conteúdos',
              icone: Icons.menu_book_outlined,
            ),
            StatCard(
              valor: '${app.recordeJogo}',
              rotulo: 'Recorde',
              icone: Icons.emoji_events_outlined,
            ),
          ],
        ),
        const SizedBox(height: 24),
        AppCard(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              _Opcao(
                icone: Icons.edit_outlined,
                titulo: 'Editar perfil',
                onTap: () => _editarPerfil(context),
              ),
              const Divider(height: 1),
              _Opcao(
                icone: Icons.info_outline,
                titulo: 'Sobre o aplicativo',
                onTap: () => Navigator.pushNamed(context, AppRoutes.sobre),
              ),
              const Divider(height: 1),
              _Opcao(
                icone: Icons.restart_alt,
                titulo: 'Zerar progresso',
                cor: AppColors.error,
                onTap: () => _confirmarZerar(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Opcao extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final VoidCallback onTap;
  final Color cor;

  const _Opcao({
    required this.icone,
    required this.titulo,
    required this.onTap,
    this.cor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icone, color: cor),
      title: Text(titulo, style: TextStyles.body),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }
}

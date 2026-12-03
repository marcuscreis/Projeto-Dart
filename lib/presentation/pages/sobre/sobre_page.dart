import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';

class _Conceito {
  final IconData icone;
  final String atividade;
  final String noApp;

  const _Conceito(this.icone, this.atividade, this.noApp);
}

const _conceitos = [
  _Conceito(
    Icons.devices,
    'Interface Adaptativa',
    'Menu embaixo no celular e menu lateral no tablet e no computador. '
        'Conteúdos com lista e texto lado a lado em tela larga. '
        'Grades que mudam o número de colunas (LayoutBuilder).',
  ),
  _Conceito(
    Icons.edit_note,
    'Widgets de Formulários',
    'Editar perfil: TextFormField com validação, DropdownMenu, ChoiceChip, '
        'Slider e Switch. Montar simulado: CheckboxListTile validado com Form.',
  ),
  _Conceito(
    Icons.alt_route,
    'Navegação com Flutter',
    'Rotas nomeadas, envio de argumentos entre telas, tela que devolve '
        'dados (editar perfil) e PopScope para confirmar a saída do simulado.',
  ),
  _Conceito(
    Icons.phone_android,
    'Device Preview Package',
    'Em modo debug o app abre dentro de vários aparelhos para testar os layouts.',
  ),
  _Conceito(
    Icons.extension,
    'Widgets e Pacotes Flutter',
    'google_fonts, url_launcher, shared_preferences, device_preview '
        'e flutter_launcher_icons.',
  ),
  _Conceito(
    Icons.badge_outlined,
    'Personalização do Nome e Ícone',
    'Nome "Gramática Fácil" e ícone próprio gerado com flutter_launcher_icons.',
  ),
  _Conceito(
    Icons.sports_esports,
    'Desenvolvendo um Jogo',
    'Jogo Classe Certa: Timer, pontuação com bônus por sequência e recorde salvo.',
  ),
];

class SobrePage extends StatelessWidget {
  const SobrePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre o aplicativo')),
      body: PaginaAdaptativa(
        larguraMaxima: 760,
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset('assets/icon/icon.png', width: 96, height: 96),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Gramática Fácil',
            textAlign: TextAlign.center,
            style: TextStyles.title,
          ),
          Text(
            'Versão 2.0 • Técnico em Informática – IFSULDEMINAS',
            textAlign: TextAlign.center,
            style: TextStyles.small,
          ),
          const SizedBox(height: 24),
          Text('O que usamos de cada atividade', style: TextStyles.heading),
          const SizedBox(height: 12),
          for (final c in _conceitos)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(c.icone, color: AppColors.primary),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.atividade,
                            style: TextStyles.heading.copyWith(fontSize: 15),
                          ),
                          const SizedBox(height: 4),
                          Text(c.noApp, style: TextStyles.small),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../conteudos/conteudos_page.dart';
import '../home/home_page.dart';
import '../perfil/perfil_page.dart';
import '../praticar/praticar_page.dart';
import '../videoaulas/videoaulas_page.dart';

class _Destino {
  final String rotulo;
  final IconData icone;
  final IconData iconeSelecionado;

  const _Destino(this.rotulo, this.icone, this.iconeSelecionado);
}

const _destinos = [
  _Destino('Início', Icons.home_outlined, Icons.home),
  _Destino('Conteúdos', Icons.menu_book_outlined, Icons.menu_book),
  _Destino('Praticar', Icons.sports_esports_outlined, Icons.sports_esports),
  _Destino('Vídeos', Icons.play_circle_outline, Icons.play_circle),
  _Destino('Perfil', Icons.person_outline, Icons.person),
];

/// Tela principal com as 5 abas.
///
/// CONCEITO (Interface Adaptativa): o menu muda conforme a largura.
///  - celular em pé ........ NavigationBar (menu embaixo)
///  - tablet / deitado ..... NavigationRail (menu lateral só com ícones e nomes)
///  - computador ........... NavigationRail aberto (ícone + nome lado a lado)
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _aba = 0;

  // Com essa chave, as abas não perdem o que estavam mostrando quando a
  // tela muda de layout (ex.: girar o celular).
  final _chaveDasAbas = GlobalKey();

  void _irPara(int aba) => setState(() => _aba = aba);

  @override
  Widget build(BuildContext context) {
    final abas = IndexedStack(
      key: _chaveDasAbas,
      index: _aba,
      children: [
        HomePage(onIrParaAba: _irPara),
        const ConteudosPage(),
        const PraticarPage(),
        const VideoaulasPage(),
        const PerfilPage(),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final tipo = Breakpoints.tipoDaTela(constraints.maxWidth);

        if (tipo == TipoTela.compacta) {
          return Scaffold(
            body: abas,
            bottomNavigationBar: NavigationBar(
              selectedIndex: _aba,
              onDestinationSelected: _irPara,
              destinations: [
                for (final d in _destinos)
                  NavigationDestination(
                    icon: Icon(d.icone),
                    selectedIcon: Icon(d.iconeSelecionado),
                    label: d.rotulo,
                  ),
              ],
            ),
          );
        }

        final expandido = tipo == TipoTela.expandida;
        // Celular deitado tem pouca altura: escondemos o logo e os nomes.
        final telaBaixa = constraints.maxHeight < 480;

        return Scaffold(
          body: Row(
            children: [
              SafeArea(
                right: false,
                child: NavigationRail(
                  extended: expandido && !telaBaixa,
                  selectedIndex: _aba,
                  onDestinationSelected: _irPara,
                  labelType: (expandido || telaBaixa)
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  leading: telaBaixa ? null : const _Logo(),
                  destinations: [
                    for (final d in _destinos)
                      NavigationRailDestination(
                        icon: Icon(d.icone),
                        selectedIcon: Icon(d.iconeSelecionado),
                        label: Text(d.rotulo),
                      ),
                  ],
                ),
              ),
              const VerticalDivider(width: 1, thickness: 1),
              Expanded(child: abas),
            ],
          ),
        );
      },
    );
  }
}

/// O ícone do app no topo do menu lateral.
class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset('assets/icon/icon.png', width: 40, height: 40),
      ),
    );
  }
}

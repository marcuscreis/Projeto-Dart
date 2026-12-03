import 'package:flutter/material.dart';

import '../../core/responsive/breakpoints.dart';

/// Página com rolagem que não deixa o conteúdo esticar demais.
///
/// CONCEITO (Interface Adaptativa): no celular o conteúdo ocupa a tela toda
/// (com 20 px de margem). Num monitor largo ele fica centralizado com no
/// máximo [larguraMaxima] de largura, para o texto não virar uma linha enorme.
class PaginaAdaptativa extends StatelessWidget {
  final List<Widget> children;
  final double larguraMaxima;

  const PaginaAdaptativa({
    super.key,
    required this.children,
    this.larguraMaxima = 900,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final sobra = (constraints.maxWidth - larguraMaxima) / 2;
          final lateral = sobra > 20 ? sobra : 20.0;

          // SingleChildScrollView + Column monta todos os itens de uma vez.
          // Isso é importante nos formulários: o Form só valida campos que
          // estão montados na tela.
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(lateral, 22, lateral, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          );
        },
      ),
    );
  }
}

/// Grade que escolhe sozinha o número de colunas pela largura disponível.
///
/// Ex.: com larguraMinimaItem = 300, um celular mostra 1 coluna,
/// um tablet 2 e um monitor 3.
class GradeAdaptativa extends StatelessWidget {
  final List<Widget> children;
  final double larguraMinimaItem;
  final int maxColunas;
  final double espaco;

  const GradeAdaptativa({
    super.key,
    required this.children,
    required this.larguraMinimaItem,
    this.maxColunas = 4,
    this.espaco = 12,
  });

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder dá a largura que ESTE widget tem (e não a da tela toda,
    // como o MediaQuery). Por isso a grade funciona até dentro do menu lateral.
    return LayoutBuilder(
      builder: (context, constraints) {
        final colunas = Breakpoints.colunas(
          constraints.maxWidth,
          larguraMinimaItem: larguraMinimaItem,
          espaco: espaco,
          maximo: maxColunas,
        );
        final larguraItem =
            ((constraints.maxWidth - espaco * (colunas - 1)) / colunas)
                .floorToDouble();

        return Wrap(
          spacing: espaco,
          runSpacing: espaco,
          children: [
            for (final item in children)
              SizedBox(width: larguraItem, child: item),
          ],
        );
      },
    );
  }
}

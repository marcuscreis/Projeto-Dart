import 'package:flutter/material.dart';

import '../data/conteudos.dart';
import '../models/perfil.dart';
import '../models/simulado_config.dart';
import '../presentation/pages/conteudos/conteudo_detalhe_page.dart';
import '../presentation/pages/jogo/jogo_page.dart';
import '../presentation/pages/perfil/editar_perfil_page.dart';
import '../presentation/pages/shell/main_shell.dart';
import '../presentation/pages/simulado/configurar_simulado_page.dart';
import '../presentation/pages/simulado/questoes_page.dart';
import '../presentation/pages/simulado/resultado_page.dart';
import '../presentation/pages/sobre/sobre_page.dart';

/// CONCEITO (Navegação com Flutter): todas as rotas do app num lugar só.
///
/// Abrir uma tela .............. Navigator.pushNamed(context, AppRoutes.jogo)
/// Abrir mandando dados ........ Navigator.pushNamed(context, AppRoutes.conteudo, arguments: conteudo)
/// Trocar a tela atual ......... Navigator.pushReplacementNamed(context, AppRoutes.resultado, arguments: ...)
/// Voltar devolvendo dados ..... Navigator.pop(context, perfilEditado)
/// Voltar até o início ......... Navigator.popUntil(context, ModalRoute.withName(AppRoutes.inicio))
class AppRoutes {
  AppRoutes._();

  static const inicio = '/';
  static const conteudo = '/conteudo';
  static const simulado = '/simulado';
  static const questoes = '/simulado/questoes';
  static const resultado = '/simulado/resultado';
  static const jogo = '/jogo';
  static const editarPerfil = '/perfil/editar';
  static const sobre = '/sobre';

  static Route<dynamic> gerarRota(RouteSettings settings) {
    final args = settings.arguments;
    final Widget tela;

    // Sempre conferimos o tipo do argumento com "is". Assim, se a rota for
    // aberta sem dados (ex.: atualizar a página no navegador), o app não quebra.
    switch (settings.name) {
      case inicio:
        tela = const MainShell();
      case conteudo:
        tela = args is Conteudo
            ? ConteudoDetalhePage(conteudo: args)
            : const _RotaNaoEncontrada();
      case simulado:
        tela = const ConfigurarSimuladoPage();
      case questoes:
        tela = QuestoesPage(
          config: args is SimuladoConfig ? args : SimuladoConfig.padrao(),
        );
      case resultado:
        tela = args is ResultadoArgs
            ? ResultadoPage(args: args)
            : const _RotaNaoEncontrada();
      case jogo:
        tela = const JogoPage();
      case editarPerfil:
        tela = EditarPerfilPage(perfil: args is Perfil ? args : Perfil.padrao);
      case sobre:
        tela = const SobrePage();
      default:
        tela = const _RotaNaoEncontrada();
    }

    return MaterialPageRoute(builder: (_) => tela, settings: settings);
  }
}

class _RotaNaoEncontrada extends StatelessWidget {
  const _RotaNaoEncontrada();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 56),
            const SizedBox(height: 12),
            const Text('Página não encontrada.'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.inicio,
                (route) => false,
              ),
              child: const Text('Ir para o início'),
            ),
          ],
        ),
      ),
    );
  }
}

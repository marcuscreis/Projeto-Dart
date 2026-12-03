import 'package:flutter/widgets.dart';

import 'app_controller.dart';

/// Deixa o AppController disponível para qualquer tela, sem passar por parâmetro.
///
///   AppScope.of(context)   → dentro do build (a tela se atualiza sozinha)
///   AppScope.read(context) → dentro de botões e funções (só lê, não "escuta")
class AppScope extends InheritedNotifier<AppController> {
  const AppScope({
    super.key,
    required AppController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope não encontrado acima deste widget.');
    return scope!.notifier!;
  }

  static AppController read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope não encontrado acima deste widget.');
    return scope!.notifier!;
  }
}

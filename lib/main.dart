import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'state/app_controller.dart';
import 'state/app_scope.dart';

/// Mude para false se não quiser a moldura do Device Preview ao rodar em debug.
/// Dica: ele fica melhor rodando no Chrome ou no Windows (flutter run -d chrome).
const usarDevicePreview = true;

Future<void> main() async {
  // Necessário porque usamos um plugin (shared_preferences) antes do runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Carrega perfil, progresso e recorde salvos no aparelho.
  final controller = AppController();
  await controller.carregar();

  runApp(
    // CONCEITO (Device Preview Package): mostra o app dentro de celulares,
    // tablets e computadores diferentes, para testar a interface adaptativa
    // sem precisar de vários aparelhos. Em release (versão final) ele desliga.
    DevicePreview(
      enabled: usarDevicePreview && !kReleaseMode,
      builder: (context) => AppScope(
        controller: controller,
        child: const GramaticaFacilApp(),
      ),
    ),
  );
}

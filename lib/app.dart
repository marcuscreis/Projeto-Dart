import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';

class GramaticaFacilApp extends StatelessWidget {
  const GramaticaFacilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // CONCEITO (Personalização do Nome): este é o nome que aparece na aba
      // do navegador e na lista de apps recentes. O nome embaixo do ícone
      // fica no AndroidManifest.xml (android:label) e no Info.plist (iOS).
      title: 'Gramática Fácil',
      theme: AppTheme.light,

      // Textos prontos do Flutter (menus de copiar/colar etc.) em português.
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('pt', 'BR')],

      // As duas linhas abaixo ligam o Device Preview ao app.
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      // CONCEITO (Navegação com Flutter): rotas nomeadas.
      // Todas as telas estão registradas em lib/routes/app_routes.dart.
      initialRoute: AppRoutes.inicio,
      onGenerateRoute: AppRoutes.gerarRota,
    );
  }
}

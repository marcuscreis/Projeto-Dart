import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/conteudos.dart';
import '../../../data/questoes.dart';
import '../../../models/simulado_config.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';

/// CONCEITO (Widgets de Formulários): Form + GlobalKey<FormState>,
/// CheckboxListTile, Slider e SwitchListTile, com validação.
class ConfigurarSimuladoPage extends StatefulWidget {
  const ConfigurarSimuladoPage({super.key});

  @override
  State<ConfigurarSimuladoPage> createState() => _ConfigurarSimuladoPageState();
}

class _ConfigurarSimuladoPageState extends State<ConfigurarSimuladoPage> {
  // A chave dá acesso ao formulário para chamar validate().
  final _formKey = GlobalKey<FormState>();

  final Set<String> _assuntos = conteudos.map((c) => c.titulo).toSet();
  double _quantidade = 5;
  bool _embaralhar = true;
  bool _mostrarExplicacao = true;

  int _questoesDo(String assunto) =>
      questoes.where((q) => q.assunto == assunto).length;

  int get _disponiveis =>
      questoes.where((q) => _assuntos.contains(q.assunto)).length;

  /// Mantém a quantidade entre 1 e o total de questões disponíveis.
  void _ajustarQuantidade() {
    final maximo = math.max(1, _disponiveis);
    _quantidade = _quantidade.clamp(1, maximo).toDouble();
  }

  void _comecar() {
    // validate() roda o validator de todos os campos do Form.
    if (!_formKey.currentState!.validate()) return;

    final config = SimuladoConfig(
      assuntos: Set.of(_assuntos),
      quantidade: _quantidade.round(),
      embaralhar: _embaralhar,
      mostrarExplicacao: _mostrarExplicacao,
    );
    // Envia as escolhas para a tela de questões como argumento da rota.
    Navigator.pushNamed(context, AppRoutes.questoes, arguments: config);
  }

  @override
  Widget build(BuildContext context) {
    _ajustarQuantidade();

    return Scaffold(
      appBar: AppBar(title: const Text('Montar simulado')),
      body: Form(
        key: _formKey,
        child: PaginaAdaptativa(
          larguraMaxima: 640,
          children: [
            Text('Assuntos', style: TextStyles.heading),
            const SizedBox(height: 4),
            Text('Marque um ou mais.', style: TextStyles.small),
            const SizedBox(height: 10),

            // FormField "genérico": serve para validar algo que não é texto,
            // aqui a lista de checkboxes (precisa ter pelo menos 1 marcado).
            FormField<Set<String>>(
              initialValue: _assuntos,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (_) =>
                  _assuntos.isEmpty ? 'Escolha pelo menos um assunto.' : null,
              builder: (campo) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppCard(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        children: [
                          for (final c in conteudos)
                            CheckboxListTile(
                              value: _assuntos.contains(c.titulo),
                              title: Text(c.titulo),
                              subtitle: Text(
                                '${_questoesDo(c.titulo)} questões',
                              ),
                              secondary: Icon(c.icon, color: AppColors.primary),
                              onChanged: (marcado) {
                                setState(() {
                                  if (marcado == true) {
                                    _assuntos.add(c.titulo);
                                  } else {
                                    _assuntos.remove(c.titulo);
                                  }
                                });
                                campo.didChange(_assuntos);
                              },
                            ),
                        ],
                      ),
                    ),
                    if (campo.hasError)
                      Padding(
                        padding: const EdgeInsets.only(top: 8, left: 12),
                        child: Text(
                          campo.errorText!,
                          style: TextStyles.small.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text(
              'Quantidade de questões: ${_quantidade.round()}',
              style: TextStyles.heading.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 4),
            if (_disponiveis > 1)
              Slider(
                value: _quantidade,
                min: 1,
                max: _disponiveis.toDouble(),
                divisions: _disponiveis - 1,
                label: '${_quantidade.round()}',
                onChanged: (valor) => setState(() => _quantidade = valor),
              )
            else
              Text(
                _disponiveis == 0
                    ? 'Escolha um assunto para liberar as questões.'
                    : 'Só há 1 questão disponível.',
                style: TextStyles.small,
              ),
            const SizedBox(height: 16),
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Embaralhar questões'),
                    subtitle: const Text('Cada simulado sai numa ordem diferente'),
                    value: _embaralhar,
                    onChanged: (v) => setState(() => _embaralhar = v),
                  ),
                  SwitchListTile(
                    title: const Text('Mostrar explicação'),
                    subtitle: const Text('Depois de responder cada questão'),
                    value: _mostrarExplicacao,
                    onChanged: (v) => setState(() => _mostrarExplicacao = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: _comecar,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Começar simulado'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

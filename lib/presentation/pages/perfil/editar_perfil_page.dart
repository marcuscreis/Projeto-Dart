import 'package:flutter/material.dart';

import '../../../core/theme/text_styles.dart';
import '../../../core/utils/validadores.dart';
import '../../../models/perfil.dart';
import '../../widgets/app_card.dart';
import '../../widgets/layout_adaptativo.dart';
import '../../widgets/stat_card.dart';

/// CONCEITO (Widgets de Formulários): Form, TextFormField com validator,
/// TextEditingController, DropdownMenu, ChoiceChip, Slider e SwitchListTile.
class EditarPerfilPage extends StatefulWidget {
  final Perfil perfil;

  const EditarPerfilPage({super.key, required this.perfil});

  @override
  State<EditarPerfilPage> createState() => _EditarPerfilPageState();
}

class _EditarPerfilPageState extends State<EditarPerfilPage> {
  final _formKey = GlobalKey<FormState>();

  // Os controllers guardam o texto digitado nos campos.
  late final TextEditingController _nome;
  late final TextEditingController _email;

  late String _curso;
  late Nivel _nivel;
  late double _meta;
  late bool _vibrar;

  @override
  void initState() {
    super.initState();
    final p = widget.perfil;
    _nome = TextEditingController(text: p.nome);
    _email = TextEditingController(text: p.email);
    _curso = p.curso;
    _nivel = p.nivel;
    _meta = p.metaDiaria.toDouble();
    _vibrar = p.vibrarNoJogo;
  }

  @override
  void dispose() {
    // Controllers precisam ser descartados para não gastar memória.
    _nome.dispose();
    _email.dispose();
    super.dispose();
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    final novo = widget.perfil.copyWith(
      nome: _nome.text.trim(),
      email: _email.text.trim(),
      curso: _curso,
      nivel: _nivel,
      metaDiaria: _meta.round(),
      vibrarNoJogo: _vibrar,
    );

    // Fecha a tela DEVOLVENDO o perfil novo para quem abriu (PerfilPage).
    Navigator.pop(context, novo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar perfil')),
      body: Form(
        key: _formKey,
        child: PaginaAdaptativa(
          larguraMaxima: 560,
          children: [
            TextFormField(
              controller: _nome,
              decoration: decoracaoCampo('Nome', Icons.person_outline),
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: Validadores.nome,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _email,
              decoration: decoracaoCampo(
                'E-mail (opcional)',
                Icons.email_outlined,
                dica: 'nome@email.com',
              ),
              keyboardType: TextInputType.emailAddress,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: Validadores.emailOpcional,
            ),
            const SizedBox(height: 16),
            DropdownMenu<String>(
              initialSelection: _curso,
              label: const Text('Curso'),
              leadingIcon: const Icon(Icons.school_outlined),
              expandedInsets: EdgeInsets.zero,
              onSelected: (valor) {
                if (valor != null) setState(() => _curso = valor);
              },
              dropdownMenuEntries: [
                for (final curso in cursos)
                  DropdownMenuEntry(value: curso, label: curso),
              ],
            ),
            const SizedBox(height: 24),
            Text('Nível', style: TextStyles.heading.copyWith(fontSize: 16)),
            const SizedBox(height: 4),
            Text('Muda o tempo do jogo Classe Certa.', style: TextStyles.small),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final nivel in Nivel.values)
                  ChoiceChip(
                    label: Text('${nivel.rotulo} · ${nivel.segundosDoJogo}s'),
                    selected: _nivel == nivel,
                    onSelected: (_) => setState(() => _nivel = nivel),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Meta diária: ${_meta.round()} questões',
              style: TextStyles.heading.copyWith(fontSize: 16),
            ),
            Slider(
              value: _meta,
              min: 5,
              max: 50,
              divisions: 9,
              label: '${_meta.round()}',
              onChanged: (valor) => setState(() => _meta = valor),
            ),
            const SizedBox(height: 8),
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: SwitchListTile(
                title: const Text('Vibrar quando errar no jogo'),
                value: _vibrar,
                onChanged: (valor) => setState(() => _vibrar = valor),
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: _salvar,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Salvar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

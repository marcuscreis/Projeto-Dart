import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/conteudos.dart';
import '../models/perfil.dart';

/// Guarda o que o aluno fez no app e salva no aparelho com shared_preferences.
///
/// Sempre que algo muda, chamamos notifyListeners(). As telas que usam
/// AppScope.of(context) são reconstruídas sozinhas e mostram o valor novo.
class AppController extends ChangeNotifier {
  // Chaves usadas no shared_preferences.
  static const _kNome = 'perfil.nome';
  static const _kEmail = 'perfil.email';
  static const _kCurso = 'perfil.curso';
  static const _kNivel = 'perfil.nivel';
  static const _kMeta = 'perfil.meta';
  static const _kVibrar = 'perfil.vibrar';
  static const _kLidos = 'conteudos.lidos';
  static const _kRespondidas = 'questoes.respondidas';
  static const _kAcertos = 'questoes.acertos';
  static const _kRecorde = 'jogo.recorde';
  static const _kHoje = 'meta.hoje';
  static const _kDia = 'meta.dia';

  SharedPreferences? _prefs;

  Perfil perfil = Perfil.padrao;
  final Set<String> _lidos = <String>{};
  int questoesRespondidas = 0;
  int acertos = 0;
  int recordeJogo = 0;
  int respondidasHoje = 0;
  String _dia = '';

  // ---------- Leitura ----------

  int get conteudosEstudados => _lidos.length;

  bool foiEstudado(String titulo) => _lidos.contains(titulo);

  /// De 0 a 1: quantos conteúdos o aluno marcou como estudados.
  double get progressoConteudos =>
      conteudos.isEmpty ? 0 : _lidos.length / conteudos.length;

  /// De 0 a 1: acertos divididos pelas questões respondidas.
  double get aproveitamento =>
      questoesRespondidas == 0 ? 0 : acertos / questoesRespondidas;

  /// De 0 a 1: quanto falta para bater a meta diária.
  double get progressoMeta =>
      (respondidasHoje / perfil.metaDiaria).clamp(0.0, 1.0).toDouble();

  // ---------- Carregar e salvar ----------

  Future<void> carregar() async {
    try {
      final p = await SharedPreferences.getInstance();
      _prefs = p;
      perfil = Perfil(
        nome: p.getString(_kNome) ?? Perfil.padrao.nome,
        email: p.getString(_kEmail) ?? Perfil.padrao.email,
        curso: p.getString(_kCurso) ?? Perfil.padrao.curso,
        nivel: Nivel.porNome(p.getString(_kNivel)),
        metaDiaria: p.getInt(_kMeta) ?? Perfil.padrao.metaDiaria,
        vibrarNoJogo: p.getBool(_kVibrar) ?? Perfil.padrao.vibrarNoJogo,
      );
      _lidos
        ..clear()
        ..addAll(p.getStringList(_kLidos) ?? const <String>[]);
      questoesRespondidas = p.getInt(_kRespondidas) ?? 0;
      acertos = p.getInt(_kAcertos) ?? 0;
      recordeJogo = p.getInt(_kRecorde) ?? 0;
      respondidasHoje = p.getInt(_kHoje) ?? 0;
      _dia = p.getString(_kDia) ?? '';
    } catch (e) {
      // Se não der para ler (ex.: navegador em modo anônimo), seguimos com os
      // valores padrão. O app funciona, só não lembra das coisas.
      debugPrint('Não foi possível carregar os dados salvos: $e');
    }
    _conferirDia();
    notifyListeners();
  }

  /// Zera o contador da meta quando muda o dia.
  void _conferirDia() {
    final agora = DateTime.now();
    final hoje = '${agora.year}-${agora.month}-${agora.day}';
    if (_dia != hoje) {
      _dia = hoje;
      respondidasHoje = 0;
    }
  }

  Future<void> _salvarNumeros() async {
    final p = _prefs;
    if (p == null) return;
    await p.setInt(_kRespondidas, questoesRespondidas);
    await p.setInt(_kAcertos, acertos);
    await p.setInt(_kRecorde, recordeJogo);
    await p.setInt(_kHoje, respondidasHoje);
    await p.setString(_kDia, _dia);
    await p.setStringList(_kLidos, _lidos.toList());
  }

  // ---------- Ações ----------

  void salvarPerfil(Perfil novo) {
    perfil = novo;
    notifyListeners();
    final p = _prefs;
    if (p == null) return;
    p.setString(_kNome, novo.nome);
    p.setString(_kEmail, novo.email);
    p.setString(_kCurso, novo.curso);
    p.setString(_kNivel, novo.nivel.name);
    p.setInt(_kMeta, novo.metaDiaria);
    p.setBool(_kVibrar, novo.vibrarNoJogo);
  }

  /// Marca ou desmarca um conteúdo como estudado.
  void alternarEstudado(String titulo) {
    if (!_lidos.remove(titulo)) _lidos.add(titulo);
    notifyListeners();
    _salvarNumeros();
  }

  void registrarResposta({required bool acertou}) {
    _conferirDia();
    questoesRespondidas++;
    respondidasHoje++;
    if (acertou) acertos++;
    notifyListeners();
    _salvarNumeros();
  }

  /// Devolve true se a pontuação for um novo recorde.
  bool registrarPontuacaoJogo(int pontos) {
    if (pontos <= recordeJogo) return false;
    recordeJogo = pontos;
    notifyListeners();
    _salvarNumeros();
    return true;
  }

  void zerarProgresso() {
    _lidos.clear();
    questoesRespondidas = 0;
    acertos = 0;
    recordeJogo = 0;
    respondidasHoje = 0;
    notifyListeners();
    _salvarNumeros();
  }
}

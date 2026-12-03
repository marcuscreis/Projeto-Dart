/// Funções de validação usadas nos formulários (TextFormField.validator).
/// Cada uma devolve null quando o valor está certo, ou a mensagem de erro.
class Validadores {
  Validadores._();

  static String? nome(String? valor) {
    final texto = valor?.trim() ?? '';
    if (texto.isEmpty) return 'Digite seu nome.';
    if (texto.length < 3) return 'O nome precisa ter pelo menos 3 letras.';
    return null;
  }

  /// E-mail é opcional: vazio pode, mas se digitar tem que ser válido.
  static String? emailOpcional(String? valor) {
    final texto = valor?.trim() ?? '';
    if (texto.isEmpty) return null;
    final formato = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!formato.hasMatch(texto)) {
      return 'E-mail inválido. Exemplo: nome@email.com';
    }
    return null;
  }
}

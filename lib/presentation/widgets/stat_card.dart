import 'package:flutter/material.dart';

import '../../core/theme/colors.dart';
import '../../core/theme/text_styles.dart';
import 'app_card.dart';

/// Cartão pequeno com um número e uma legenda (ex.: "78%  Aproveitamento").
class StatCard extends StatelessWidget {
  final String valor;
  final String rotulo;
  final IconData? icone;

  const StatCard({
    super.key,
    required this.valor,
    required this.rotulo,
    this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
      child: Column(
        children: [
          if (icone != null) ...[
            Icon(icone, color: AppColors.primary, size: 22),
            const SizedBox(height: 6),
          ],
          Text(valor, style: TextStyles.heading.copyWith(color: AppColors.primary)),
          const SizedBox(height: 4),
          Text(
            rotulo,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: TextStyles.small,
          ),
        ],
      ),
    );
  }
}

/// Decoração padrão dos campos de texto dos formulários.
InputDecoration decoracaoCampo(String rotulo, IconData icone, {String? dica}) {
  return InputDecoration(
    labelText: rotulo,
    hintText: dica,
    prefixIcon: Icon(icone),
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.border),
    ),
  );
}

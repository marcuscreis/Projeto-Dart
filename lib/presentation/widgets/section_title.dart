import 'package:flutter/material.dart';
import '../../core/theme/text_styles.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? action;

  const SectionTitle({
    super.key,
    required this.title,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyles.heading),
        if (action != null)
          Text(
            action!,
            style: TextStyles.small.copyWith(
              color: const Color(0xFF4263EB),
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

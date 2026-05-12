import 'package:flutter/material.dart';
import '../atoms/custom_button.dart';
import '../../main.dart';

class ButtonRow extends StatelessWidget {
  final String labelPrimary;
  final String labelSecondary;
  final VoidCallback onPrimary;
  final VoidCallback onSecondary;
  final String? labelTertiary;
  final VoidCallback? onTertiary;

  const ButtonRow({
    super.key,
    required this.labelPrimary,
    required this.labelSecondary,
    required this.onPrimary,
    required this.onSecondary,
    this.labelTertiary,
    this.onTertiary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomButton(label: labelPrimary, onPressed: onPrimary),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: CustomButton(
            label: labelSecondary,
            onPressed: onSecondary,
            color: AppColors.accent,
          ),
        ),
        if (labelTertiary != null && onTertiary != null) ...[
          const SizedBox(width: 8),
          Expanded(
            child: CustomButton(
              label: labelTertiary!,
              onPressed: onTertiary!,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ],
    );
  }
}

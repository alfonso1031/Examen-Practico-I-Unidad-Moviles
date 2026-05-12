import 'package:flutter/material.dart';
import '../atoms/custom_checkbox.dart';
import '../atoms/custom_text.dart';
import '../../main.dart';

class CheckboxWithLabel extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;

  const CheckboxWithLabel({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomCheckbox(value: value, onChanged: onChanged),
        const SizedBox(width: 8),
        Expanded(
          child: CustomText(text: label, fontSize: 14, color: AppColors.texto),
        ),
      ],
    );
  }
}

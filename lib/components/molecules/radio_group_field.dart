import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';
import '../atoms/custom_radio_button.dart';
import '../../main.dart';

class RadioGroupField<T> extends StatelessWidget {
  final String titulo;
  final List<MapEntry<T, String>> opciones;
  final T groupValue;
  final ValueChanged<T?> onChanged;

  const RadioGroupField({
    super.key,
    required this.titulo,
    required this.opciones,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: titulo,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 4,
          children: opciones
              .map(
                (e) => CustomRadioButton<T>(
                  label: e.value,
                  value: e.key,
                  groupValue: groupValue,
                  onChanged: onChanged,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

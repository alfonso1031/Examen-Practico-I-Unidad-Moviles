import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';
import '../atoms/custom_text_field.dart';
import '../atoms/custom_dropdown.dart';
import '../../main.dart';

class FormularioPedidoComida extends StatelessWidget {
  final TextEditingController clienteCtrl;
  final TextEditingController cantidadCtrl;
  final String producto;
  final String combo;
  final ValueChanged<String?> onProductoChanged;
  final ValueChanged<String?> onComboChanged;

  static const _productos = [
    MapEntry('hamburguesa', 'Hamburguesa  —  \$3.50'),
    MapEntry('salchipapa', 'Salchipapa  —  \$2.50'),
    MapEntry('hot dog', 'Hot Dog  —  \$2.00'),
  ];

  static const _combos = [
    MapEntry('solo producto', 'Solo producto'),
    MapEntry('combo con papas', 'Combo con papas  (+\$1.50)'),
    MapEntry('combo completo', 'Combo completo  (+\$2.50)'),
  ];

  const FormularioPedidoComida({
    super.key,
    required this.clienteCtrl,
    required this.cantidadCtrl,
    required this.producto,
    required this.combo,
    required this.onProductoChanged,
    required this.onComboChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: 'Nombre del Cliente',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: App3Colors.primary,
        ),
        const SizedBox(height: 6),
        CustomTextField(
          hintText: 'Ingresa el nombre del cliente',
          controller: clienteCtrl,
          labelColor: App3Colors.primary,
          borderColor: App3Colors.accent,
        ),
        const SizedBox(height: 16),
        CustomDropdown<String>(
          label: 'Producto',
          value: producto,
          items: _productos,
          onChanged: onProductoChanged,
        ),
        const SizedBox(height: 16),
        CustomDropdown<String>(
          label: 'Tipo de Combo',
          value: combo,
          items: _combos,
          onChanged: onComboChanged,
        ),
        const SizedBox(height: 16),
        CustomText(
          text: 'Cantidad',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: App3Colors.primary,
        ),
        const SizedBox(height: 6),
        CustomTextField(
          hintText: 'Ingresa la cantidad',
          controller: cantidadCtrl,
          keyboardType: TextInputType.number,
          labelColor: App3Colors.primary,
          borderColor: App3Colors.accent,
        ),
      ],
    );
  }
}

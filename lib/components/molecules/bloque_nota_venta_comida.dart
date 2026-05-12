import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';
import '../../main.dart';
import '../../models/app3/pedido_comida_modelo.dart';

class BloqueNotaVentaComida extends StatelessWidget {
  final PedidoComidaModelo model;

  const BloqueNotaVentaComida({super.key, required this.model});

  Widget _fila(String etiqueta, String valor,
      {bool negrita = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
            text: etiqueta,
            fontSize: negrita ? 15 : 14,
            fontWeight: negrita ? FontWeight.bold : FontWeight.normal,
            color: color ?? App3Colors.texto,
          ),
          CustomText(
            text: valor,
            fontSize: negrita ? 15 : 14,
            fontWeight: negrita ? FontWeight.bold : FontWeight.normal,
            color: color ?? App3Colors.texto,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: App3Colors.accent, width: 2),
        boxShadow: [
          BoxShadow(
            color: App3Colors.primary.withOpacity(0.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SizedBox(width: 8),
              const CustomText(
                text: 'NOTA DE VENTA',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: App3Colors.primary,
              ),
            ],
          ),
          const Divider(height: 24, color: App3Colors.accent, thickness: 1.5),
          _fila('Cliente:', model.nombreCliente),
          _fila('Producto:', _cap(model.producto)),
          _fila('Combo:', _cap(model.tipoCombo)),
          _fila('Cantidad:', '${model.cantidad}'),
          const Divider(height: 20, color: App3Colors.accent),
          _fila('Subtotal:', '\$${model.subtotal.toStringAsFixed(2)}'),
          _fila('IVA (15%):', '\$${model.iva.toStringAsFixed(2)}'),
          const Divider(height: 16, color: App3Colors.primary, thickness: 2),
          _fila(
            'TOTAL A PAGAR:',
            '\$${model.total.toStringAsFixed(2)}',
            negrita: true,
            color: App3Colors.primary,
          ),
        ],
      ),
    );
  }

  String _cap(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

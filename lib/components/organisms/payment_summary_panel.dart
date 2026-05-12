import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';
import '../molecules/result_card.dart';
import '../../main.dart';

class PaymentSummaryPanel extends StatelessWidget {
  final String cliente;
  final String servicio;
  final String subtotal;
  final String descuento;
  final String total;

  const PaymentSummaryPanel({
    super.key,
    required this.cliente,
    required this.servicio,
    required this.subtotal,
    required this.descuento,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: 'Resumen de Pago',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
            const Divider(height: 24),
            ResultCard(titulo: 'Cliente', valor: cliente),
            ResultCard(titulo: 'Servicio', valor: servicio),
            ResultCard(titulo: 'Subtotal', valor: subtotal),
            ResultCard(titulo: 'Descuento', valor: descuento),
            ResultCard(titulo: 'Total a Pagar', valor: total),
          ],
        ),
      ),
    );
  }
}

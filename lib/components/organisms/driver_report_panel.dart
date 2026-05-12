import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';
import '../molecules/result_card.dart';
import '../../main.dart';

class DriverReportPanel extends StatelessWidget {
  final List<Map<String, String>> choferes;
  final String totalEmpresa;
  final String choferMasHorasLunes;

  const DriverReportPanel({
    super.key,
    required this.choferes,
    required this.totalEmpresa,
    required this.choferMasHorasLunes,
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
              text: 'Reporte Semanal de Choferes',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
            const Divider(height: 24),
            ...choferes.map(
              (c) => ResultCard(
                titulo: c['nombre'] ?? '',
                valor: '\$${c['sueldo'] ?? '0.00'}',
              ),
            ),
            const SizedBox(height: 8),
            const Divider(height: 16),
            ResultCard(titulo: 'Total Empresa', valor: '\$$totalEmpresa'),
            ResultCard(titulo: 'Más horas lunes', valor: choferMasHorasLunes),
          ],
        ),
      ),
    );
  }
}

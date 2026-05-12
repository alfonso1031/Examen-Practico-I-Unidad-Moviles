import 'package:flutter/material.dart';
import '../../components/organisms/app_form_scaffold.dart';
import '../../components/molecules/bloque_nota_venta_comida.dart';
import '../../components/atoms/custom_button.dart';
import '../../models/app3/pedido_comida_modelo.dart';
import '../../main.dart';

class VistaNotaVentaComida extends StatelessWidget {
  const VistaNotaVentaComida({super.key});

  @override
  Widget build(BuildContext context) {
    final model = ModalRoute.of(context)?.settings.arguments
        as PedidoComidaModelo?;

    return AppFormScaffold(
      titulo: 'Nota de Venta',
      appBarColor: App3Colors.primary,
      scaffoldColor: App3Colors.background,
      children: [
        BloqueNotaVentaComida(model: model ?? PedidoComidaModelo()),
        const SizedBox(height: 24),
        CustomButton(
          label: 'Volver al Formulario',
          onPressed: () => Navigator.pop(context),
          color: App3Colors.primary,
        ),
      ],
    );
  }
}

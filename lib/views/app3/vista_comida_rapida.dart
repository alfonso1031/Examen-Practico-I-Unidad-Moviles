import 'package:flutter/material.dart';
import '../../components/organisms/app_form_scaffold.dart';
import '../../components/molecules/formulario_pedido_comida.dart';
import '../../components/atoms/custom_button.dart';
import '../../controllers/app3/comida_controlador.dart';
import '../../main.dart';

class VistaComidaRapida extends StatefulWidget {
  const VistaComidaRapida({super.key});

  @override
  State<VistaComidaRapida> createState() => _VistaComidaRapidaState();
}

class _VistaComidaRapidaState extends State<VistaComidaRapida> {
  final _ctrl = ComidaControlador();
  String _producto = 'hamburguesa';
  String _combo = 'solo producto';

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _calcularYNavegar() {
    final error = _ctrl.validar(_producto, _combo);
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          backgroundColor: App3Colors.primary,
        ),
      );
      return;
    }
    final model = _ctrl.calcular(_producto, _combo);
    Navigator.pushNamed(context, '/notaVentaComida', arguments: model);
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScaffold(
      titulo: 'Comida Rápida',
      appBarColor: App3Colors.primary,
      scaffoldColor: App3Colors.background,
      children: [
        FormularioPedidoComida(
          clienteCtrl: _ctrl.clienteCtrl,
          cantidadCtrl: _ctrl.cantidadCtrl,
          producto: _producto,
          combo: _combo,
          onProductoChanged: (v) => setState(() => _producto = v ?? _producto),
          onComboChanged: (v) => setState(() => _combo = v ?? _combo),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: CustomButton(
                label: 'Calcular',
                onPressed: _calcularYNavegar,
                color: App3Colors.primary,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: CustomButton(
                label: 'Limpiar',
                onPressed: () => setState(() => _ctrl.limpiar()),
                color: App3Colors.accent,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ],
    );
  }
}

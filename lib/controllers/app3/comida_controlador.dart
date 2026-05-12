import 'package:flutter/material.dart';
import '../../models/app3/pedido_comida_modelo.dart';

class ComidaControlador {
  final model = PedidoComidaModelo();
  final clienteCtrl = TextEditingController();
  final cantidadCtrl = TextEditingController();

  static const Map<String, double> _preciosProducto = {
    'hamburguesa': 3.50,
    'salchipapa': 2.50,
    'hot dog': 2.00,
  };

  static const Map<String, double> _preciosCombo = {
    'solo producto': 0.00,
    'combo con papas': 1.50,
    'combo completo': 2.50,
  };

  String? validar(String producto, String combo) {
    if (clienteCtrl.text.trim().isEmpty) return 'Ingresa el nombre del cliente';
    final cantidad = int.tryParse(cantidadCtrl.text.trim());
    if (cantidad == null || cantidad <= 0) return 'La cantidad debe ser mayor a cero';
    return null;
  }

  PedidoComidaModelo calcular(String producto, String combo) {
    model.nombreCliente = clienteCtrl.text.trim();
    model.producto = producto;
    model.tipoCombo = combo;
    model.cantidad = int.tryParse(cantidadCtrl.text.trim()) ?? 0;
    final precioBase =
        (_preciosProducto[producto] ?? 0.0) + (_preciosCombo[combo] ?? 0.0);
    model.subtotal = precioBase * model.cantidad;
    model.iva = model.subtotal * 0.15;
    model.total = model.subtotal + model.iva;
    return model;
  }

  void limpiar() {
    clienteCtrl.clear();
    cantidadCtrl.clear();
    model.nombreCliente = '';
    model.producto = '';
    model.tipoCombo = '';
    model.cantidad = 0;
    model.subtotal = 0.0;
    model.iva = 0.0;
    model.total = 0.0;
  }

  void dispose() {
    clienteCtrl.dispose();
    cantidadCtrl.dispose();
  }
}

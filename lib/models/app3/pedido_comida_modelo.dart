class PedidoComidaModelo {
  String nombreCliente;
  String producto;
  String tipoCombo;
  int cantidad;
  double subtotal;
  double iva;
  double total;

  PedidoComidaModelo({
    this.nombreCliente = '',
    this.producto = '',
    this.tipoCombo = '',
    this.cantidad = 0,
    this.subtotal = 0.0,
    this.iva = 0.0,
    this.total = 0.0,
  });
}

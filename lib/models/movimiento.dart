class Movimiento {
  final String tipo; // Entrada o Salida
  final String producto;
  final int cantidad;
  final DateTime fecha;
  final String usuario;

  Movimiento({
    required this.tipo,
    required this.producto,
    required this.cantidad,
    required this.fecha,
    required this.usuario,
  });
}

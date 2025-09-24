import 'package:flutter/material.dart';
import '../../models/movimiento.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class ListadoMovimientos extends StatelessWidget {
  final String rol;
  final String usuarioActual;

  ListadoMovimientos({required this.rol, required this.usuarioActual});

  final List<Movimiento> movimientosMock = [
    Movimiento(tipo: 'Entrada', producto: 'Arroz', cantidad: 20, fecha: DateTime.now(), usuario: 'admin'),
    Movimiento(tipo: 'Salida', producto: 'Aceite', cantidad: 5, fecha: DateTime.now(), usuario: 'usuario'),
    Movimiento(tipo: 'Entrada', producto: 'Leche', cantidad: 10, fecha: DateTime.now(), usuario: 'usuario'),
  ];

  @override
  Widget build(BuildContext context) {
    final rol = Provider.of<AuthProvider>(context).rol;
    final usuarioActual = rol == 'admin' ? 'admin' : 'usuario'; // Simulado

    final movimientosFiltrados = rol == 'admin'
        ? movimientosMock
        : movimientosMock.where((m) => m.usuario == usuarioActual).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Movimientos')),
      body: ListView.builder(
        itemCount: movimientosFiltrados.length,
        itemBuilder: (context, index) {
          final m = movimientosFiltrados[index];
          return ListTile(
            leading: Icon(m.tipo == 'Entrada' ? Icons.arrow_downward : Icons.arrow_upward),
            title: Text('${m.producto} (${m.tipo})'),
            subtitle: Text('Cantidad: ${m.cantidad} • Fecha: ${m.fecha.toLocal().toString().split(' ')[0]}'),
            trailing: Text(m.usuario),
          );
        },
      ),
    );
  }
}

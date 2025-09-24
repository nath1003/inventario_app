import 'package:flutter/material.dart';
import '../../models/movimiento.dart';

class FormularioMovimiento extends StatefulWidget {
  final String usuarioActual;
  

  FormularioMovimiento({required this.usuarioActual});

  @override
  State<FormularioMovimiento> createState() => _FormularioMovimientoState();
}

class _FormularioMovimientoState extends State<FormularioMovimiento> {
  final _formKey = GlobalKey<FormState>();
  String tipo = 'Entrada';
  String producto = 'Arroz';
  int cantidad = 0;
  DateTime fecha = DateTime.now();

  final List<String> productos = ['Arroz', 'Aceite', 'Leche'];

  void guardarMovimiento() {
    final nuevo = Movimiento(
      tipo: tipo,
      producto: producto,
      cantidad: cantidad,
      fecha: fecha,
      usuario: widget.usuarioActual,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Movimiento guardado: ${nuevo.producto}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Registrar Movimiento')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: tipo,
                items: ['Entrada', 'Salida'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                onChanged: (value) => setState(() => tipo = value!),
                decoration: InputDecoration(labelText: 'Tipo'),
                validator: (value) => value == null ? 'Selecciona un tipo' : null,
              ),
              DropdownButtonFormField<String>(
                value: producto,
                items: productos.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                onChanged: (value) => setState(() => producto = value!),
                decoration: InputDecoration(labelText: 'Producto'),
                validator: (value) => value == null ? 'Selecciona un producto' : null,
              ),
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Cantidad'),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo requerido';
                  final cantidad = int.tryParse(value);
                  if (cantidad == null || cantidad <= 0) return 'Cantidad inválida';
                  return null;
                },
                onChanged: (value) => cantidad = int.tryParse(value) ?? 0,
              ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      guardarMovimiento();
                    }
                  },
                  child: Text('Guardar'),
              ),
            ],
          ),
        ),

      ),
    );
  }
}

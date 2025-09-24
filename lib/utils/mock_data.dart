// Datos simulados para pruebas sin backend

final List<String> productosSimulados = [
  'Arroz',
  'Aceite',
  'Leche',
  'Harina',
  'Azúcar',
];

final List<Map<String, dynamic>> movimientosSimulados = [
  {
    'tipo': 'Entrada',
    'producto': 'Arroz',
    'cantidad': 10,
    'fecha': DateTime.now().subtract(Duration(days: 1)),
    'usuario': 'admin',
  },
  {
    'tipo': 'Salida',
    'producto': 'Aceite',
    'cantidad': 5,
    'fecha': DateTime.now(),
    'usuario': 'usuario',
  },
];

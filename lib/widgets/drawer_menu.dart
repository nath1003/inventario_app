import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';


class DrawerMenu extends StatelessWidget {
  final String rol;
  final Function(String) onNavigate;

  DrawerMenu({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final rol = Provider.of<AuthProvider>(context).rol;

final List<Map<String, dynamic>> opciones = rol == 'admin'
    ? [
        {'label': 'Almacén', icon: Icons.store},
        {'label': 'Movimientos', icon: Icons.swap_horiz},
        {'label': 'Unidades', icon: Icons.straighten},
        {'label': 'Categorías', icon: Icons.category},
        {'label': 'Proveedores', icon: Icons.local_shipping},
        {'label': 'Reporte de Consumo', icon: Icons.bar_chart},
      ]
    : [
        {'label': 'Almacén', icon: Icons.store},
        {'label': 'Movimientos', icon: Icons.swap_horiz},
        {'label': 'Reporte de Consumo', icon: Icons.bar_chart},
      ];


    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.teal),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.person, size: 40, color: Colors.white),
                SizedBox(height: 10),
                Text('Rol: $rol', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
              ],
            ),
          ),
          ...opciones.map((op) {
            return ListTile(
              leading: Icon(op['icon']),
              title: Text(op['label']),
              onTap: () => onNavigate(op['label']),
            );
          }).toList(),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Cerrar sesión'),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              Provider.of<AuthProvider>(context, listen: false).logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  },
),

        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/drawer_menu.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';

class HomeAdmin extends StatelessWidget {
  void navegar(BuildContext context, String destino) {
    // conectar con cada módulo real
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Ir a $destino')),
    );
  }

  @override
Widget build(BuildContext context) {
  final rol = Provider.of<AuthProvider>(context).rol;

  return Scaffold(
    appBar: AppBar(
      title: Text('Dashboard $rol'),
      actions: [
        IconButton(
          icon: Icon(Icons.account_circle),
          onPressed: () {
            // Perfil o cerrar sesión
          },
        ),
      ],
    ),
    drawer: DrawerMenu(onNavigate: (destino) => navegar(context, destino)),
    body: Center(
      child: Text('Bienvenido, $rol'),
    ),
  );
}

}

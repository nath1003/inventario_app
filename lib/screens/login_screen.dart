import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../providers/auth_provider.dart';
import 'home_admin.dart';
import 'home_usuario.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService();
  final _formKey = GlobalKey<FormState>();

  bool _loading = false;

  void _login() async {
    setState(() => _loading = true);
    try {
      final rol = await _authService.login(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      Provider.of<AuthProvider>(context, listen: false).setRol(rol);

      if (rol == 'admin') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeAdmin()));
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeUsuario()));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Iniciar sesión')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email o Usuario'),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo requerido';
                  return null;
                },
              ),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo requerido';
                  if (value.length < 4) return 'Mínimo 4 caracteres';
                  return null;
                },
              ),
              SizedBox(height: 20),
              _loading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _login();
                      }
                    },
                    child: Text('Iniciar sesión'),
                  ),
    ],
  ),
),

      ),
    );
  }
}

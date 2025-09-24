import 'package:shared_preferences/shared_preferences.dart';

Future<void> setRol(String rol) async {
  _rol = rol;
  notifyListeners();
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('rol', rol);
}

Future<void> loadRol() async {
  final prefs = await SharedPreferences.getInstance();
  _rol = prefs.getString('rol') ?? '';
  notifyListeners();
}

Future<void> logout() async {
  _rol = '';
  notifyListeners();
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('rol');
}

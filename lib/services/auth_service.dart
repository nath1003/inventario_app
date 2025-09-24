class AuthService {
  Future<String> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1)); // Simula carga

    if (email == 'admin' && password == 'admin123') {
      return 'admin';
    } else if (email == 'usuario' && password == 'usuario123') {
      return 'usuario';
    } else {
      throw Exception('Credenciales inválidas');
    }
  }
}

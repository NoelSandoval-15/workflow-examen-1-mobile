import '../domain/client_user.dart';

class AuthService {
  Future<ClientUser?> login({
    required String email,
    required String password,
  }) async {
    return const ClientUser(id: '1', name: 'Juan', email: 'admin@gmail.com');
  }
}

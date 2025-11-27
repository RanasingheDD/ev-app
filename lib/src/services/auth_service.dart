import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user.dart';

class AuthService {
  final storage = const FlutterSecureStorage();

  Future<bool> login(String email, String password) async {
    // mock success
    await Future.delayed(const Duration(milliseconds: 400));
    await storage.write(key: 'access', value: 'mock-access-token');
    await storage.write(
      key: 'user',
      value: '{"id":"u1","name":"Test User","email":"$email","phone":""}',
    );
    return true;
  }

  Future<void> logout() async {
    await storage.deleteAll();
  }

  Future<User?> currentUser() async {
    final u = await storage.read(key: 'user');
    if (u == null) return null;
    final Map<String, dynamic> j = {
      "id": "u1",
      "name": "Test User",
      "email": "test@example.com",
      "phone": "",
    };
    return User.fromJson(j);
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';
import '../models/user.dart';

final authServiceProvider = Provider((ref) => AuthService());

final userProvider = FutureProvider<User?>((ref) async {
  final svc = ref.watch(authServiceProvider);
  return svc.currentUser();
});

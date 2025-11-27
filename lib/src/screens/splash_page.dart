import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});
  @override
  _SplashPageState createState() => _SplashPageState();
}
class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    _init();
  }
  void _init() async {
    await Future.delayed(const Duration(seconds: 1));
    final user = await ref.read(userProvider.future);
    if (user == null) {
      GoRouter.of(context).go('/login');
    } else {
      GoRouter.of(context).go('/home');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('EVHub', style: Theme.of(context).textTheme.headlineMedium)));
  }
}

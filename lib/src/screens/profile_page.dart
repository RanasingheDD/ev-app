import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: userAsync.when(
        data: (u) => u==null ? const Center(child: Text('Not logged in')) : Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(u.name, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text(u.email),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: (){
              // logout
              ref.read(authServiceProvider).logout();
              context.go('/login');
            }, child: const Text('Logout'))
          ]),
        ),
        loading: ()=>const Center(child: CircularProgressIndicator()),
        error: (_,__)=>const Center(child: Text('Error')),
      ),
    );
  }
}

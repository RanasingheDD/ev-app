import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/mock_provider.dart';
import 'package:go_router/go_router.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stationsAsync = ref.watch(stationsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('EVHub - Stations')),
      body: stationsAsync.when(
        data: (stations) => ListView.builder(
          itemCount: stations.length,
          itemBuilder: (_, i){
            final s = stations[i];
            return ListTile(
              title: Text(s.name),
              subtitle: Text(s.address),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go('/station/${s.id}'),
            );
          }
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e,st) => Center(child: Text('Failed to load')),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          IconButton(icon: const Icon(Icons.map), onPressed: (){}),
          IconButton(icon: const Icon(Icons.history), onPressed: ()=>context.go('/history')),
          IconButton(icon: const Icon(Icons.person), onPressed: ()=>context.go('/profile')),
        ]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ()=>context.go('/scan'),
        child: const Icon(Icons.qr_code_scanner),
      ),
    );
  }
}

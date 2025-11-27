import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/station.dart';
import '../services/mock_service.dart';

// Riverpod provider to fetch stations
final stationsProvider = FutureProvider<List<Station>>((ref) async {
  final service = MockService(); // Use your API service here
  return service.fetchStations();
});

class StationsPage extends ConsumerWidget {
  const StationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stationsAsync = ref.watch(stationsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Charging Stations',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0E1424),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFF0B0F19),
      body: stationsAsync.when(
        data: (stations) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: stations.length,
          itemBuilder: (context, index) {
            final station = stations[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF0E1424),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                leading: const Icon(
                  Icons.ev_station,
                  size: 32,
                  color: Color(0xFF34D399),
                ),
                title: Text(
                  station.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  station.address,
                  style: const TextStyle(color: Colors.grey),
                ),
                trailing: const Icon(Icons.chevron_right, color: Colors.white),
                onTap: () => context.go('/station/${station.id}'),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(
          child: Text(
            'Failed to load stations: $e',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}

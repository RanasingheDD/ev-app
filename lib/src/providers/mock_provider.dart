import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/mock_service.dart';
import '../models/station.dart';

final mockServiceProvider = Provider((ref) => MockService());

final stationsProvider = FutureProvider<List<Station>>((ref) async {
  final svc = ref.watch(mockServiceProvider);
  return svc.fetchStations();
});

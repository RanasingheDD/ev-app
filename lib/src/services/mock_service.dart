import 'dart:async';
import 'package:dio/dio.dart';
import 'package:myapp/src/services/api_service.dart';
import '../models/station.dart';
import '../models/booking.dart';
import '../models/session.dart';

class MockService {
  final Dio dio = ApiService.instance.dio;

  /// Fetch all stations from API
  Future<List<Station>> fetchStations() async {
    try {
      final response = await dio.get('/ev_stations/all');
      print(response.data);

      final List data = response.data as List;

      return data.map((json) {
        final chargers = (json['chargers'] as List? ?? []).map((c) {
          if (c is String) {
            // Handle list of strings
            return Charger(connector: c);
          } else if (c is Map<String, dynamic>) {
            // Handle object
            return Charger.fromJson(c);
          } else {
            return Charger(); // default fallback
          }
        }).toList();

        return Station(
          id: json['id'] as String,
          name: json['name'] ?? json['owner_name'] ?? '',
          lat: (json['latitude'] ?? 0).toDouble(),
          lng: (json['longitude'] ?? 0).toDouble(),
          address: json['address'] ?? '',
          chargers: chargers,
          mobile: json['mobile'].toString(),
          ownerName: json['owner_name'] ?? '',
        );
      }).toList();
    } catch (e, st) {
      print('Error fetching stations: $e');
      print(st);
      throw Exception('Failed to fetch stations: $e');
    }
  }

  /// Get single station by ID
  Future<Station> getStation(String id) async {
    try {
      final response = await dio.get('/ev_stations/$id');
      final json = response.data as Map<String, dynamic>;

      final chargers = <Charger>[];
      final cList = json['chargers'] as List? ?? [];

      if (cList.length >= 3) {
        chargers.add(
          Charger(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            connector: cList[0],
            maxPowerKw:
                int.tryParse(cList[1].toString().replaceAll('kW', '')) ?? 7,
            status: cList[2],
          ),
        );
      } else {
        chargers.add(
          Charger(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            connector: 'Type2',
            maxPowerKw: 7,
            status: 'available',
          ),
        );
      }

      return Station(
        id: json['id'] as String,
        name: json['name'] ?? json['owner_name'] ?? '',
        lat: (json['latitude'] ?? 0).toDouble(),
        lng: (json['longitude'] ?? 0).toDouble(),
        address: json['address'] ?? '',
        chargers: chargers,
        mobile: json['mobile'].toString(),
        ownerName: json['owner_name'] ?? '',
      );
    } catch (e) {
      print('Error fetching station $id: $e');
      throw Exception('Failed to get station: $e');
    }
  }

  /// Create a booking
  Future<Booking> createBooking(
    String stationId,
    String chargerId,
    DateTime start,
    DateTime end,
  ) async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 400));
    return Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      stationId: stationId,
      chargerId: chargerId,
      start: start,
      end: end,
      status: 'confirmed',
    );
  }

  /// Start a charging session
  Future<Session> startSession(String bookingId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Session(
      id: 'sess-${DateTime.now().millisecondsSinceEpoch}',
      bookingId: bookingId,
      start: DateTime.now(),
      energyKwh: 0.0,
      cost: 0.0,
    );
  }

  /// Stop a charging session
  Future<Session> stopSession(String sessionId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Session(
      id: sessionId,
      bookingId: 'b1',
      start: DateTime.now().subtract(const Duration(minutes: 30)),
      stop: DateTime.now(),
      energyKwh: 12.3,
      cost: 1500.0,
    );
  }
}

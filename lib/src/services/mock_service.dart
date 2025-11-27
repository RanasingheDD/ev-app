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
      final List data = response.data;
      print(response);
      return data.map((json) {
        final chargers = (json['chargers'] as List).map((c) {
          return Charger(
            id: c['id'],
            connector: c['connector'],
            maxPowerKw: (c['maxPowerKw'] as num).toDouble(),
            status: c['status'],
          );
        }).toList();

        return Station(
          id: json['id'],
          name: json['owner_name'],
          lat: (json['lat'] as num).toDouble(),
          lng: (json['lng'] as num).toDouble(),
          address: json['address'],
          chargers: chargers,
        );
      }).toList();
    } catch (e) {
      throw Exception('Failed to fetch stations: $e');
    }
  }

  /// Get single station by ID (from API)
  Future<Station> getStation(String id) async {
    try {
      final response = await dio.get('/stations/$id');
      final json = response.data;

      final chargers = (json['chargers'] as List).map((c) {
        return Charger(
          id: c['id'],
          connector: c['connector'],
          maxPowerKw: (c['maxPowerKw'] as num).toDouble(),
          status: c['status'],
        );
      }).toList();

      return Station(
        id: json['id'],
        name: json['name'],
        lat: (json['lat'] as num).toDouble(),
        lng: (json['lng'] as num).toDouble(),
        address: json['address'],
        chargers: chargers,
      );
    } catch (e) {
      throw Exception('Failed to get station: $e');
    }
  }

  /// Get a single station by ID
  /*Future<Station> getStation(String id) async {
    final all = await fetchStations();
    return all.firstWhere((s) => s.id == id);
  }*/

  /// Create a booking
  Future<Booking> createBooking(String stationId, String chargerId, DateTime start, DateTime end) async {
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

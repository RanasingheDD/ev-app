import 'dart:async';
import '../models/station.dart';
import '../models/booking.dart';
import '../models/session.dart';

class MockService {
  // return list of stations (hard-coded)
  Future<List<Station>> fetchStations() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      Station(id: 's1', name: 'Colombo EV Hub', lat: 6.915, lng: 79.864, address: 'Colombo 7', chargers: [
        Charger(id: 'c1', connector: 'Type2', maxPowerKw: 7.0, status: 'available'),
        Charger(id: 'c2', connector: 'CCS', maxPowerKw: 50.0, status: 'available'),
      ]),
      Station(id: 's2', name: 'Kandy EV Station', lat: 7.2906, lng: 80.6337, address: 'Kandy', chargers: [
        Charger(id: 'c3', connector: 'Type2', maxPowerKw: 7.0, status: 'occupied'),
      ]),
    ];
  }

  Future<Station> getStation(String id) async {
    final all = await fetchStations();
    return all.firstWhere((s) => s.id == id);
  }

  Future<Booking> createBooking(String stationId, String chargerId, DateTime start, DateTime end) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return Booking(id: DateTime.now().millisecondsSinceEpoch.toString(), stationId: stationId, chargerId: chargerId, start: start, end: end, status: 'confirmed');
  }

  Future<Session> startSession(String bookingId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Session(id: 'sess-${DateTime.now().millisecondsSinceEpoch}', bookingId: bookingId, start: DateTime.now(), energyKwh: 0.0, cost: 0.0);
  }

  Future<Session> stopSession(String sessionId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Session(id: sessionId, bookingId: 'b1', start: DateTime.now().subtract(const Duration(minutes: 30)), stop: DateTime.now(), energyKwh: 12.3, cost: 1500.0);
  }
}

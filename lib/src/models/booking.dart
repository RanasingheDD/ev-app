class Booking {
  final String id;
  final String stationId;
  final String chargerId;
  final DateTime start;
  final DateTime end;
  final String status;
  Booking({
    required this.id,
    required this.stationId,
    required this.chargerId,
    required this.start,
    required this.end,
    required this.status,
  });
  factory Booking.fromJson(Map<String, dynamic> j) => Booking(
    id: j['id'],
    stationId: j['stationId'],
    chargerId: j['chargerId'],
    start: DateTime.parse(j['start']),
    end: DateTime.parse(j['end']),
    status: j['status'] ?? 'confirmed',
  );
}

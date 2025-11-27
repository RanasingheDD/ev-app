class Session {
  final String id;
  final String bookingId;
  final DateTime start;
  final DateTime? stop;
  final double energyKwh;
  final double cost;
  Session({
    required this.id,
    required this.bookingId,
    required this.start,
    this.stop,
    required this.energyKwh,
    required this.cost,
  });
  factory Session.fromJson(Map<String, dynamic> j) => Session(
    id: j['id'],
    bookingId: j['bookingId'],
    start: DateTime.parse(j['start']),
    stop: j['stop'] == null ? null : DateTime.parse(j['stop']),
    energyKwh: (j['energyKwh'] ?? 0).toDouble(),
    cost: (j['cost'] ?? 0).toDouble(),
  );
}

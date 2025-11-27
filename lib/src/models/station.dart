class Station {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final String address;
  final List<Charger> chargers;
  Station({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.address,
    required this.chargers,
  });
  factory Station.fromJson(Map<String, dynamic> j) => Station(
    id: j['id'],
    name: j['name'],
    lat: (j['lat'] ?? 0).toDouble(),
    lng: (j['lng'] ?? 0).toDouble(),
    address: j['address'] ?? '',
    chargers: (j['chargers'] as List? ?? [])
        .map((c) => Charger.fromJson(c))
        .toList(),
  );
}

class Charger {
  final String id;
  final String connector;
  final double maxPowerKw;
  final String status;
  Charger({
    required this.id,
    required this.connector,
    required this.maxPowerKw,
    required this.status,
  });
  factory Charger.fromJson(Map<String, dynamic> j) => Charger(
    id: j['id'],
    connector: j['connector'] ?? 'Type2',
    maxPowerKw: (j['maxPowerKw'] ?? 7.0).toDouble(),
    status: j['status'] ?? 'available',
  );
}

class Station {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final String address;
  final String mobile; // changed from Long to String
  final String ownerName; // fixed naming
  final List<Charger> chargers;

  Station({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.address,
    required this.chargers,
    required this.mobile,
    required this.ownerName,
  });

  factory Station.fromJson(Map<String, dynamic> j) => Station(
    id: j['id'].toString(),
    name: j['name'] ?? '',
    lat: (j['latitude'] ?? 0).toDouble(),
    lng: (j['longitude'] ?? 0).toDouble(),
    address: j['address'] ?? '',
    chargers: (j['chargers'] as List? ?? [])
        .map(
          (c) => c is String
              ? Charger(connector: c) // if backend sends list of strings
              : Charger.fromJson(c),
        ) // if backend sends list of objects
        .toList(),
    mobile: j['mobile'].toString(),
    ownerName: j['owner_name'] ?? '',
  );
}

class Charger {
  final String id;
  final String connector;
  final int maxPowerKw;
  final String status;

  Charger({
    this.id = '',
    this.connector = 'Type2',
    this.maxPowerKw = 10,
    this.status = 'available',
  });

  factory Charger.fromJson(Map<String, dynamic> j) => Charger(
    //id: j['id'] ?? '',
    connector: j['connector'] ?? 'Type2',
    maxPowerKw: (j['maxPowerKw'] ?? 7.0).toDouble(),
    status: j['status'] ?? 'available',
  );
}

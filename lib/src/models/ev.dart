import 'package:flutter/material.dart';

class EV {
  final String id;
  final String make;
  final String model;
  final int year;
  final double batteryKwh;
  final double maxChargeKw;
  EV({
    required this.id,
    required this.make,
    required this.model,
    required this.year,
    required this.batteryKwh,
    required this.maxChargeKw,
  });
  factory EV.fromJson(Map<String, dynamic> j) => EV(
    id: j['id'] ?? UniqueKey().toString(),
    make: j['make'] ?? '',
    model: j['model'] ?? '',
    year: j['year'] ?? 0,
    batteryKwh: (j['batteryKwh'] ?? 0).toDouble(),
    maxChargeKw: (j['maxChargeKw'] ?? 0).toDouble(),
  );
}

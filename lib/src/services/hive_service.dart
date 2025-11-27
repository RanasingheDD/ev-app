import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static Future init() async {
    await Hive.initFlutter();
    // register adapters if used
  }
}

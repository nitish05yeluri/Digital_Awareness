import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String marketDataBox = 'market_data';
  static const String settingsBox = 'settings';

  static Future<void> saveMarketData(String key, dynamic data) async {
    final box = Hive.box(marketDataBox);
    await box.put(key, data);
  }

  static dynamic getMarketData(String key) {
    final box = Hive.box(marketDataBox);
    return box.get(key);
  }

  static Future<void> saveSetting(String key, dynamic value) async {
    final box = Hive.box(settingsBox);
    await box.put(key, value);
  }

  static dynamic getSetting(String key) {
    final box = Hive.box(settingsBox);
    return box.get(key);
  }
  
  static Future<void> clearAll() async {
    await Hive.box(marketDataBox).clear();
    await Hive.box(settingsBox).clear();
  }
}

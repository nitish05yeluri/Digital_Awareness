import 'package:hive_flutter/hive_flutter.dart';

part 'market_data.g.dart';

@HiveType(typeId: 0)
class MarketData {
  @HiveField(0)
  final String cropName;
  @HiveField(1)
  final double currentPrice;
  @HiveField(2)
  final double previousPrice;
  @HiveField(3)
  final String mandiName;
  @HiveField(4)
  final DateTime lastUpdated;

  MarketData({
    required this.cropName,
    required this.currentPrice,
    required this.previousPrice,
    required this.mandiName,
    required this.lastUpdated,
  });

  factory MarketData.fromJson(Map<String, dynamic> json) {
    return MarketData(
      cropName: json['cropName'] ?? '',
      currentPrice: (json['currentPrice'] ?? 0.0).toDouble(),
      previousPrice: (json['previousPrice'] ?? 0.0).toDouble(),
      mandiName: json['mandiName'] ?? '',
      lastUpdated: DateTime.parse(json['lastUpdated'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cropName': cropName,
      'currentPrice': currentPrice,
      'previousPrice': previousPrice,
      'mandiName': mandiName,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }
}

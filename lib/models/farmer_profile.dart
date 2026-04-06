import 'dart:convert';

/// Kisan Mitra — Farmer Profile Model
///
/// Stores comprehensive data for the registration wizard, including
/// personal, location, farm, and preference details.
class FarmerProfile {
  final String uid;
  final String fullName;
  final String mobileNumber;
  final String? email;
  final String dob;
  
  // Location
  final String state;
  final String district;
  final String mandal;
  final String village;
  final String pinCode;

  // Farm Details
  final double farmSize;
  final String unit;
  final String landType;
  final List<String> primaryCrops;
  final String waterSource;
  final String category;

  // Preferences
  final String preferredLanguage;
  final bool notificationsConsent;

  FarmerProfile({
    required this.uid,
    required this.fullName,
    required this.mobileNumber,
    this.email,
    required this.dob,
    required this.state,
    required this.district,
    required this.mandal,
    required this.village,
    required this.pinCode,
    required this.farmSize,
    required this.unit,
    required this.landType,
    required this.primaryCrops,
    required this.waterSource,
    required this.category,
    required this.preferredLanguage,
    required this.notificationsConsent,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'mobileNumber': mobileNumber,
      'email': email,
      'dob': dob,
      'state': state,
      'district': district,
      'mandal': mandal,
      'village': village,
      'pinCode': pinCode,
      'farmSize': farmSize,
      'unit': unit,
      'landType': landType,
      'primaryCrops': primaryCrops,
      'waterSource': waterSource,
      'category': category,
      'preferredLanguage': preferredLanguage,
      'notificationsConsent': notificationsConsent,
    };
  }

  factory FarmerProfile.fromMap(Map<String, dynamic> map) {
    return FarmerProfile(
      uid: map['uid'] ?? '',
      fullName: map['fullName'] ?? '',
      mobileNumber: map['mobileNumber'] ?? '',
      email: map['email'],
      dob: map['dob'] ?? '',
      state: map['state'] ?? '',
      district: map['district'] ?? '',
      mandal: map['mandal'] ?? '',
      village: map['village'] ?? '',
      pinCode: map['pinCode'] ?? '',
      farmSize: (map['farmSize'] ?? 0.0).toDouble(),
      unit: map['unit'] ?? '',
      landType: map['landType'] ?? '',
      primaryCrops: List<String>.from(map['primaryCrops'] ?? []),
      waterSource: map['waterSource'] ?? '',
      category: map['category'] ?? '',
      preferredLanguage: map['preferredLanguage'] ?? 'English',
      notificationsConsent: map['notificationsConsent'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory FarmerProfile.fromJson(String source) =>
      FarmerProfile.fromMap(json.decode(source));
}

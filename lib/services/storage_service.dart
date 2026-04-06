import 'package:shared_preferences/shared_preferences.dart';
import '../models/farmer_profile.dart';
import 'persistence_stub.dart'
    if (dart.library.io) 'persistence_mobile.dart'
    if (dart.library.html) 'persistence_web.dart';

/// Kisan Mitra — Storage Service
///
/// Multi-platform offline-first storage using conditional imports:
/// - Mobile: JSON Files (Android/iOS)
/// - Web: LocalStorage (SharedPreferences default)
class StorageService {
  static const _loggedInMobileKey = 'logged_in_mobile';

  static Future<void> saveProfile(FarmerProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    
    // ── Platform-specific persistence ──────────────────
    final provider = getProvider();
    await provider.save(profile);

    // ── Global session state ──────────────────────────
    await prefs.setString(_loggedInMobileKey, profile.mobileNumber);
    await prefs.setString('farmer_uid', profile.uid);
  }

  static Future<FarmerProfile?> loadCurrentProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final mobile = prefs.getString(_loggedInMobileKey);
    if (mobile == null) return null;

    final provider = getProvider();
    return provider.load(mobile);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loggedInMobileKey);
  }

  static String generateUID() {
    return 'KM-${DateTime.now().millisecondsSinceEpoch}';
  }
}

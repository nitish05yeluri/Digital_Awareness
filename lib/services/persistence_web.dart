import 'package:shared_preferences/shared_preferences.dart';
import '../models/farmer_profile.dart';
import 'persistence_stub.dart';

class WebPersistenceProvider implements PersistenceProvider {
  static const _profileKeyPrefix = 'farmer_profile_';

  @override
  Future<void> save(FarmerProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_profileKeyPrefix${profile.mobileNumber}', profile.toJson());
  }

  @override
  Future<FarmerProfile?> load(String mobile) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString('$_profileKeyPrefix$mobile');
    if (jsonStr != null) return FarmerProfile.fromJson(jsonStr);
    return null;
  }
}

PersistenceProvider getProvider() => WebPersistenceProvider();

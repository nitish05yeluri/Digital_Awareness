import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/farmer_profile.dart';
import 'persistence_stub.dart';

class MobilePersistenceProvider implements PersistenceProvider {
  @override
  Future<void> save(FarmerProfile profile) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/farmer_${profile.mobileNumber}.json');
    await file.writeAsString(profile.toJson());
  }

  @override
  Future<FarmerProfile?> load(String mobile) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/farmer_$mobile.json');
    if (await file.exists()) {
      return FarmerProfile.fromJson(await file.readAsString());
    }
    return null;
  }
}

PersistenceProvider getProvider() => MobilePersistenceProvider();

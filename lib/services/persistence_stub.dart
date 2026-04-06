import '../models/farmer_profile.dart';

abstract class PersistenceProvider {
  Future<void> save(FarmerProfile profile);
  Future<FarmerProfile?> load(String mobile);
}

PersistenceProvider getProvider() => throw UnsupportedError('Cannot create a provider');

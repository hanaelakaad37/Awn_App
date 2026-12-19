
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/profile_entity.dart';
import '../models/profile_model.dart';

class ProfileLocalDataSource {
  final SharedPreferences _preferences;

  ProfileLocalDataSource(this._preferences);

  static const String _profileKey = 'cached_profile';

  Future<void> cacheProfile(ProfileEntity profile) async {
    final profileModel = ProfileModel(
      id: profile.id,
      fullName: profile.fullName,
      email: profile.email,
      phoneNumber: profile.phoneNumber,
      imageUrl: profile.imageUrl,
      role: profile.role,
      createdAt: profile.createdAt,
    );

    final profileJson = jsonEncode(profileModel.toJson());

    await _preferences.setString(_profileKey, profileJson);
  }

  ProfileModel? getCachedProfile() {
    final cachedData = _preferences.getString(_profileKey);

    if (cachedData == null) return null;

    try {
      final decodedData = jsonDecode(cachedData) as Map<String, dynamic>;

      return ProfileModel.fromJson(decodedData);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearCachedProfile() async {
    await _preferences.remove(_profileKey);
  }
}

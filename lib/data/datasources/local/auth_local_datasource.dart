import 'package:hive_flutter/hive_flutter.dart';

class AuthLocalDataSource {
  final Box _cache = Hive.box('user_cache');

  Future<void> cacheUserData(Map<String, dynamic> userData) async {
    await _cache.put('auth_user_data', userData);
    await _cache.put('auth_session_active', true);
  }

  Map<String, dynamic>? getCachedUserData() {
    final data = _cache.get('auth_user_data');
    if (data is Map) {
      return Map<String, dynamic>.from(data as Map);
    }
    return null;
  }

  Future<void> clearAuthData() async {
    await _cache.delete('auth_user_data');
    await _cache.delete('auth_session_active');
  }

  bool hasCachedSession() {
    return _cache.get('auth_session_active', defaultValue: false) as bool;
  }
}

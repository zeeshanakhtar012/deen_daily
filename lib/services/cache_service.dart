import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CacheService extends GetxService {
  final Map<String, Box> _boxes = {};

  Future<CacheService> init() async {
    return this;
  }

  Future<Box> _getBox(String boxName) async {
    if (!_boxes.containsKey(boxName)) {
      _boxes[boxName] = await Hive.openBox(boxName);
    }
    return _boxes[boxName]!;
  }

  Future<void> cacheData<T>(String boxName, String key, T data, {Duration? expiry}) async {
    final box = await _getBox(boxName);
    final cacheEntry = {
      'data': data,
      'cachedAt': DateTime.now().toIso8601String(),
      'expiry': expiry?.inMilliseconds,
    };
    await box.put(key, cacheEntry);
  }

  T? getData<T>(String boxName, String key) {
    final box = _boxes[boxName];
    if (box == null) return null;

    final entry = box.get(key);
    if (entry == null) return null;

    if (isExpired(boxName, key)) {
      removeData(boxName, key);
      return null;
    }

    return entry['data'] as T?;
  }

  Future<void> removeData(String boxName, String key) async {
    final box = _boxes[boxName];
    if (box != null) {
      await box.delete(key);
    }
  }

  Future<void> clearBox(String boxName) async {
    final box = _boxes[boxName];
    if (box != null) {
      await box.clear();
    }
  }

  Future<void> clearAll() async {
    for (final box in _boxes.values) {
      await box.clear();
    }
    _boxes.clear();
  }

  bool isExpired(String boxName, String key) {
    final box = _boxes[boxName];
    if (box == null) return true;

    final entry = box.get(key);
    if (entry == null) return true;

    final expiryMs = entry['expiry'] as int?;
    if (expiryMs == null) return false;

    final cachedAt = DateTime.tryParse(entry['cachedAt'] as String? ?? '');
    if (cachedAt == null) return true;

    final expiry = Duration(milliseconds: expiryMs);
    return DateTime.now().difference(cachedAt) > expiry;
  }

  DateTime? getCachedAt(String boxName, String key) {
    final box = _boxes[boxName];
    if (box == null) return null;

    final entry = box.get(key);
    if (entry == null) return null;

    final cachedAt = DateTime.tryParse(entry['cachedAt'] as String? ?? '');
    return cachedAt;
  }
}

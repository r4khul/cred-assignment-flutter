import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CacheService {
  static const String _billsCachePrefix = 'bills_cache_';
  static const String _timestampPrefix = 'timestamp_';
  static const Duration _cacheValidDuration = Duration(minutes: 30);

  Future<void> saveBillsData(String key, Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = json.encode(data);
    await prefs.setString('$_billsCachePrefix$key', jsonString);
    await prefs.setInt('$_timestampPrefix$key', DateTime.now().millisecondsSinceEpoch);
  }

  Future<Map<String, dynamic>?> getBillsData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    
    final timestamp = prefs.getInt('$_timestampPrefix$key');
    if (timestamp == null) return null;

    final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();
    
    if (now.difference(cacheTime) > _cacheValidDuration) {
      await clearBillsCache(key);
      return null;
    }

    final jsonString = prefs.getString('$_billsCachePrefix$key');
    if (jsonString == null) return null;

    return json.decode(jsonString) as Map<String, dynamic>;
  }

  Future<void> clearBillsCache(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_billsCachePrefix$key');
    await prefs.remove('$_timestampPrefix$key');
  }

  Future<void> clearAllCache() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((key) => 
      key.startsWith(_billsCachePrefix) || key.startsWith(_timestampPrefix)
    ).toList();
    
    for (final key in keys) {
      await prefs.remove(key);
    }
  }
}


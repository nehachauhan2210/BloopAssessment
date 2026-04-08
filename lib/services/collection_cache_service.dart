import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../models/collection.dart';

class CollectionCacheService {
  static const String _boxName = 'collections_cache';
  late Box _box;

  Future<void> init() async {
    final dir = await getApplicationSupportDirectory();
    Hive.init(dir.path);
    _box = await Hive.openBox(_boxName);
  }

  Future<void> saveCollections(String key, List<CollectionModel> collections) async {
    final data = collections.map((c) => c.toJson()).toList();
    await _box.put(key, jsonEncode(data));
  }

  List<CollectionModel>? getCollections(String key) {
    final data = _box.get(key);
    if (data == null) return null;
    
    try {
      final decoded = jsonDecode(data as String) as List;
      return decoded
          .map((item) => CollectionModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}

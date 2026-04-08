import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/collection.dart';
import '../models/collection_section.dart';
import '../services/collection_cache_service.dart';
import '../services/firestore_service.dart';

part 'collection_provider.g.dart';

@riverpod
class CollectionList extends _$CollectionList {
  final _cacheService = CollectionCacheService();
  final _firestoreService = CollectionFirestoreService();
  static const _cacheKey = 'collection_list';

  @override
  Future<List<CollectionModel>> build() async {
    await _cacheService.init();
    
    final cachedData = _cacheService.getCollections(_cacheKey);
    if (cachedData != null) {
      // Background refresh
      unawaited(_fetchAndCache());
      return cachedData;
    }

    return _fetchAndCache();
  }

  Future<List<CollectionModel>> _fetchAndCache() async {
    try {
      final freshData = await _firestoreService.fetchCollections();
      await _cacheService.saveCollections(_cacheKey, freshData);
      state = AsyncData(freshData);
      return freshData;
    } catch (e, st) {
      if (state.hasValue) {
        return state.value!;
      }
      state = AsyncError(e, st);
      rethrow;
    }
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    await _fetchAndCache();
  }
}

@riverpod
class CollectionSections extends _$CollectionSections {
  @override
  Future<List<CollectionSectionModel>> build(String collectionId) async {
    final firestoreService = CollectionFirestoreService();
    return firestoreService.fetchSections(collectionId);
  }
}

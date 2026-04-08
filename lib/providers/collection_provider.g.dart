// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$collectionListHash() => r'41e0a7eaed04bbf0ea271565308e0e5aefcf6740';

/// See also [CollectionList].
@ProviderFor(CollectionList)
final collectionListProvider = AutoDisposeAsyncNotifierProvider<CollectionList,
    List<CollectionModel>>.internal(
  CollectionList.new,
  name: r'collectionListProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$collectionListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CollectionList = AutoDisposeAsyncNotifier<List<CollectionModel>>;
String _$collectionSectionsHash() =>
    r'3ed426a5d8f585f95d9a96e3157ef320999282b9';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$CollectionSections
    extends BuildlessAutoDisposeAsyncNotifier<List<CollectionSectionModel>> {
  late final String collectionId;

  FutureOr<List<CollectionSectionModel>> build(
    String collectionId,
  );
}

/// See also [CollectionSections].
@ProviderFor(CollectionSections)
const collectionSectionsProvider = CollectionSectionsFamily();

/// See also [CollectionSections].
class CollectionSectionsFamily
    extends Family<AsyncValue<List<CollectionSectionModel>>> {
  /// See also [CollectionSections].
  const CollectionSectionsFamily();

  /// See also [CollectionSections].
  CollectionSectionsProvider call(
    String collectionId,
  ) {
    return CollectionSectionsProvider(
      collectionId,
    );
  }

  @override
  CollectionSectionsProvider getProviderOverride(
    covariant CollectionSectionsProvider provider,
  ) {
    return call(
      provider.collectionId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'collectionSectionsProvider';
}

/// See also [CollectionSections].
class CollectionSectionsProvider extends AutoDisposeAsyncNotifierProviderImpl<
    CollectionSections, List<CollectionSectionModel>> {
  /// See also [CollectionSections].
  CollectionSectionsProvider(
    String collectionId,
  ) : this._internal(
          () => CollectionSections()..collectionId = collectionId,
          from: collectionSectionsProvider,
          name: r'collectionSectionsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$collectionSectionsHash,
          dependencies: CollectionSectionsFamily._dependencies,
          allTransitiveDependencies:
              CollectionSectionsFamily._allTransitiveDependencies,
          collectionId: collectionId,
        );

  CollectionSectionsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.collectionId,
  }) : super.internal();

  final String collectionId;

  @override
  FutureOr<List<CollectionSectionModel>> runNotifierBuild(
    covariant CollectionSections notifier,
  ) {
    return notifier.build(
      collectionId,
    );
  }

  @override
  Override overrideWith(CollectionSections Function() create) {
    return ProviderOverride(
      origin: this,
      override: CollectionSectionsProvider._internal(
        () => create()..collectionId = collectionId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        collectionId: collectionId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<CollectionSections,
      List<CollectionSectionModel>> createElement() {
    return _CollectionSectionsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CollectionSectionsProvider &&
        other.collectionId == collectionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, collectionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CollectionSectionsRef
    on AutoDisposeAsyncNotifierProviderRef<List<CollectionSectionModel>> {
  /// The parameter `collectionId` of this provider.
  String get collectionId;
}

class _CollectionSectionsProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<CollectionSections,
        List<CollectionSectionModel>> with CollectionSectionsRef {
  _CollectionSectionsProviderElement(super.provider);

  @override
  String get collectionId =>
      (origin as CollectionSectionsProvider).collectionId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$communityRepositoryHash() =>
    r'c0213565db20d0718f3d652f65d782c0bba38e16';

/// Community Repository Provider
///
/// Copied from [communityRepository].
@ProviderFor(communityRepository)
final communityRepositoryProvider =
    AutoDisposeProvider<CommunityRepository>.internal(
  communityRepository,
  name: r'communityRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CommunityRepositoryRef = AutoDisposeProviderRef<CommunityRepository>;
String _$communityPostDetailHash() =>
    r'f592d06f8e82dbff5033b8b558dc0c443c40eb5e';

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

/// Community Post Detail Provider
///
/// Copied from [communityPostDetail].
@ProviderFor(communityPostDetail)
const communityPostDetailProvider = CommunityPostDetailFamily();

/// Community Post Detail Provider
///
/// Copied from [communityPostDetail].
class CommunityPostDetailFamily extends Family<AsyncValue<CommunityPostModel>> {
  /// Community Post Detail Provider
  ///
  /// Copied from [communityPostDetail].
  const CommunityPostDetailFamily();

  /// Community Post Detail Provider
  ///
  /// Copied from [communityPostDetail].
  CommunityPostDetailProvider call(
    String postId,
  ) {
    return CommunityPostDetailProvider(
      postId,
    );
  }

  @override
  CommunityPostDetailProvider getProviderOverride(
    covariant CommunityPostDetailProvider provider,
  ) {
    return call(
      provider.postId,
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
  String? get name => r'communityPostDetailProvider';
}

/// Community Post Detail Provider
///
/// Copied from [communityPostDetail].
class CommunityPostDetailProvider
    extends AutoDisposeFutureProvider<CommunityPostModel> {
  /// Community Post Detail Provider
  ///
  /// Copied from [communityPostDetail].
  CommunityPostDetailProvider(
    String postId,
  ) : this._internal(
          (ref) => communityPostDetail(
            ref as CommunityPostDetailRef,
            postId,
          ),
          from: communityPostDetailProvider,
          name: r'communityPostDetailProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$communityPostDetailHash,
          dependencies: CommunityPostDetailFamily._dependencies,
          allTransitiveDependencies:
              CommunityPostDetailFamily._allTransitiveDependencies,
          postId: postId,
        );

  CommunityPostDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.postId,
  }) : super.internal();

  final String postId;

  @override
  Override overrideWith(
    FutureOr<CommunityPostModel> Function(CommunityPostDetailRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CommunityPostDetailProvider._internal(
        (ref) => create(ref as CommunityPostDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        postId: postId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<CommunityPostModel> createElement() {
    return _CommunityPostDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CommunityPostDetailProvider && other.postId == postId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, postId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CommunityPostDetailRef
    on AutoDisposeFutureProviderRef<CommunityPostModel> {
  /// The parameter `postId` of this provider.
  String get postId;
}

class _CommunityPostDetailProviderElement
    extends AutoDisposeFutureProviderElement<CommunityPostModel>
    with CommunityPostDetailRef {
  _CommunityPostDetailProviderElement(super.provider);

  @override
  String get postId => (origin as CommunityPostDetailProvider).postId;
}

String _$communityPostListHash() => r'ec5626668b5d863df49f026c59d5e31b4ed01c14';

abstract class _$CommunityPostList
    extends BuildlessAutoDisposeAsyncNotifier<List<CommunityPostModel>> {
  late final String location;
  late final String? category;

  FutureOr<List<CommunityPostModel>> build(
    String location, {
    String? category,
  });
}

/// Community Post List Provider (위치별, 카테고리별)
///
/// Copied from [CommunityPostList].
@ProviderFor(CommunityPostList)
const communityPostListProvider = CommunityPostListFamily();

/// Community Post List Provider (위치별, 카테고리별)
///
/// Copied from [CommunityPostList].
class CommunityPostListFamily
    extends Family<AsyncValue<List<CommunityPostModel>>> {
  /// Community Post List Provider (위치별, 카테고리별)
  ///
  /// Copied from [CommunityPostList].
  const CommunityPostListFamily();

  /// Community Post List Provider (위치별, 카테고리별)
  ///
  /// Copied from [CommunityPostList].
  CommunityPostListProvider call(
    String location, {
    String? category,
  }) {
    return CommunityPostListProvider(
      location,
      category: category,
    );
  }

  @override
  CommunityPostListProvider getProviderOverride(
    covariant CommunityPostListProvider provider,
  ) {
    return call(
      provider.location,
      category: provider.category,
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
  String? get name => r'communityPostListProvider';
}

/// Community Post List Provider (위치별, 카테고리별)
///
/// Copied from [CommunityPostList].
class CommunityPostListProvider extends AutoDisposeAsyncNotifierProviderImpl<
    CommunityPostList, List<CommunityPostModel>> {
  /// Community Post List Provider (위치별, 카테고리별)
  ///
  /// Copied from [CommunityPostList].
  CommunityPostListProvider(
    String location, {
    String? category,
  }) : this._internal(
          () => CommunityPostList()
            ..location = location
            ..category = category,
          from: communityPostListProvider,
          name: r'communityPostListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$communityPostListHash,
          dependencies: CommunityPostListFamily._dependencies,
          allTransitiveDependencies:
              CommunityPostListFamily._allTransitiveDependencies,
          location: location,
          category: category,
        );

  CommunityPostListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.location,
    required this.category,
  }) : super.internal();

  final String location;
  final String? category;

  @override
  FutureOr<List<CommunityPostModel>> runNotifierBuild(
    covariant CommunityPostList notifier,
  ) {
    return notifier.build(
      location,
      category: category,
    );
  }

  @override
  Override overrideWith(CommunityPostList Function() create) {
    return ProviderOverride(
      origin: this,
      override: CommunityPostListProvider._internal(
        () => create()
          ..location = location
          ..category = category,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        location: location,
        category: category,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<CommunityPostList,
      List<CommunityPostModel>> createElement() {
    return _CommunityPostListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CommunityPostListProvider &&
        other.location == location &&
        other.category == category;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, location.hashCode);
    hash = _SystemHash.combine(hash, category.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CommunityPostListRef
    on AutoDisposeAsyncNotifierProviderRef<List<CommunityPostModel>> {
  /// The parameter `location` of this provider.
  String get location;

  /// The parameter `category` of this provider.
  String? get category;
}

class _CommunityPostListProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<CommunityPostList,
        List<CommunityPostModel>> with CommunityPostListRef {
  _CommunityPostListProviderElement(super.provider);

  @override
  String get location => (origin as CommunityPostListProvider).location;
  @override
  String? get category => (origin as CommunityPostListProvider).category;
}

String _$communityLikeActionHash() =>
    r'b4631ba94cebce0e1224bcae23f3a775f8e4d78e';

/// Like Toggle Action
///
/// Copied from [CommunityLikeAction].
@ProviderFor(CommunityLikeAction)
final communityLikeActionProvider =
    AutoDisposeAsyncNotifierProvider<CommunityLikeAction, void>.internal(
  CommunityLikeAction.new,
  name: r'communityLikeActionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityLikeActionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CommunityLikeAction = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member

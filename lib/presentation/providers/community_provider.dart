import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/community_repository.dart';
import '../../data/models/community_post_model.dart';

part 'community_provider.g.dart';

/// Community Repository Provider
@riverpod
CommunityRepository communityRepository(CommunityRepositoryRef ref) {
  return CommunityRepository();
}

/// Community Post List Provider (위치별, 카테고리별)
@riverpod
class CommunityPostList extends _$CommunityPostList {
  String? _category;

  @override
  Future<List<CommunityPostModel>> build(String location, {String? category}) async {
    _category = category;
    final repository = ref.watch(communityRepositoryProvider);
    return await repository.getPosts(
      location: location,
      category: category,
    );
  }

  // 새로고침
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(communityRepositoryProvider);
      return await repository.getPosts(
        location: location,
        category: _category,
      );
    });
  }

  // 게시글 추가
  Future<void> addPost(CommunityPostModel post) async {
    final repository = ref.read(communityRepositoryProvider);
    await repository.createPost(post);
    await refresh();
  }

  // 카테고리 변경
  void changeCategory(String? category) {
    _category = category;
    ref.invalidateSelf();
  }
}

/// Community Post Detail Provider
@riverpod
Future<CommunityPostModel> communityPostDetail(
  CommunityPostDetailRef ref,
  String postId,
) async {
  final repository = ref.watch(communityRepositoryProvider);
  return await repository.getPostById(postId);
}

/// Like Toggle Action
@riverpod
class CommunityLikeAction extends _$CommunityLikeAction {
  @override
  FutureOr<void> build() {}

  Future<void> toggle(String postId, String userId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(communityRepositoryProvider);
      await repository.toggleLike(postId, userId);
    });
  }
}

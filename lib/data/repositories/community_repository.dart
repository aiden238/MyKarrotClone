import '../models/community_post_model.dart';
import '../../config/supabase_config.dart';

/// Community Repository - 동네생활 게시글 CRUD
class CommunityRepository {
  final _supabase = SupabaseConfig.client;

  // 게시글 목록 조회 (위치별, 카테고리별)
  Future<List<CommunityPostModel>> getPosts({
    required String location,
    String? category,
    int limit = 20,
    int offset = 0,
  }) async {
    var query = _supabase
        .from('community_posts')
        .select('*')
        .eq('location', location)
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);

    // 카테고리 필터 (전체가 아닌 경우)
    if (category != null && category != '전체') {
      query = query.eq('category', category);
    }

    final response = await query;

    return (response as List)
        .map((json) => CommunityPostModel.fromJson(json))
        .toList();
  }

  // 게시글 상세 조회
  Future<CommunityPostModel> getPostById(String id) async {
    final response = await _supabase
        .from('community_posts')
        .select('*')
        .eq('id', id)
        .single();

    // 조회수 증가
    await _supabase
        .from('community_posts')
        .update({'views': (response['views'] ?? 0) + 1})
        .eq('id', id);

    return CommunityPostModel.fromJson(response);
  }

  // 게시글 등록
  Future<CommunityPostModel> createPost(CommunityPostModel post) async {
    final response = await _supabase
        .from('community_posts')
        .insert(post.toJson())
        .select()
        .single();

    return CommunityPostModel.fromJson(response);
  }

  // 게시글 수정
  Future<CommunityPostModel> updatePost(String id, Map<String, dynamic> data) async {
    final response = await _supabase
        .from('community_posts')
        .update(data)
        .eq('id', id)
        .select()
        .single();

    return CommunityPostModel.fromJson(response);
  }

  // 게시글 삭제
  Future<void> deletePost(String id) async {
    await _supabase
        .from('community_posts')
        .delete()
        .eq('id', id);
  }

  // 좋아요 토글
  Future<void> toggleLike(String postId, String userId) async {
    // 좋아요 여부 확인
    final existing = await _supabase
        .from('post_likes')
        .select()
        .eq('post_id', postId)
        .eq('user_id', userId)
        .maybeSingle();

    if (existing != null) {
      // 좋아요 취소
      await _supabase
          .from('post_likes')
          .delete()
          .eq('post_id', postId)
          .eq('user_id', userId);

      // 게시글 likes 감소
      final post = await _supabase
          .from('community_posts')
          .select('likes')
          .eq('id', postId)
          .single();

      await _supabase
          .from('community_posts')
          .update({'likes': (post['likes'] ?? 1) - 1})
          .eq('id', postId);
    } else {
      // 좋아요 추가
      await _supabase
          .from('post_likes')
          .insert({
            'post_id': postId,
            'user_id': userId,
          });

      // 게시글 likes 증가
      final post = await _supabase
          .from('community_posts')
          .select('likes')
          .eq('id', postId)
          .single();

      await _supabase
          .from('community_posts')
          .update({'likes': (post['likes'] ?? 0) + 1})
          .eq('id', postId);
    }
  }

  // 댓글 수 업데이트
  Future<void> updateCommentCount(String postId) async {
    final count = await _supabase
        .from('post_comments')
        .select('id')
        .eq('post_id', postId);

    await _supabase
        .from('community_posts')
        .update({'comments': (count as List).length})
        .eq('id', postId);
  }
}

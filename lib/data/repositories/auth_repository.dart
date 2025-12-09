import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import '../models/user_model.dart';
import '../../config/supabase_config.dart';

/// Auth Repository - 인증 및 사용자 관리
class AuthRepository {
  final _supabase = SupabaseConfig.client;

  // 현재 사용자 ID
  String? get currentUserId => _supabase.auth.currentUser?.id;

  // 현재 사용자 정보
  Future<UserModel?> getCurrentUser() async {
    final userId = currentUserId;
    if (userId == null) return null;

    final response = await _supabase
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();

    return UserModel.fromJson(response);
  }

  // 이메일 로그인
  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final response = await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    return await _getUserProfile(response.user!.id);
  }

  // 이메일 회원가입
  Future<UserModel> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final response = await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'display_name': displayName},
    );

    return await _getUserProfile(response.user!.id);
  }

  // OAuth 로그인 (Google, Kakao, Naver, Apple)
  Future<bool> signInWithOAuth(supabase.OAuthProvider provider) async {
    final response = await _supabase.auth.signInWithOAuth(provider);
    return response;
  }

  // 로그아웃
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // 프로필 업데이트
  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    final userId = currentUserId;
    if (userId == null) throw Exception('Not authenticated');

    final response = await _supabase
        .from('profiles')
        .update(data)
        .eq('id', userId)
        .select()
        .single();

    return UserModel.fromJson(response);
  }

  // 프로필 조회 (private)
  Future<UserModel> _getUserProfile(String userId) async {
    final response = await _supabase
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();

    return UserModel.fromJson(response);
  }

  // 인증 상태 스트림
  Stream<supabase.AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import '../../data/repositories/auth_repository.dart';
import '../../data/models/user_model.dart';

part 'auth_provider.g.dart';

/// Auth Repository Provider
@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository();
}

/// Current User Provider
@riverpod
class CurrentUser extends _$CurrentUser {
  @override
  Future<UserModel?> build() async {
    final repository = ref.watch(authRepositoryProvider);
    return await repository.getCurrentUser();
  }

  // 로그인
  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(authRepositoryProvider);
      return await repository.signInWithEmail(
        email: email,
        password: password,
      );
    });
  }

  // OAuth 로그인
  Future<void> signInWithOAuth(supabase.OAuthProvider provider) async {
    final repository = ref.read(authRepositoryProvider);
    await repository.signInWithOAuth(provider);
    ref.invalidateSelf();
  }

  // 로그아웃
  Future<void> signOut() async {
    final repository = ref.read(authRepositoryProvider);
    await repository.signOut();
    state = const AsyncValue.data(null);
  }

  // 프로필 업데이트
  Future<void> updateProfile(Map<String, dynamic> data) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(authRepositoryProvider);
      return await repository.updateProfile(data);
    });
  }
}

/// Auth State Stream Provider
@riverpod
Stream<supabase.AuthState> authStateChanges(AuthStateChangesRef ref) {
  final repository = ref.watch(authRepositoryProvider);
  return repository.authStateChanges;
}

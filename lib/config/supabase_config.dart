import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase Client Configuration
class SupabaseConfig {
  static SupabaseClient get client => Supabase.instance.client;
  
  static Future<void> initialize({
    required String url,
    required String anonKey,
  }) async {
    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
      ),
    );
  }
}

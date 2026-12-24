import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';

class AuthService {
  static SupabaseClient get _client =>
      SupabaseService.client;

  // Student registration
  static Future<AuthResponse> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    return await _client.auth.signUp(
      email: email.trim(),
      password: password,
      data: {
        'full_name': fullName.trim(),
      },
    );
  }

  // Student and Admin login
  static Future<AuthResponse> login({
    required String email,
    required String password,
    required String expectedRole,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );

    try {
      final role = await getCurrentRole();

      if (role != expectedRole) {
        throw Exception('Unauthorized access');
      }

      return response;
    } catch (e) {
      await _client.auth.signOut();
      rethrow;
    }
  }

  // Get current user role
  static Future<String> getCurrentRole() async {
    final user = _client.auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final profile = await _client
        .from('profiles')
        .select('role')
        .eq('id', user.id)
        .single();

    return profile['role'] as String;
  }

  // Get current user
  static User? get currentUser =>
      _client.auth.currentUser;

  // Logout
  static Future<void> logout() async {
    await _client.auth.signOut();
  }
}
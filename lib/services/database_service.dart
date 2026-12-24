
import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';

class DatabaseService {
  static SupabaseClient get _client =>
      SupabaseService.client;

  // GET FACILITY CATEGORIES
  static Future<List<Map<String, dynamic>>>
  getCategories() async {
    final data = await _client
        .from('categories')
        .select()
        .order('name');

    return List<Map<String, dynamic>>.from(data);
  }

  // CREATE REPORT
  static Future<String> createReport({
    required int categoryId,
    required String title,
    required String description,
    required String location,
    String? photoPath,
    double? latitude,
    double? longitude,
  }) async {
    final user = _client.auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final data = await _client
        .from('reports')
        .insert({
      'student_id': user.id,
      'category_id': categoryId,
      'title': title.trim(),
      'description': description.trim(),
      'location': location.trim(),
      'photo_path': photoPath,
      'latitude': latitude,
      'longitude': longitude,
    })
        .select('id')
        .single();

    return data['id'] as String;
  }

  // READ ALL REPORTS (ADMIN)
  static Future<List<Map<String, dynamic>>>
  getAllReports() async {
    final data = await _client
        .from('reports')
        .select('*, categories(name), profiles(full_name)')
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }

  // READ STUDENT'S OWN REPORTS
  static Future<List<Map<String, dynamic>>>
  getMyReports() async {
    final user = _client.auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final data = await _client
        .from('reports')
        .select('*, categories(name)')
        .eq('student_id', user.id)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }

  // READ SINGLE REPORT
  static Future<Map<String, dynamic>> getReportById(
      String reportId,
      ) async {
    return await _client
        .from('reports')
        .select('*, categories(name), profiles(full_name)')
        .eq('id', reportId)
        .single();
  }

  // UPDATE REPORT (ADMIN)
  static Future<void> updateReport({
    required String reportId,
    required int categoryId,
    required String title,
    required String description,
    required String location,
    required String status,
    required String priority,
  }) async {
    await _client
        .from('reports')
        .update({
      'category_id': categoryId,
      'title': title.trim(),
      'description': description.trim(),
      'location': location.trim(),
      'status': status,
      'priority': priority,
    })
        .eq('id', reportId)
        .select('id')
        .single();
  }

  // UPDATE STATUS ONLY (ADMIN)
  static Future<void> updateReportStatus({
    required String reportId,
    required String status,
  }) async {
    await _client
        .from('reports')
        .update({
      'status': status,
    })
        .eq('id', reportId)
        .select('id')
        .single();
  }

  // DELETE REPORT (ADMIN)
  static Future<void> deleteReport(
      String reportId,
      ) async {
    await _client
        .from('reports')
        .delete()
        .eq('id', reportId)
        .select('id')
        .single();
  }

  // GET STUDENT NOTIFICATIONS
  static Future<List<Map<String, dynamic>>>
  getNotifications() async {
    final user = _client.auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final data = await _client
        .from('notifications')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }

  // MARK NOTIFICATION AS READ
  static Future<void> markNotificationAsRead(
      String notificationId,
      ) async {
    await _client
        .from('notifications')
        .update({'is_read': true})
        .eq('id', notificationId)
        .select('id')
        .single();
  }
}

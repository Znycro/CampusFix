
import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';

class StorageService {
  static const String bucket = 'report-photos';

  static SupabaseClient get _client =>
      SupabaseService.client;

  // UPLOAD REPORT PHOTO
  static Future<String> uploadPhoto({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final user = _client.auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    if (bytes.length > 5 * 1024 * 1024) {
      throw Exception('Image exceeds the 5 MB limit');
    }

    final extension =
    fileName.split('.').last.toLowerCase();

    const allowedTypes = {
      'jpg': 'image/jpeg',
      'jpeg': 'image/jpeg',
      'png': 'image/png',
      'webp': 'image/webp',
    };

    final contentType = allowedTypes[extension];

    if (contentType == null) {
      throw Exception('Unsupported image format');
    }

    final path =
        '${user.id}/${DateTime.now().microsecondsSinceEpoch}.$extension';

    await _client.storage.from(bucket).uploadBinary(
      path,
      bytes,
      fileOptions: FileOptions(
        contentType: contentType,
        upsert: false,
      ),
    );

    return path;
  }

  // GET TEMPORARY IMAGE URL
  static Future<String> getPhotoUrl(
      String photoPath,
      ) async {
    return await _client.storage
        .from(bucket)
        .createSignedUrl(photoPath, 300);
  }

  // DELETE REPORT PHOTO (ADMIN)
  static Future<void> deletePhoto(
      String photoPath,
      ) async {
    await _client.storage
        .from(bucket)
        .remove([photoPath]);
  }
}

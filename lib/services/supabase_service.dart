import 'package:supabase_flutter/supabase_flutter.dart';


class SupabaseService {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://qnamnkekdktrsrokgvpi.supabase.co',
      publishableKey: 'sb_publishable_QsPvL6FUPbjabpcG1yx_Vg_V4mX53ZK',
    );
  }

  static SupabaseClient get client {
    return Supabase.instance.client;
  }
}
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  const AppConfig({
    required this.supabaseUrl,
    required this.supabaseAnonKey,
  });

  final String supabaseUrl;
  final String supabaseAnonKey;

  bool get hasSupabaseCredentials =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  static Future<AppConfig> load() async {
    await dotenv.load(fileName: '.env');

    return AppConfig(
      supabaseUrl: dotenv.env['SUPABASE_URL']?.trim() ?? '',
      supabaseAnonKey: dotenv.env['SUPABASE_ANON_KEY']?.trim() ?? '',
    );
  }
}

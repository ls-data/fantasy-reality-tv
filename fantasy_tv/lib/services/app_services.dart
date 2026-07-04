import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/app_config.dart';
import '../database/local_database.dart';

class AppServices {
  AppServices._({
    required this.config,
    required this.localDatabase,
    this.supabase,
  });

  final AppConfig config;
  final LocalDatabase localDatabase;
  final SupabaseClient? supabase;

  static AppServices? _instance;

  static AppServices get instance {
    final services = _instance;
    if (services == null) {
      throw StateError('AppServices has not been initialized.');
    }
    return services;
  }

  static Future<AppServices> initialize() async {
    if (_instance != null) {
      return _instance!;
    }

    final config = await AppConfig.load();
    final localDatabase = LocalDatabase();

    SupabaseClient? supabase;
    if (config.hasSupabaseCredentials) {
      await Supabase.initialize(
        url: config.supabaseUrl,
        anonKey: config.supabaseAnonKey,
      );
      supabase = Supabase.instance.client;
    }

    _instance = AppServices._(
      config: config,
      localDatabase: localDatabase,
      supabase: supabase,
    );

    return _instance!;
  }

  @visibleForTesting
  AppServices.testing({
    required this.config,
    required this.localDatabase,
    this.supabase,
  });

  Future<void> dispose() async {
    await localDatabase.close();
    _instance = null;
  }
}

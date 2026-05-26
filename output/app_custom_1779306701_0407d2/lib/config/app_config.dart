import 'dart:convert';
import 'package:flutter/services.dart';

class AppConfig {
  static String appId = "quran_base";
  static String appName = "Quran Base App";
  static String primaryColor = "#1b4d3e";
  static String secondaryColor = "#c49a45";
  static String admobBannerId = "ca-app-pub-3940256099942544/6300978111";
  static String sqliteDbPath = "assets/quran.json";
  static String template = "quran";

  static Future<void> load() async {
    try {
      final String response = await rootBundle.loadString('assets/app_config.json');
      final data = json.decode(response);
      appId = data['app_id'] ?? 'unknown_app';
      appName = data['app_name'] ?? 'App';
      if (data['theme'] != null) {
        primaryColor = data['theme']['primary_color'] ?? '#1b4d3e';
        secondaryColor = data['theme']['secondary_color'] ?? '#c49a45';
      } else {
        primaryColor = data['primary_color'] ?? '#1b4d3e';
        secondaryColor = data['secondary_color'] ?? '#c49a45';
      }
      admobBannerId = data['admob_banner_id'] ?? 'ca-app-pub-3940256099942544/6300978111';
      sqliteDbPath = data['database_file'] ?? 'assets/quran.json';
      template = data['template'] ?? 'quran';
    } catch (e) {
      print("Error loading dynamic app config: $e");
    }
  }
}

import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  AppConstants._();

  /// Backend has no API prefix — every route is a bare path off this host.
  /// Set in `.env` (BASE_URL); see `.env.example`.
  static String get baseUrl => dotenv.env['BASE_URL'] ?? 'https://backapi.pripacklab.com';

  /// The chat WebSocket is attached to the SAME http server as the REST API
  /// (see reacttempletebackend/index.js — one httpServer instance for both),
  /// so it shares host/port with [baseUrl]. reacttemplate's own config.jsx
  /// hardcodes a stale port 5000 for this — not replicating that bug here.
  static String get chatWsUrl => 'ws${baseUrl.substring(baseUrl.indexOf(':'))}';

  static const String cartStorageKey = 'cart_items';
  static const String authTokenKey = 'auth_token';
  static const String authUserKey = 'auth_user';
  static const String supportUserKey = 'support_user';
}

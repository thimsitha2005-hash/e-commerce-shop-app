import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../config/app_preference.dart';

class AuthService {
  Future<bool> login(String username, String password) async {
    final url = Uri.https(AppConfig.baseUrl, AppConfig.login);

    final response = await http
        .post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
        'expiresInMins': 30,
      }),
    )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['accessToken'] as String?;

      if (token == null || token.isEmpty) return false;

      await AppPreference.setToken(token); // save token
      return true;
    }

    if (response.statusCode == 400 || response.statusCode == 401) {
      return false;
    }

    throw Exception('Login failed (${response.statusCode})');
  }
}
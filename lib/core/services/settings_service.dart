import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class SettingsService {
  final AuthService _authService = AuthService();

  Future<Map<String, dynamic>?> getSettings() async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();

      if (token == null) return null;

      final response = await http.get(
        Uri.parse('$rootUrl/users/settings/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      print('Failed to get settings: $e');
      return null;
    }
  }

  Future<bool> updateSettings(Map<String, dynamic> data) async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();

      if (token == null) return false;

      final response = await http.patch(
        Uri.parse('$rootUrl/users/settings/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(data),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Failed to update settings: $e');
      return false;
    }
  }
}

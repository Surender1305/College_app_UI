import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  // Try to determine the best base URL based on platform
  // CHANGE THIS TO YOUR PC'S IP IF TESTING ON A PHYSICAL DEVICE
  static const String _serverIp = '127.0.0.1';

  static String get rootUrl {
    if (kIsWeb) {
      return 'http://127.0.0.1:8000/api';
    } else if (Platform.isAndroid) {
      return 'http://$_serverIp:8000/api';
    } else {
      return 'http://127.0.0.1:8000/api';
    }
  }

  static String get baseUrl => '$rootUrl/users';

  // Temporary in-memory storage to avoid MissingPluginException on Hot Reload
  static String? _inMemoryAccessToken;

  Future<bool> login(String username, String password) async {
    try {
      print('--- LOGIN DIAGNOSTICS ---');
      print('Platform isWeb: $kIsWeb');
      if (!kIsWeb) print('Platform OS: ${Platform.operatingSystem}');
      print('Attempting login at: $baseUrl/token/');
      
      final response = await http.post(
        Uri.parse('$baseUrl/token/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 10));

      print('Login Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _inMemoryAccessToken = data['access'];
        
        try {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('access_token', data['access']);
        } catch (e) {
          print('Prefs failed: $e');
        }
        return true;
      }
    } catch (e) {
      print('Login Connection Error: $e');
    }

    return false;
  }

  Future<Map<String, dynamic>?> getProfile() async {
    try {
      String? token = _inMemoryAccessToken;
      if (token == null) {
        try {
          final prefs = await SharedPreferences.getInstance();
          token = prefs.getString('access_token');
        } catch (e) {}
      }
      
      if (token == null) return null;

      // Removed Mock Token handling


      final response = await http.get(
        Uri.parse('$baseUrl/profile/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      print('Profile fetch error: $e');
      return null;
    }
  }
  Future<String?> getToken() async {
    if (_inMemoryAccessToken != null) return _inMemoryAccessToken;
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('access_token');
    } catch (e) {
      return null;
    }
  }

  Future<void> logout() async {
    _inMemoryAccessToken = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
    } catch (e) {
      print('Logout clear error: $e');
    }
  }
}

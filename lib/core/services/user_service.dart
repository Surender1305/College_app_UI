import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class UserService {
  final AuthService _authService = AuthService();

  Future<List<dynamic>> getDepartments() async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();
      if (token == null) return [];

      final response = await http.get(
        Uri.parse('$rootUrl/academics/departments/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print('Get departments error: $e');
      return [];
    }
  }

  Future<List<dynamic>> getUsers({String? role}) async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();
      
      if (token == null) return [];

      String url = '$rootUrl/users/manage/';
      if (role != null) {
        url += '?role=${role.toUpperCase()}';
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      print('Get users error: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>> createUser(Map<String, dynamic> userData) async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();
      
      if (token == null) return {'success': false, 'message': 'Authentication failed'};

      final response = await http.post(
        Uri.parse('$rootUrl/users/manage/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(userData),
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 201) {
        return {'success': true};
      } else {
        String message = 'Failed to create user';
        try {
          final errorBody = jsonDecode(response.body);
          if (errorBody is Map) {
            // Join all error messages from the map
            message = errorBody.values.join(', ');
          }
        } catch (_) {}
        return {'success': false, 'message': message};
      }
    } catch (e) {
      print('Create user error: $e');
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<bool> deleteUser(int id) async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();
      
      if (token == null) return false;

      final response = await http.delete(
        Uri.parse('$rootUrl/users/manage/$id/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 5));

      return response.statusCode == 204;
    } catch (e) {
      print('Delete user error: $e');
      return false;
    }
  }
}

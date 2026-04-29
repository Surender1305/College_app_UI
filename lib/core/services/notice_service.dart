import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class NoticeService {
  final AuthService _authService = AuthService();

  Future<Map<String, dynamic>> createNotice(Map<String, dynamic> noticeData) async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();

      if (token == null) return {'success': false, 'message': 'Not authenticated'};

      final response = await http.post(
        Uri.parse('$rootUrl/portal/announcements/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(noticeData),
      );

      if (response.statusCode == 201) {
        return {'success': true, 'data': jsonDecode(response.body)};
      } else {
        return {'success': false, 'message': 'Failed: ${response.body}'};
      }
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<List<dynamic>> getNotices() async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();

      if (token == null) return [];

      final response = await http.get(
        Uri.parse('$rootUrl/portal/announcements/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as List<dynamic>;
      }
      return [];
    } catch (e) {
      print('Failed to get notices: $e');
      return [];
    }
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class TimetableService {
  final AuthService _authService = AuthService();

  Future<List<dynamic>> getCourses() async {
    return _get('/academics/courses/');
  }

  Future<List<dynamic>> getSubjects() async {
    return _get('/academics/subjects/');
  }

  Future<List<dynamic>> getFaculty() async {
    return _get('/users/manage/?role=FACULTY');
  }

  Future<List<dynamic>> getTimetable({int? courseId, int? semester}) async {
    String url = '/academics/timetable/';
    List<String> params = [];
    if (courseId != null) params.add('course_id=$courseId');
    if (semester != null) params.add('semester=$semester');
    if (params.isNotEmpty) url += '?' + params.join('&');
    return _get(url);
  }

  Future<Map<String, dynamic>> saveSlot(Map<String, dynamic> data) async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();
      if (token == null) return {'success': false, 'message': 'Not authenticated'};

      final response = await http.post(
        Uri.parse('$rootUrl/academics/timetable/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(data),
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

  Future<List<dynamic>> _get(String path) async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();
      if (token == null) return [];

      final response = await http.get(
        Uri.parse('$rootUrl$path'),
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
      print('TimetableService error on $path: $e');
      return [];
    }
  }
}

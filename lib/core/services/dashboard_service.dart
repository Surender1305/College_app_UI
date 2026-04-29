import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class DashboardService {
  final AuthService _authService = AuthService();

  Future<Map<String, dynamic>?> getDashboardStats() async {
    try {
      final rootUrl = AuthService.rootUrl;
      final token = await _authService.getToken();
      
      if (token == null) return null;

      final response = await http.get(
        Uri.parse('$rootUrl/portal/dashboard-stats/'),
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
      print('Dashboard stats fetch error: $e');
      return null;
    }
  }

  Map<String, dynamic> _getMockStats(String role) {
    if (role == 'ADMIN') {
      return {
        'enrollment': {
          'total': 1240,
          'new': 142,
          'graduating': 85,
        },
        'staff': {
          'total': 84,
          'on_leave': 3,
        },
        'attendance': {
          'today_percent': 92,
          'trend': 'up',
        },
        'fees': {
          'collected_percent': 78,
          'pending_count': 124,
        }
      };
    } else if (role == 'FACULTY') {
      return {
        'classes_today': 3,
        'syllabus_progress': 72,
        'pending_assignments': 15,
        'student_feedback': 4.8,
      };
    } else {
      return {
        'attendance': 82,
        'gpa': 3.8,
        'credits': 64,
        'assignments_due': 2,
      };
    }
  }
}

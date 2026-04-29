import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/common/splash_screen.dart';
import 'features/common/settings_page.dart';
import 'features/auth/login_page.dart';
import 'features/admin/admin_dashboard.dart';
import 'features/admin/user_management_page.dart';
import 'features/admin/post_notice_page.dart';
import 'features/admin/timetable_manager_page.dart';
import 'features/student/student_dashboard.dart';
import 'features/student/notice_board_page.dart';
import 'features/student/student_timetable_page.dart';
import 'features/student/student_attendance_page.dart';
import 'features/student/student_courses_page.dart';
import 'features/student/student_fees_page.dart';
import 'features/student/student_profile_page.dart';
import 'features/faculty/faculty_dashboard.dart';
import 'features/faculty/mark_attendance_page.dart';
import 'features/faculty/faculty_upload_page.dart';
import 'features/faculty/faculty_student_list_page.dart';
import 'features/common/notifications_page.dart';

void main() {
  runApp(const PJPCollegeApp());
}

class PJPCollegeApp extends StatelessWidget {
  const PJPCollegeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PJP College Portal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        
        // Admin Routes
        '/admin': (context) => const AdminDashboard(),
        '/admin/users': (context) => const UserManagementPage(),
        '/admin/notices': (context) => const PostNoticePage(),
        '/admin/timetable': (context) => const TimetableManagerPage(),
        
        // Student Routes
        '/student': (context) => const StudentDashboard(),
        '/student/timetable': (context) => const StudentTimetablePage(),
        '/student/attendance': (context) => const StudentAttendancePage(),
        '/student/academic': (context) => const StudentCoursesPage(),
        '/student/finance': (context) => const StudentFeesPage(),
        '/student/notices': (context) => const NoticeBoardPage(),
        
        // Faculty Routes
        '/faculty': (context) => const FacultyDashboard(),
        '/faculty/attendance': (context) => const FacultyMarkAttendancePage(),
        '/faculty/uploads': (context) => const FacultyUploadPage(),
        '/faculty/students': (context) => const FacultyStudentListPage(),
        
        // Common
        '/profile': (context) => const StudentProfilePage(),
        '/settings': (context) => const SettingsPage(),
        '/notifications': (context) => const NotificationsCenterPage(),
      },
    );
  }
}

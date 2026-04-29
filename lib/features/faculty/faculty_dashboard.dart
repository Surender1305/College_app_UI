import 'dart:io';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

import '../../core/services/dashboard_service.dart';

class FacultyDashboard extends StatefulWidget {
  const FacultyDashboard({super.key});

  @override
  State<FacultyDashboard> createState() => _FacultyDashboardState();
}

class _FacultyDashboardState extends State<FacultyDashboard> {
  final DashboardService _dashboardService = DashboardService();
  Map<String, dynamic>? _stats;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    setState(() => _isLoading = true);
    final stats = await _dashboardService.getDashboardStats();
    setState(() {
      _stats = stats;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const MainLayout(currentIndex: 0, role: 'faculty', title: 'Faculty Portal', child: Center(child: CircularProgressIndicator()));
    
    return MainLayout(
      currentIndex: 0,
      role: 'faculty',
      title: 'Faculty Portal',
      child: RefreshIndicator(
        onRefresh: _loadStats,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
            _buildWelcomeHero(context),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: LayoutBuilder(builder: (context, constraints) {
                if (constraints.maxWidth > 900) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _buildMainColumn(context)),
                      const SizedBox(width: 32),
                      Expanded(flex: 1, child: _buildSideColumn(context)),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildMainColumn(context),
                      const SizedBox(height: 32),
                      _buildSideColumn(context),
                    ],
                  );
                }
              }),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildWelcomeHero(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -100,
            top: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.secondary.withOpacity(0.05),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 64, 32, 48),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.secondaryContainer,
                  child: const Icon(Symbols.person, size: 50, color: AppColors.primary),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryContainer.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          (_stats?['user_info']?['department'] ?? 'FACULTY').toUpperCase(),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                            color: AppColors.onSecondaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _stats?['user_info']?['name'] ?? 'Faculty Member',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _stats?['user_info']?['role'] ?? 'Senior Lecturer',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Academic Operations'),
        const SizedBox(height: 20),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.6,
          children: [
            _buildActionCard(context, Symbols.how_to_reg, 'Mark Attendance', 'Record student presence', AppColors.primary, '/faculty/attendance'),
            _buildActionCard(context, Symbols.grade, 'Upload Marks', 'CIA & Semester results', AppColors.secondary, '/faculty/uploads'),
            _buildActionCard(context, Symbols.upload_file, 'Course Material', 'Notes & Assignments', AppColors.onPrimaryFixedVariant, '/faculty/uploads'),
            _buildActionCard(context, Symbols.group, 'Student Directory', 'View academic profiles', AppColors.tertiary, '/faculty/students'),
          ],
        ),
        const SizedBox(height: 40),
        _buildSectionTitle("Today's Schedule"),
        const SizedBox(height: 20),
        if (_stats?['today_schedule'] == null || (_stats?['today_schedule'] as List).isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text('No classes scheduled for today.', style: TextStyle(color: AppColors.onSurfaceVariant)),
          )
        else
          ...( _stats?['today_schedule'] as List).map((slot) {
            final startTime = (slot['start_time'] as String).substring(0, 5);
            final subject = slot['subject_details']?['name'] ?? 'Subject';
            final course = slot['subject_details']?['course']?['name'] ?? 'Course';
            final room = slot['room_number'] ?? 'N/A';
            
            // Basic "isNow" check based on hour
            final now = DateTime.now();
            final startHour = int.parse(startTime.split(':')[0]);
            final isNow = now.hour == startHour;

            return _buildScheduleCard(startTime, course, subject, room, isNow);
          }),
      ],
    );
  }

  Widget _buildSideColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Alerts & Tasks'),
        const SizedBox(height: 20),
        _buildTaskCard('Pending Attendance', 'Check recent classes', Symbols.warning, AppColors.error),
        _buildTaskCard('Review Assignments', '${_stats?['stats']?['pending_assignments'] ?? 0} pending', Symbols.assignment, AppColors.primary),
        _buildTaskCard('Faculty Meeting', 'Department Office', Symbols.groups, AppColors.secondary),
        const SizedBox(height: 40),
        _buildSectionTitle('Performance Overview'),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
          ),
          child: Column(
            children: [
              _buildOverviewRow('Classes Today', '${_stats?['stats']?['classes_today'] ?? 0}', 1.0),
              const SizedBox(height: 20),
              _buildOverviewRow('Syllabus Progress', '${_stats?['stats']?['syllabus_progress'] ?? 0}%', (_stats?['stats']?['syllabus_progress'] ?? 0) / 100),
              const SizedBox(height: 20),
              _buildOverviewRow('Student Feedback', '${_stats?['stats']?['student_feedback'] ?? 0}/5', (_stats?['stats']?['student_feedback'] ?? 0) / 5),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.5,
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, IconData icon, String title, String sub, Color color, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
                  Text(sub, style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceVariant)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleCard(String time, String cls, String sub, String room, bool isNow) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isNow ? AppColors.primary : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isNow ? AppColors.primary : AppColors.outlineVariant.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: isNow ? Colors.white : AppColors.primary,
                ),
              ),
              Text(
                'TIME',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isNow ? Colors.white70 : AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(width: 24),
          Container(width: 1, height: 40, color: isNow ? Colors.white24 : AppColors.outlineVariant),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sub,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: isNow ? Colors.white : AppColors.primary,
                  ),
                ),
                Text(
                  '$cls • $room',
                  style: TextStyle(
                    fontSize: 12,
                    color: isNow ? Colors.white70 : AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (isNow)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(100)),
              child: const Text('ONGOING', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(String title, String sub, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
                Text(sub, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          const Icon(Symbols.chevron_right, size: 20, color: AppColors.outlineVariant),
        ],
      ),
    );
  }

  Widget _buildOverviewRow(String label, String value, double progress) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
            Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.primary)),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: progress,
          minHeight: 6,
          borderRadius: BorderRadius.circular(10),
          backgroundColor: AppColors.surfaceContainerLow,
          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondary),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

import '../../core/services/dashboard_service.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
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
    if (_isLoading) return const MainLayout(currentIndex: 0, role: 'student', title: 'PJP II College', child: Center(child: CircularProgressIndicator()));
    
    return MainLayout(
      currentIndex: 0,
      role: 'student',
      title: 'PJP II College',
      child: RefreshIndicator(
        onRefresh: _loadStats,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting Section
            _buildGreeting(context),
            const SizedBox(height: 32),

            // Alerts Section
            _buildAlerts(context),
            const SizedBox(height: 32),

            // Top Row: Classes & Attendance/Assignments
            LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildTodayClasses(context)),
                    const SizedBox(width: 24),
                    Expanded(flex: 1, child: _buildStatusColumn(context)),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildTodayClasses(context),
                    const SizedBox(height: 24),
                    _buildStatusColumn(context),
                  ],
                );
              }
            }),
            const SizedBox(height: 32),

            // Quick Tools
            _buildQuickTools(context),
            const SizedBox(height: 32),

            // Latest Notice
            _buildLatestNotice(context),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildGreeting(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: 4,
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.secondary, AppColors.secondaryFixed],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ACADEMIC DASHBOARD',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Good morning,\nRahul.',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 36,
                  height: 1.1,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(radius: 4, backgroundColor: AppColors.secondary),
                    SizedBox(width: 8),
                    Text(
                      'Semester V • BCA',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAlerts(BuildContext context) {
    return Column(
      children: [
        // Warning Alert
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.errorContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Symbols.warning, color: AppColors.error, size: 24),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Low Attendance Warning',
                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.onErrorContainer),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Your attendance in 'Computer Networks' has dropped below 75%. Please contact your HOD.",
                      style: TextStyle(fontSize: 13, color: AppColors.onErrorContainer),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Fee Reminder
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              const Icon(Symbols.payments, color: AppColors.secondary, size: 24),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Fee Due Reminder',
                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Semester VI tuition fee is due by Oct 15th.',
                      style: TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(100, 36),
                  backgroundColor: AppColors.primary,
                ),
                child: const Text('Pay Now', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTodayClasses(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 40, offset: const Offset(0, 12)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Today's Classes",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(4)),
                child: const Text(
                  'THURSDAY',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildClassTimeItem(
            'DBMS Lab',
            'Lab 3, IT Block • Prof. Sharma',
            '09:00 AM - 11:00 AM',
            true,
            Symbols.computer,
          ),
          const SizedBox(height: 24),
          _buildClassTimeItem(
            'Soft Skills',
            'Room 402 • Mrs. Iyer',
            '11:15 AM - 12:15 PM',
            false,
            Symbols.chat,
          ),
        ],
      ),
    );
  }

  Widget _buildClassTimeItem(String title, String subtitle, String time, bool isNow, IconData icon) {
    return Opacity(
      opacity: isNow ? 1.0 : 0.6,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isNow ? AppColors.secondaryContainer : AppColors.surfaceContainerHigh,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: isNow
                    ? Center(child: Container(width: 4, height: 4, decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle)))
                    : null,
              ),
              Container(width: 2, height: 40, color: AppColors.surfaceContainerLow),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (isNow) ...[
                      const Text('NOW', style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold, fontSize: 11)),
                      const SizedBox(width: 8),
                    ],
                    Text(time, style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12, fontWeight: FontWeight.w500)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primary)),
                Text(subtitle, style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          Icon(icon, color: AppColors.primary.withOpacity(0.1), size: 32),
        ],
      ),
    );
  }

  Widget _buildStatusColumn(BuildContext context) {
    return Column(
      children: [
        // Attendance Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Overall Attendance', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primary)),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${_stats?['attendance'] ?? 0}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.primary)),
                  const Padding(padding: EdgeInsets.only(bottom: 6), child: Text('%', style: TextStyle(fontSize: 18, color: AppColors.onSurfaceVariant))),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: (_stats?['attendance'] ?? 0) / 100,
                backgroundColor: AppColors.surfaceContainerHigh,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 6,
                borderRadius: BorderRadius.circular(10),
              ),
              const SizedBox(height: 12),
              const Text('Target: 75% minimum required.', style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Assignments Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Upcoming Assignments', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('OS Mini Project', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                        Text('Due Tomorrow', style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: AppColors.errorContainer, borderRadius: BorderRadius.circular(4)),
                      child: const Text('URGENT', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: AppColors.onErrorContainer)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickTools(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Tools', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary)),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildToolItem(Symbols.calendar_month, 'Timetable'),
            const SizedBox(width: 12),
            _buildToolItem(Symbols.rule, 'Attendance'),
            const SizedBox(width: 12),
            _buildToolItem(Symbols.school, 'Courses'),
            const SizedBox(width: 12),
            _buildToolItem(Symbols.assignment, 'Results'),
          ],
        ),
      ],
    );
  }

  Widget _buildToolItem(IconData icon, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(color: AppColors.surfaceContainerLow, shape: BoxShape.circle),
              child: Icon(icon, size: 20, color: AppColors.primary),
            ),
            const SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLatestNotice(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.primary, AppColors.primaryContainer]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Opacity(opacity: 0.1, child: const Icon(Symbols.campaign, size: 120, color: Colors.white)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppColors.secondaryContainer, borderRadius: BorderRadius.circular(4)),
                child: const Text('NOTICE BOARD', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: AppColors.onSecondaryContainer)),
              ),
              const SizedBox(height: 16),
              const Text(
                'Tech Symposium 2024 Registration Open',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8),
              const Text(
                'All students are requested to register for the upcoming annual technical symposium. Early bird discounts end this Friday.',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(120, 40),
                ),
                child: const Text('Read More'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

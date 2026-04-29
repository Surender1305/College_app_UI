import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class FacultyStudentListPage extends StatefulWidget {
  const FacultyStudentListPage({super.key});

  @override
  State<FacultyStudentListPage> createState() => _FacultyStudentListPageState();
}

class _FacultyStudentListPageState extends State<FacultyStudentListPage> {
  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 3,
      role: 'faculty',
      title: 'Students',
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildClassSelector(),
                  const SizedBox(height: 24),
                  _buildSummaryCards(),
                  const SizedBox(height: 24),
                  _buildAlertBox(),
                  const SizedBox(height: 40),
                  _buildRosterSection(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEAB3),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'FACULTY PORTAL',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: Color(0xFF856404),
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Student Roster',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                  fontSize: 32,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Manage student performance, monitor attendance, and issue necessary alerts for your assigned classes.',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.onSurfaceVariant,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Symbols.menu_book, size: 20, color: AppColors.onSurfaceVariant),
          const SizedBox(width: 12),
          const Text(
            'B.Ed - 2nd Year (Sec A)',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          const Spacer(),
          const Icon(Symbols.expand_more, size: 20, color: AppColors.outline),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Column(
      children: [
        _buildSummaryCard('CLASS AVG. ATTENDANCE', '84.2%', Symbols.calendar_month, const Color(0xFFD6E3FF)),
        const SizedBox(height: 16),
        _buildSummaryCard('CLASS AVG. CGPA', '7.8', Symbols.school, const Color(0xFFFFEAB3)),
      ],
    );
  }

  Widget _buildSummaryCard(String label, String value, IconData icon, Color iconBg) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertBox() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE2E2),
        borderRadius: BorderRadius.circular(4),
        image: const DecorationImage(
          alignment: Alignment.topRight,
          image: AssetImage('assets/alert_bg.png'), // Placeholder or subtle pattern
          opacity: 0.1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Symbols.error, color: Color(0xFFB00020), size: 24, fill: 1),
              SizedBox(width: 12),
              Text(
                'Low Attendance Alert',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFFB00020),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'The following students have dropped below the mandatory 75% attendance threshold and require immediate intervention.',
            style: TextStyle(fontSize: 13, color: Color(0xFFB00020), height: 1.4),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildAlertChip('AK', 'Amit K (68%)'),
              _buildAlertChip('NK', 'Nisha K (71%)'),
              _buildAlertChip('RT', 'Ravi T (73%)'),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Symbols.send, size: 18),
            label: const Text('Send Automated Alerts'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB00020),
              foregroundColor: Colors.white,
              elevation: 0,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              textStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertChip(String initials, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 10,
            backgroundColor: const Color(0xFFB00020),
            child: Text(
              initials,
              style: const TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFFB00020)),
          ),
        ],
      ),
    );
  }

  Widget _buildRosterSection() {
    return Column(
      children: [
        const Text(
          'Full Class Roster',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.primary),
        ),
        const SizedBox(height: 20),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search by name or ID...',
            prefixIcon: const Icon(Symbols.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: BorderSide(color: AppColors.outlineVariant.withOpacity(0.5)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: BorderSide(color: AppColors.outlineVariant.withOpacity(0.5)),
            ),
          ),
        ),
        const SizedBox(height: 24),
        _buildStudentCard('Arun Kumar', 'ID: PJP2201', '89%', '8.2', null),
        const SizedBox(height: 16),
        _buildStudentCard('Amit K', 'ID: PJP2205', '68%', '7.1', const Color(0xFFB00020)),
        const SizedBox(height: 16),
        _buildStudentCard('Priya Sharma', 'ID: PJP2212', '95%', '9.1', null),
        const SizedBox(height: 16),
        _buildExpandedRiskCard(),
        const SizedBox(height: 24),
        _buildViewMoreButton(),
      ],
    );
  }

  Widget _buildStudentCard(String name, String id, String att, String cgpa, Color? statusColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: statusColor != null ? Border(left: BorderSide(color: statusColor, width: 4)) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: statusColor?.withOpacity(0.1) ?? AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Symbols.person, color: statusColor ?? AppColors.primary, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                Text(id, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('ATTENDANCE', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: AppColors.outline)),
              Row(
                children: [
                  if (statusColor != null) Icon(Symbols.arrow_drop_up, color: statusColor, size: 16),
                  Text(
                    att,
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      color: statusColor ?? AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('CGPA', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: AppColors.outline)),
              Text('8.2', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(width: 12),
          const Icon(Symbols.chevron_right, size: 20, color: AppColors.outline),
        ],
      ),
    );
  }

  Widget _buildExpandedRiskCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE2E2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'AT RISK',
                      style: TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: Color(0xFFB00020)),
                    ),
                  ),
                ),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE2E2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'NK',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFFB00020)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Nisha K',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.primary),
                ),
                const Text(
                  'ID: PJP2218 | Sec A',
                  style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Symbols.mail, size: 18),
                        label: const Text('Email'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(color: AppColors.outlineVariant),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Symbols.call, size: 18),
                        label: const Text('Call Parent'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(color: AppColors.outlineVariant),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFFF8F9FA),
              border: Border(top: BorderSide(color: AppColors.outlineVariant, width: 0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LayoutBuilder(builder: (context, constraints) {
                  if (constraints.maxWidth < 300) {
                    return Column(
                      children: [
                        _buildMetricCol('CURRENT ATTENDANCE', '71%', const Color(0xFFB00020), 0.71, true),
                        const SizedBox(height: 24),
                        _buildMetricCol('ACADEMIC CGPA', '6.8', AppColors.primary, 0.68, false),
                      ],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(child: _buildMetricCol('CURRENT ATTENDANCE', '71%', const Color(0xFFB00020), 0.71, true)),
                      const SizedBox(width: 24),
                      Expanded(child: _buildMetricCol('ACADEMIC CGPA', '6.8', AppColors.primary, 0.68, false)),
                    ],
                  );
                }),
                const SizedBox(height: 24),
                const Text('RECENT ABSENCES', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.outline)),
                const SizedBox(height: 12),
                _buildAbsenceRow('Oct 12, 2023', 'Educational Psychology', 'Unexcused'),
                const SizedBox(height: 12),
                _buildAbsenceRow('Oct 10, 2023', 'Pedagogy of English', 'Medical'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCol(String label, String value, Color color, double progress, bool showTrend) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.outline)),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FittedBox(fit: BoxFit.scaleDown, child: Text(value, style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: color))),
            if (showTrend) ...[
              const SizedBox(width: 4),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Symbols.arrow_drop_down, color: Color(0xFFB00020), size: 16),
                      const Text('-4%', style: TextStyle(fontSize: 10, color: Color(0xFFB00020), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: AppColors.outlineVariant,
          valueColor: AlwaysStoppedAnimation(color == AppColors.primary ? const Color(0xFFFFB300) : color),
          minHeight: 4,
          borderRadius: BorderRadius.circular(2),
        ),
      ],
    );
  }

  Widget _buildAbsenceRow(String date, String subject, String reason) {
    return Row(
      children: [
        const Icon(Symbols.calendar_today, size: 16, color: AppColors.outline),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(date, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              Text(subject, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            reason,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }

  Widget _buildViewMoreButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('View More Students', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
          SizedBox(width: 8),
          Icon(Symbols.expand_more, color: AppColors.onSurfaceVariant, size: 20),
        ],
      ),
    );
  }
}

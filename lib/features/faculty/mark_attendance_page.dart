import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class FacultyMarkAttendancePage extends StatefulWidget {
  const FacultyMarkAttendancePage({super.key});

  @override
  State<FacultyMarkAttendancePage> createState() => _FacultyMarkAttendancePageState();
}

class _FacultyMarkAttendancePageState extends State<FacultyMarkAttendancePage> {
  final List<Map<String, dynamic>> _students = [
    {'name': 'Aarav Patel', 'id': 'MCA22001', 'status': 'P'},
    {'name': 'Aditi Iyer', 'id': 'MCA22002', 'status': 'A'},
    {'name': 'Arjun Kumar', 'id': 'MCA22003', 'status': 'P'},
    {'name': 'Bhavya Singh', 'id': 'MCA22004', 'status': 'P'},
    {'name': 'Chaitanya V', 'id': 'MCA22005', 'status': 'P'},
    {'name': 'Deepika R', 'id': 'MCA22006', 'status': 'L'},
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 1,
      role: 'faculty',
      title: 'Attendance',
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildHero(context),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: LayoutBuilder(builder: (context, constraints) {
                if (constraints.maxWidth > 1000) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 1, child: _buildSessionConfig(context)),
                      const SizedBox(width: 32),
                      Expanded(flex: 2, child: _buildStudentList(context)),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildSessionConfig(context),
                      const SizedBox(height: 32),
                      _buildStudentList(context),
                    ],
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 64, 32, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Text(
                    'DAILY RECORDING',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                      color: AppColors.onSecondaryContainer,
                    ),
                  ),
                ),
                const Spacer(),
                const Text(
                  '24 Oct, 2023',
                  style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Mark Attendance',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Select class and mark student presence for the current session.',
              style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionConfig(BuildContext context) {
    return Column(
      children: [
        _buildSectionCard(
          context,
          'Session Parameters',
          Symbols.settings_suggest,
          [
            _buildDropdownField('Subject Class', 'MCA 3A • Data Structures'),
            const SizedBox(height: 16),
            _buildDropdownField('Time Slot', '09:30 AM - 10:30 AM'),
            const SizedBox(height: 24),
            const Text(
              'TOPIC COVERED',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'e.g. Introduction to Binary Search Trees...',
                hintStyle: TextStyle(color: AppColors.outline.withOpacity(0.5), fontSize: 14),
                filled: true,
                fillColor: AppColors.surfaceContainerLow,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildSectionCard(
          context,
          'Recent Submissions',
          Symbols.history,
          [
            _buildHistoryTile('MCA 3B', 'Linked Lists', '42/45', 'Yesterday'),
            _buildHistoryTile('BCA 5', 'Cloud Setup', '28/30', '22 Oct'),
          ],
        ),
      ],
    );
  }

  Widget _buildStudentList(BuildContext context) {
    return _buildSectionCard(
      context,
      'Student Roster',
      Symbols.group,
      [
        LayoutBuilder(
          builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 500;
            return Flex(
              direction: isNarrow ? Axis.vertical : Axis.horizontal,
              children: [
                Expanded(
                  flex: isNarrow ? 0 : 1,
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Symbols.search, size: 20),
                      hintText: 'Search student...',
                      hintStyle: const TextStyle(fontSize: 13),
                      filled: true,
                      fillColor: AppColors.surfaceContainerLow,
                      contentPadding: EdgeInsets.zero,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                    ),
                  ),
                ),
                if (isNarrow) const SizedBox(height: 12) else const SizedBox(width: 16),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Symbols.done_all, size: 18),
                  label: const Text('Mark All Present'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    minimumSize: isNarrow ? const Size(double.infinity, 40) : null,
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _students.length,
          separatorBuilder: (_, __) => Divider(height: 1, color: AppColors.outlineVariant.withOpacity(0.1)),
          itemBuilder: (context, index) {
            final student = _students[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.primary.withOpacity(0.05),
                    child: Text(student['name'].substring(0, 1), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(student['name'], maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(student['id'], maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _buildStatusPicker(student['status'] as String, (status) {
                    setState(() {
                      student['status'] = status;
                    });
                  }),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Symbols.cloud_upload, size: 20),
              SizedBox(width: 12),
              Text('SUBMIT ATTENDANCE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionCard(BuildContext context, String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              const SizedBox(width: 12),
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDropdownField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              const Icon(Symbols.expand_more, size: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryTile(String cls, String topic, String attendance, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: const Icon(Symbols.check_circle, color: Colors.green, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$cls • $topic', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                Text(date, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          Text(attendance, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: AppColors.primary)),
        ],
      ),
    );
  }

  Widget _buildStatusPicker(String current, Function(String) onSelect) {
    return Row(
      children: [
        _buildStatusBtn('P', 'Present', current == 'P', Colors.green, () => onSelect('P')),
        const SizedBox(width: 6),
        _buildStatusBtn('A', 'Absent', current == 'A', AppColors.error, () => onSelect('A')),
        const SizedBox(width: 6),
        _buildStatusBtn('L', 'Leave', current == 'L', AppColors.secondary, () => onSelect('L')),
      ],
    );
  }

  Widget _buildStatusBtn(String label, String tooltip, bool active, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: active ? color : Colors.transparent,
          border: Border.all(color: active ? color : AppColors.outlineVariant.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: active ? Colors.white : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

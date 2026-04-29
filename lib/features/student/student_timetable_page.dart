import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class StudentTimetablePage extends StatefulWidget {
  const StudentTimetablePage({super.key});

  @override
  State<StudentTimetablePage> createState() => _StudentTimetablePageState();
}

class _StudentTimetablePageState extends State<StudentTimetablePage> {
  int _selectedDayIndex = 0;
  bool _isExamMode = false;

  final List<Map<String, String>> _days = [
    {'day': 'Mon', 'date': '12'},
    {'day': 'Tue', 'date': '13'},
    {'day': 'Wed', 'date': '14'},
    {'day': 'Thu', 'date': '15'},
    {'day': 'Fri', 'date': '16'},
    {'day': 'Sat', 'date': '17'},
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 1,
      role: 'student',
      title: 'PJP II College',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 32),
            _buildSelector(context),
            const SizedBox(height: 32),
            LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildTimeline(context)),
                    const SizedBox(width: 24),
                    Expanded(flex: 1, child: _buildSidePanel(context)),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildTimeline(context),
                    const SizedBox(height: 32),
                    _buildSidePanel(context),
                  ],
                );
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Timetable',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 36, color: AppColors.primary),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildBadge('MCA'),
                    const SizedBox(width: 8),
                    _buildBadge('Semester 3'),
                    const SizedBox(width: 8),
                    _buildBadge('Sec A'),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                _buildOutlineIconButton(Symbols.sync, 'Sync'),
                const SizedBox(width: 12),
                _buildOutlineIconButton(Symbols.download, 'Download'),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
    );
  }

  Widget _buildOutlineIconButton(IconData icon, String label) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildSelector(BuildContext context) {
    return Column(
      children: [
        // Mode Toggle
        Center(
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildToggleButton('Class TT', !_isExamMode),
                _buildToggleButton('Exam TT', _isExamMode),
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),
        // Day selector
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(_days.length, (index) {
              final isSelected = _selectedDayIndex == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedDayIndex = index),
                child: Container(
                  width: 72,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.surfaceContainerLowest : AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected ? Border.all(color: AppColors.primary.withOpacity(0.1)) : null,
                    boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 4))] : null,
                  ),
                  child: Column(
                    children: [
                      if (isSelected) Container(width: 32, height: 4, decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(2))),
                      const SizedBox(height: 8),
                      Text(_days[index]['day']!, style: TextStyle(fontSize: 12, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant)),
                      const SizedBox(height: 4),
                      Text(_days[index]['date']!, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant)),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleButton(String label, bool active) {
    return GestureDetector(
      onTap: () => setState(() => _isExamMode = label == 'Exam TT'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.surfaceContainerLowest : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: active ? [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4)] : null,
        ),
        child: Text(label, style: TextStyle(fontSize: 13, fontWeight: active ? FontWeight.bold : FontWeight.w500, color: active ? AppColors.primary : AppColors.onSurfaceVariant)),
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
      ),
      child: Column(
        children: [
          _buildTimelineItem('09:00 AM', 'Advanced Database Systems', 'Dr. A. Sharma', 'Lab 4, CS Block', 'MCA-301', isPast: true),
          _buildTimelineItem('10:30 AM', 'Software Engineering', 'Prof. K. Verma', 'Room 204, Main Block', 'NOW', isNow: true),
          _buildBreakItem('12:00 PM', 'Lunch Break'),
          _buildTimelineItem('01:00 PM', 'Cloud Computing Practical', 'Mr. S. Gupta', 'AWS Lab 1', 'Lab'),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(String time, String title, String teacher, String room, String tag, {bool isNow = false, bool isPast = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Column(
              children: [
                Text(time.split(' ')[0], style: TextStyle(fontWeight: isNow ? FontWeight.bold : FontWeight.w500, color: isNow ? AppColors.secondary : AppColors.onSurfaceVariant.withOpacity(isPast ? 0.6 : 1.0))),
                Text(time.split(' ')[1], style: TextStyle(fontSize: 10, color: isNow ? AppColors.secondary : AppColors.onSurfaceVariant.withOpacity(isPast ? 0.4 : 0.6))),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isPast ? AppColors.surfaceContainerLow : AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border(left: BorderSide(color: isNow ? AppColors.secondary : (isPast ? AppColors.outlineVariant.withOpacity(0.3) : AppColors.primaryFixedDim), width: 4)),
                boxShadow: isNow ? [BoxShadow(color: AppColors.primary.withOpacity(0.06), blurRadius: 24, offset: const Offset(0, 8))] : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primary, decoration: isPast ? TextDecoration.lineThrough : null))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: isNow ? AppColors.secondary : AppColors.surfaceVariant, borderRadius: BorderRadius.circular(4)),
                        child: Text(tag, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: isNow ? Colors.white : AppColors.onSurfaceVariant)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Symbols.person, size: 14, color: AppColors.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text(teacher, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
                      const SizedBox(width: 16),
                      const Icon(Symbols.room, size: 14, color: AppColors.onSurfaceVariant),
                      const SizedBox(width: 4),
                      Text(room, style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakItem(String time, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Row(
        children: [
          SizedBox(width: 60, child: Center(child: Text(time, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)))),
          const SizedBox(width: 24),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Symbols.restaurant, size: 16, color: AppColors.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Text(label.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 2, color: AppColors.onSurfaceVariant)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidePanel(BuildContext context) {
    return Column(
      children: [
        // Upcoming Exams
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Symbols.event_upcoming, color: AppColors.secondary, size: 24),
                  SizedBox(width: 12),
                  Text('Upcoming Exams', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary)),
                ],
              ),
              const SizedBox(height: 24),
              _buildExamMiniCard('Mid-Term', 'In 12 days', 'Data Structures', 'Oct 24 • 10:00 AM', AppColors.error),
              const SizedBox(height: 12),
              _buildExamMiniCard('Internal', 'In 15 days', 'Web Technologies', 'Oct 27 • 02:00 PM', AppColors.primaryContainer),
              const SizedBox(height: 16),
              const Center(
                child: Text('View Full Exam Schedule', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Attendance Summary
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.primary, AppColors.primaryContainer]),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 20)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Attendance Summary', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 24),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('84%', style: TextStyle(color: AppColors.secondaryContainer, fontSize: 36, fontWeight: FontWeight.w900)),
                  Padding(padding: EdgeInsets.only(bottom: 6), child: Text('Overall', style: TextStyle(color: Colors.white70, fontSize: 13))),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(value: 0.84, backgroundColor: Colors.white.withOpacity(0.2), valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondaryContainer), minHeight: 6, borderRadius: BorderRadius.circular(10)),
              const SizedBox(height: 16),
              const Text('You are above the 75% minimum requirement. Keep it up!', style: TextStyle(color: Colors.white70, fontSize: 11)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExamMiniCard(String tag, String status, String title, String time, Color tagColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tag.toUpperCase(), style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: tagColor, letterSpacing: 1)),
              Text(status, style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
          Text(time, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class StudentAttendancePage extends StatelessWidget {
  const StudentAttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 2,
      role: 'student',
      title: 'PJP II College',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 1, child: _buildLeftColumn(context)),
                    const SizedBox(width: 48),
                    Expanded(flex: 2, child: _buildRightColumn(context)),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildLeftColumn(context),
                    const SizedBox(height: 48),
                    _buildRightColumn(context),
                  ],
                );
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildLeftColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Positioned(left: 0, top: 0, bottom: 0, width: 4, child: Container(decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.secondary, AppColors.secondaryFixed]), borderRadius: BorderRadius.circular(10)))),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Attendance', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 36, color: AppColors.primary)),
                  const Text('Fall Semester 2023-2024', style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        // Overall Status Card
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 40, offset: const Offset(0, 10))],
          ),
          child: Column(
            children: [
              const Align(alignment: Alignment.centerLeft, child: Text('Overall Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary))),
              const SizedBox(height: 32),
              // Circular Progress
              SizedBox(
                width: 180,
                height: 180,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(width: 180, height: 180, child: CircularProgressIndicator(value: 0.87, strokeWidth: 10, backgroundColor: AppColors.surfaceContainer, color: AppColors.primary, strokeCap: StrokeCap.round)),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('87', style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: AppColors.primary, height: 1.0)),
                            Padding(padding: EdgeInsets.only(bottom: 8), child: Text('%', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant))),
                          ],
                        ),
                        Text('PRESENT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2, color: AppColors.onSurfaceVariant.withOpacity(0.8))),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Divider(height: 1, thickness: 0.1),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatMini('Total Classes', '142'),
                  _buildStatMini('Attended', '124'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Symbols.download),
          label: const Text('Download Report'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
            side: BorderSide(color: AppColors.outlineVariant.withOpacity(0.3)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            foregroundColor: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildStatMini(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.primary)),
      ],
    );
  }

  Widget _buildRightColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text('Subject-wise', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: AppColors.primary)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(color: AppColors.secondaryFixed, borderRadius: BorderRadius.circular(20)),
              child: const Text('CURRENT STANDING', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.onSecondaryFixedVariant, letterSpacing: 1)),
            ),
          ],
        ),
        const SizedBox(height: 24),
        GridView.count(
          crossAxisCount: MediaQuery.of(context).size.width > 600 ? 2 : 1,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 2.2,
          children: [
            _buildSubjectCard('Data Structures', 'Prof. Alan Turing', 0.92, '24/26', 'Safe'),
            _buildSubjectCard('DBMS', 'Prof. E.F. Codd', 0.71, '20/28', 'Action Required', isWarning: true),
            _buildSubjectCard('Operating Systems', 'Prof. Linus T.', 0.88, '22/25', 'Safe'),
            _buildSubjectCard('Computer Networks', 'Prof. Vint Cerf', 0.95, '19/20', 'Excellent'),
          ],
        ),
      ],
    );
  }

  Widget _buildSubjectCard(String subject, String prof, double percent, String count, String status, {bool isWarning = false}) {
    final color = isWarning ? AppColors.error : AppColors.primary;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isWarning ? AppColors.errorContainer.withOpacity(0.2) : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isWarning ? AppColors.error.withOpacity(0.2) : AppColors.outlineVariant.withOpacity(0.15)),
      ),
      child: Stack(
        children: [
          if (isWarning)
            Positioned(
              right: -10,
              top: -10,
              child: Opacity(opacity: 0.1, child: Icon(Symbols.warning, size: 64, color: AppColors.error)),
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(subject, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
                      Text(prof, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                    ],
                  ),
                  Text('${(percent * 100).toInt()}%', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: color)),
                ],
              ),
              const Spacer(),
              LinearProgressIndicator(value: percent, backgroundColor: AppColors.surfaceContainer, valueColor: AlwaysStoppedAnimation<Color>(color), minHeight: 6, borderRadius: BorderRadius.circular(10)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('$count Classes', style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                  Text(status, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

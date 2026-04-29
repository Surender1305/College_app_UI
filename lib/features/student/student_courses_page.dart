import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class StudentCoursesPage extends StatefulWidget {
  const StudentCoursesPage({super.key});

  @override
  State<StudentCoursesPage> createState() => _StudentCoursesPageState();
}

class _StudentCoursesPageState extends State<StudentCoursesPage> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 3,
      role: 'student',
      title: 'PJP II College',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 32),
            _buildTabs(context),
            const SizedBox(height: 32),
            LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildCoursesGrid(context)),
                    const SizedBox(width: 24),
                    Expanded(flex: 1, child: _buildSidebar(context)),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildCoursesGrid(context),
                    const SizedBox(height: 32),
                    _buildSidebar(context),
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
    return Row(
      children: [
        Container(
          width: 6,
          height: 64,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.secondary, AppColors.secondaryFixed],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: AppColors.secondaryFixed, borderRadius: BorderRadius.circular(20)),
                child: const Text('SPRING SEMESTER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1, color: AppColors.onSecondaryFixedVariant)),
              ),
              const SizedBox(height: 8),
              Text('Academic Materials', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 36, color: AppColors.primary)),
              const Text('Manage your enrolled courses, download materials, and track assignments.', style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabs(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.outlineVariant.withOpacity(0.15))),
      ),
      child: Row(
        children: [
          _buildTabItem('Courses', 0),
          _buildTabItem('Materials', 1),
          _buildTabItem('Assignments', 2, count: 2),
        ],
      ),
    );
  }

  Widget _buildTabItem(String label, int index, {int? count}) {
    final isActive = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        margin: const EdgeInsets.only(right: 32),
        padding: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: isActive ? AppColors.primary : Colors.transparent, width: 2)),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                color: isActive ? AppColors.primary : AppColors.onSurfaceVariant,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(10)),
                child: Text(count.toString(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCoursesGrid(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Symbols.school, color: AppColors.secondary, size: 24),
            SizedBox(width: 12),
            Text('Enrolled Courses', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary)),
          ],
        ),
        const SizedBox(height: 24),
        GridView.count(
          crossAxisCount: MediaQuery.of(context).size.width > 600 ? 2 : 1,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.4,
          children: [
            _buildCourseCard('CS301', 'Data Structures', 'Advanced algorithms, trees, graphs.', '4 Credits', AppColors.primaryFixed),
            _buildCourseCard('CS302', 'DBMS', 'Relational models, SQL, normalization.', '3 Credits', AppColors.secondaryFixed),
            _buildCourseCard('CS303', 'Java Programming', 'Object-oriented concepts, generics.', '4 Credits', AppColors.tertiaryFixed),
            _buildCourseCard('CS304', 'Operating Systems', 'Process management, memory allocation.', '3 Credits', AppColors.surfaceVariant),
          ],
        ),
      ],
    );
  }

  Widget _buildCourseCard(String id, String title, String desc, String credits, Color themeColor) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(color: themeColor.withOpacity(0.3), shape: BoxShape.circle),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(4)),
                    child: Text(id, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                  Text(credits, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant, fontWeight: FontWeight.w500)),
                ],
              ),
              const SizedBox(height: 24),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.primary)),
              const SizedBox(height: 8),
              Text(desc, style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
              const Spacer(),
              const Row(
                children: [
                  Icon(Symbols.description, size: 14, color: AppColors.onSurfaceVariant),
                  SizedBox(width: 4),
                  Text('12 Notes', style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                  SizedBox(width: 16),
                  Icon(Symbols.play_circle, size: 14, color: AppColors.onSurfaceVariant),
                  SizedBox(width: 4),
                  Text('8 Videos', style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Column(
      children: [
        // Pending Assignments
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Symbols.assignment_late, color: AppColors.error, size: 24),
                  SizedBox(width: 12),
                  Text('Pending Actions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary)),
                ],
              ),
              const SizedBox(height: 24),
              _buildAssignmentCard('CS301', 'Binary Tree Implementation', 'Tomorrow, 11:59 PM', true),
              const SizedBox(height: 12),
              _buildAssignmentCard('CS302', 'SQL Normalization Form', 'Oct 15, 5:00 PM', false),
            ],
          ),
        ),
        const SizedBox(height: 32),
        // Recent Materials
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Symbols.cloud_download, color: AppColors.onSurfaceVariant, size: 24),
                SizedBox(width: 12),
                Text('Recent Materials', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primary)),
              ],
            ),
            const SizedBox(height: 16),
            _buildMaterialItem(Symbols.picture_as_pdf, 'Chapter 4: Process Sync', 'OS • 2.4 MB', AppColors.primaryFixed),
            _buildMaterialItem(Symbols.movie, 'Lecture 12: Graph Traversal', 'Data Structures • 45 mins', AppColors.secondaryFixed),
            _buildMaterialItem(Symbols.picture_as_pdf, 'Midterm Review Guide', 'Java • 1.1 MB', AppColors.tertiaryFixed),
            const SizedBox(height: 16),
            const Center(child: Text('View All Materials', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary, decoration: TextDecoration.underline))),
          ],
        ),
      ],
    );
  }

  Widget _buildAssignmentCard(String code, String title, String due, bool urgent) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: AppColors.primaryFixed, borderRadius: BorderRadius.circular(4)),
                child: Text(code, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ),
              Row(
                children: [
                  Icon(Symbols.schedule, size: 12, color: urgent ? AppColors.error : AppColors.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Text(due, style: TextStyle(fontSize: 10, fontWeight: urgent ? FontWeight.bold : FontWeight.w500, color: urgent ? AppColors.error : AppColors.onSurfaceVariant)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 40),
              backgroundColor: urgent ? AppColors.primary : AppColors.surfaceContainerHigh,
              foregroundColor: urgent ? Colors.white : AppColors.primary,
              elevation: 0,
            ),
            child: const Text('Submit Work', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildMaterialItem(IconData icon, String title, String subtitle, Color iconBg) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(4)),
                child: Icon(icon, size: 20, color: AppColors.primary, fill: 1),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primary), maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                  ],
                ),
              ),
              const Icon(Symbols.download, size: 18, color: AppColors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

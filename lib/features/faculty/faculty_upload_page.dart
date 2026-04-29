import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class FacultyUploadPage extends StatefulWidget {
  const FacultyUploadPage({super.key});

  @override
  State<FacultyUploadPage> createState() => _FacultyUploadPageState();
}

class _FacultyUploadPageState extends State<FacultyUploadPage> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 2,
      role: 'faculty',
      title: 'Academic Records',
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildHero(context),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  _buildTabs(context),
                  const SizedBox(height: 32),
                  LayoutBuilder(builder: (context, constraints) {
                    if (constraints.maxWidth > 1000) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 2, child: _buildMainContent(context)),
                          const SizedBox(width: 32),
                          Expanded(flex: 1, child: _buildSidebar(context)),
                        ],
                      );
                    } else {
                      return Column(
                        children: [
                          _buildMainContent(context),
                          const SizedBox(height: 32),
                          _buildSidebar(context),
                        ],
                      );
                    }
                  }),
                ],
              ),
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
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer.withOpacity(0.9),
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Text(
                'ACADEMIC MANAGEMENT',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                  color: AppColors.onSecondaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Upload Records',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Manage student assessments and share course materials efficiently.',
              style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(6),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 400;
          return Row(
            children: [
              _buildTab(0, isNarrow ? 'Marks' : 'Assessment Marks', Symbols.grade),
              _buildTab(1, isNarrow ? 'Materials' : 'Course Materials', Symbols.folder_open),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTab(int index, String label, IconData icon) {
    final isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTabIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.surfaceContainerLowest : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600,
                    color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    if (_selectedTabIndex == 0) {
      return _buildMarksSection(context);
    } else {
      return _buildMaterialsSection(context);
    }
  }

  Widget _buildMarksSection(BuildContext context) {
    return _buildSectionCard(
      context,
      'Class Assessment Entry',
      Symbols.edit_document,
      [
        LayoutBuilder(
          builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 600;
            return GridView.count(
              crossAxisCount: isNarrow ? 1 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: isNarrow ? 4.5 : 2.5,
              children: [
                _buildDropdownField('Select Class', 'MCA 3A'),
                _buildDropdownField('Subject Code', 'CS402'),
                _buildDropdownField('Assessment', 'Internal 1'),
                _buildDropdownField('Max Marks', '50'),
              ],
            );
          },
        ),
        const SizedBox(height: 32),
        _buildBulkUploadCard(),
        const SizedBox(height: 32),
        const Text(
          'INDIVIDUAL ENTRY',
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        _buildStudentMarkEntry('Aanya Sharma', 'MCA22001', '01'),
        _buildStudentMarkEntry('Arjun Patel', 'MCA22002', '02'),
        _buildStudentMarkEntry('Diya Singh', 'MCA22003', '03'),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: const Text('SUBMIT MARKS TO LEDGER', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
        ),
      ],
    );
  }

  Widget _buildMaterialsSection(BuildContext context) {
    return _buildSectionCard(
      context,
      'Course Material Upload',
      Symbols.upload_file,
      [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(48),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.primary.withOpacity(0.1), style: BorderStyle.solid),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), shape: BoxShape.circle),
                child: const Icon(Symbols.upload, color: AppColors.primary, size: 40),
              ),
              const SizedBox(height: 24),
              const Text('Drag and drop files here', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const Text('Supports PDF, DOCX, PPTX (Max 20MB)', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 14)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)),
                child: const Text('CHOOSE FILES'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text('UPLOADED MATERIALS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 16),
        _buildMaterialTile('Unit 1 - Introduction to Algorithms.pdf', '1.2 MB', '12 Oct, 2023'),
        _buildMaterialTile('Semester 3 Lab Manual.docx', '4.5 MB', '10 Oct, 2023'),
      ],
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Column(
      children: [
        _buildSectionCard(
          context,
          'Summary',
          Symbols.analytics,
          [
            _buildSummaryRow('Students', '48'),
            _buildSummaryRow('Marks Entered', '12/48'),
            _buildSummaryRow('Average Score', '38.5'),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 16),
            const Row(
              children: [
                Icon(Symbols.info, size: 16, color: AppColors.secondary),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Marks submitted are final and sync immediately with student portals.',
                    style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant, fontStyle: FontStyle.italic),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildSectionCard(
          context,
          'Deadlines',
          Symbols.timer,
          [
            _buildDeadlineTile('Internal 1 Marks', 'In 2 days', AppColors.error),
            _buildDeadlineTile('Syllabus Plan', 'Next Week', AppColors.secondary),
          ],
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              const Icon(Symbols.expand_more, size: 18),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBulkUploadCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          const Icon(Symbols.table_chart, color: AppColors.primary, size: 32),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bulk Excel Upload', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('Download template and upload in one click.', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          TextButton(onPressed: () {}, child: const Text('UPLOAD')),
        ],
      ),
    );
  }

  Widget _buildStudentMarkEntry(String name, String id, String roll) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 18, backgroundColor: Colors.white, child: Text(roll, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(id, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 80,
            child: TextField(
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: '00',
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Text('/ 50', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget _buildMaterialTile(String name, String size, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Symbols.description, color: AppColors.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                Text('$size • $date', style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Symbols.delete, size: 20, color: AppColors.error)),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 14)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildDeadlineTile(String label, String time, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          Text(time, style: TextStyle(color: color, fontSize: 12)),
        ],
      ),
    );
  }
}

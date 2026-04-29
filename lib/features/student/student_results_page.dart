import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class StudentResultsPage extends StatefulWidget {
  const StudentResultsPage({super.key});

  @override
  State<StudentResultsPage> createState() => _StudentResultsPageState();
}

class _StudentResultsPageState extends State<StudentResultsPage> {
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
          children: [
            _buildHeader(context),
            const SizedBox(height: 32),
            _buildCgpaOverview(context),
            const SizedBox(height: 48),
            _buildResultContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          children: [
            Container(
              width: 4,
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.secondaryFixed, borderRadius: BorderRadius.circular(20)),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Symbols.school, size: 14, color: AppColors.onSecondaryFixedVariant),
                      SizedBox(width: 4),
                      Text('B.ED DEGREE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1, color: AppColors.onSecondaryFixedVariant)),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text('Academic Results', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 36, color: AppColors.primary)),
                const Text('View your continuous assessment and end-semester results.', style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Symbols.download, size: 20),
          label: const Text('Download Marksheet'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildCgpaOverview(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 40, offset: const Offset(0, 10))],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(color: AppColors.primaryFixed.withOpacity(0.2), shape: BoxShape.circle),
            ),
          ),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('CUMULATIVE GPA', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 8),
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text('8.4', style: TextStyle(fontSize: 60, fontWeight: FontWeight.w900, color: AppColors.primary, height: 1.0)),
                        SizedBox(width: 8),
                        Text('/ 10.0', style: TextStyle(fontSize: 18, color: AppColors.onSurfaceVariant, fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(4)),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Symbols.military_tech, size: 18, color: AppColors.secondary, fill: 1),
                          SizedBox(width: 8),
                          Text('Rank: 12th in Batch', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(width: 1, height: 120, color: AppColors.outlineVariant.withOpacity(0.2)),
              const SizedBox(width: 48),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Semester Progress', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primary)),
                    const SizedBox(height: 24),
                    _buildSemProgress('Sem 1', 0.82, '8.2'),
                    const SizedBox(height: 16),
                    _buildSemProgress('Sem 2', 0.86, '8.6', color: AppColors.secondary),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSemProgress(String label, double value, String mark, {Color color = AppColors.primary}) {
    return Row(
      children: [
        SizedBox(width: 48, child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.onSurfaceVariant))),
        Expanded(
          child: LinearProgressIndicator(
            value: value,
            backgroundColor: AppColors.surfaceContainerLow,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 16),
        Text(mark, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary)),
      ],
    );
  }

  Widget _buildResultContent(BuildContext context) {
    return Column(
      children: [
        // Tabs
        Container(
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.outlineVariant.withOpacity(0.15)))),
          child: Row(
            children: [
              _buildTabItem('Semester 2 Results', 0),
              _buildTabItem('Internal CIA Marks', 1),
            ],
          ),
        ),
        const SizedBox(height: 32),
        // Result Table Card
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
          ),
          child: Column(
            children: [
              // Table Header
              Container(
                padding: const EdgeInsets.all(24),
                color: AppColors.surfaceContainerLow,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('End Semester Examination', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary)),
                        Text('May 2024 Session', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant.withOpacity(0.8))),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(color: Colors.greenAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                      child: const Text('PASS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green, letterSpacing: 1)),
                    ),
                  ],
                ),
              ),
              // Table Rows
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columnSpacing: 40,
                  headingRowColor: WidgetStateProperty.all(AppColors.surfaceBright),
                  headingTextStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1, color: AppColors.onSurfaceVariant),
                  columns: const [
                    DataColumn(label: Text('COURSE CODE & TITLE')),
                    DataColumn(label: Text('CREDITS'), numeric: true),
                    DataColumn(label: Text('INT. MARKS'), numeric: true),
                    DataColumn(label: Text('EXT. MARKS'), numeric: true),
                    DataColumn(label: Text('TOTAL'), numeric: true),
                    DataColumn(label: Text('GRADE')),
                  ],
                  rows: [
                    _buildDataRow('BED201', 'Learning and Teaching', '4', '26/30', '58/70', '84', 'A+', AppColors.secondaryFixed),
                    _buildDataRow('BED202', 'Assessment for Learning', '4', '24/30', '52/70', '76', 'A', AppColors.surfaceContainerHigh),
                    _buildDataRow('BED203', 'Pedagogy of English - II', '4', '28/30', '61/70', '89', 'A+', AppColors.secondaryFixed),
                    _buildDataRow('EPC2', 'Drama and Art (Practicum)', '2', '45/50', '-', '45', 'O', AppColors.secondaryFixed),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabItem(String label, int index) {
    final isActive = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        margin: const EdgeInsets.only(right: 32),
        padding: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: isActive ? AppColors.primary : Colors.transparent, width: 2))),
        child: Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: isActive ? FontWeight.bold : FontWeight.w500, color: isActive ? AppColors.primary : AppColors.onSurfaceVariant),
        ),
      ),
    );
  }

  DataRow _buildDataRow(String code, String title, String credits, String internal, String external, String total, String grade, Color gradeColor) {
    return DataRow(cells: [
      DataCell(Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(code, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primary)),
          Text(title, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
        ],
      )),
      DataCell(Text(credits, style: const TextStyle(fontWeight: FontWeight.w500))),
      DataCell(Text(internal, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant))),
      DataCell(Text(external, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant))),
      DataCell(Text(total, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary))),
      DataCell(Center(
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(color: gradeColor, shape: BoxShape.circle),
          child: Center(child: Text(grade, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary))),
        ),
      )),
    ]);
  }
}

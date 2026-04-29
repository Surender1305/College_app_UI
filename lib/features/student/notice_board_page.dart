import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class NoticeBoardPage extends StatefulWidget {
  const NoticeBoardPage({super.key});

  @override
  State<NoticeBoardPage> createState() => _NoticeBoardPageState();
}

class _NoticeBoardPageState extends State<NoticeBoardPage> {
  int _selectedCategoryIndex = 0;
  final List<String> _categories = ['All Notices', 'Academic', 'Examinations', 'Finance', 'Events'];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 4,
      role: 'student',
      title: 'PJP II College',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 32),
            _buildCategories(context),
            const SizedBox(height: 32),
            LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildNoticeList(context)),
                    const SizedBox(width: 48),
                    Expanded(flex: 1, child: _buildSidebar(context)),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildNoticeList(context),
                    const SizedBox(height: 48),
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
          width: 4,
          height: 48,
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
            Text('Notice Board', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 36, color: AppColors.primary)),
            const Text('Important updates and announcements.', style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }

  Widget _buildCategories(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_categories.length, (index) {
          final isSelected = _selectedCategoryIndex == index;
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ChoiceChip(
              label: Text(_categories[index]),
              selected: isSelected,
              onSelected: (val) => setState(() => _selectedCategoryIndex = index),
              selectedColor: AppColors.primary,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 13,
              ),
              backgroundColor: AppColors.surfaceContainerHigh,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide.none),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildNoticeList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Pinned Notice
        Container(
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
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(color: AppColors.secondaryFixedDim.withOpacity(0.1), shape: BoxShape.circle),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Symbols.push_pin, size: 18, color: AppColors.secondary, fill: 1),
                      SizedBox(width: 8),
                      Text('PINNED ANNOUNCEMENT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1, color: AppColors.secondary)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Revised End Semester Examination Schedule - Fall 2023',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: AppColors.primary, height: 1.2),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Due to unforeseen circumstances, the final examination schedule for the Fall 2023 semester has been revised. Please review the attached document carefully as dates and venues have changed.',
                    style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  const Divider(height: 1, thickness: 0.1),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: AppColors.errorContainer.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                            child: const Icon(Symbols.picture_as_pdf, color: AppColors.error, size: 24),
                          ),
                          const SizedBox(width: 16),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Revised_Schedule_v2.pdf', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primary)),
                              Text('2.4 MB', style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                            ],
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Symbols.download, size: 18),
                        label: const Text('Download'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondaryContainer,
                          foregroundColor: AppColors.onSecondaryContainer,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 48),
        const Text('Recent Updates', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.primary)),
        const SizedBox(height: 24),
        _buildRecentNotice(
          'Finance',
          'Oct 24, 2023',
          'Tuition Fee Payment Deadline Extension',
          'The deadline for submitting the tuition fees for the upcoming semester has been extended to November 5th without any late payment penalties.',
          AppColors.primaryFixed,
        ),
        _buildRecentNotice(
          'Events',
          'Oct 22, 2023',
          'Annual Tech Symposium - Call for Papers',
          'Students are invited to submit their research papers for the upcoming Annual Tech Symposium. Selected papers will be published in the college journal.',
          AppColors.tertiaryFixed,
        ),
      ],
    );
  }

  Widget _buildRecentNotice(String category, String date, String title, String desc, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: color.withOpacity(0.3), borderRadius: BorderRadius.circular(20)),
                child: Text(category.toUpperCase(), style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.primary, letterSpacing: 0.5)),
              ),
              Row(
                children: [
                  const Icon(Symbols.calendar_today, size: 12, color: AppColors.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Text(date, style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceVariant)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary, height: 1.2)),
          const SizedBox(height: 8),
          Text(desc, style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 16),
          Row(
            children: [
              Text('Read Full Notice', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
              const SizedBox(width: 4),
              Icon(Symbols.arrow_forward, size: 14, color: AppColors.primary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Academic Calendar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary)),
          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 0.1),
          const SizedBox(height: 24),
          _buildCalendarItem('Nov', '15', 'Mid-Term Grades Due', 'Faculty deadline for submission'),
          _buildCalendarItem('Nov', '24', 'Thanksgiving Break Starts', 'Campus closed'),
        ],
      ),
    );
  }

  Widget _buildCalendarItem(String month, String day, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
            child: Column(
              children: [
                Text(month.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
                Text(day, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.primary)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
                Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class NotificationsCenterPage extends StatefulWidget {
  const NotificationsCenterPage({super.key});

  @override
  State<NotificationsCenterPage> createState() => _NotificationsCenterPageState();
}

class _NotificationsCenterPageState extends State<NotificationsCenterPage> {
  int _selectedTabIndex = 0;
  final List<String> _tabs = ['All', 'Academic', 'Fee', 'Admin', 'Alerts'];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: -1, // Special case for sub-page
      role: 'student',
      title: 'PJP II College',
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 48),
                _buildFilterTabs(context),
                const SizedBox(height: 32),
                _buildSectionHeader('Today', badge: '2 New'),
                const SizedBox(height: 24),
                _buildNotificationCard(
                  title: 'Fee Reminder: Semester 4',
                  time: '10:30 AM',
                  desc: 'Your tuition fee for Semester 4 is due in 3 days. Please ensure timely payment to avoid late fees.',
                  icon: Symbols.payments,
                  iconBg: AppColors.errorContainer,
                  iconColor: AppColors.onBackground, // Fixed typo
                  accentColor: AppColors.error,
                  actionLabel: 'Pay Now',
                  isUnread: true,
                ),
                _buildNotificationCard(
                  title: 'New Study Material Uploaded',
                  time: '08:15 AM',
                  desc: 'Prof. Sharma has uploaded new lecture notes for Advanced Pedagogy.',
                  icon: Symbols.menu_book,
                  iconBg: AppColors.primaryFixed,
                  iconColor: AppColors.onPrimaryFixed,
                  accentColor: AppColors.primary,
                  chipLabel: 'Advanced Pedagogy',
                  isUnread: true,
                ),
                const SizedBox(height: 48),
                _buildSectionHeader('Yesterday', isMuted: true),
                const SizedBox(height: 24),
                _buildNotificationCard(
                  title: 'Attendance Alert',
                  time: 'Yesterday',
                  desc: 'Your attendance in Educational Psychology has dropped below 75%.',
                  icon: Symbols.warning,
                  iconBg: AppColors.secondaryContainer,
                  iconColor: AppColors.onSecondaryContainer,
                  accentColor: Colors.transparent,
                  isMuted: true,
                ),
                const SizedBox(height: 48),
                _buildSectionHeader('Earlier', isMuted: true),
                const SizedBox(height: 24),
                _buildNotificationCard(
                  title: 'Mid-Term Marks Released',
                  time: 'Oct 12',
                  desc: 'Marks for all subjects for the recent mid-term examinations have been published.',
                  icon: Symbols.workspace_premium,
                  iconBg: AppColors.tertiaryFixed,
                  iconColor: AppColors.onTertiaryFixed,
                  accentColor: Colors.transparent,
                  actionLabel: 'View Marks',
                  isMuted: true,
                ),
                _buildNotificationCard(
                  title: 'Library Timings Updated',
                  time: 'Oct 10',
                  desc: 'The central library will now remain open until 8:00 PM on weekdays during the exam season.',
                  icon: Symbols.campaign,
                  iconBg: AppColors.surfaceContainerHigh,
                  iconColor: AppColors.onSurfaceVariant,
                  accentColor: Colors.transparent,
                  isMuted: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 2, height: 32, decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.secondary, AppColors.secondaryFixed]), borderRadius: BorderRadius.circular(10))),
                const SizedBox(width: 12),
                Text('Notifications Center', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32, color: AppColors.primary, height: 1.0)),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Stay updated with important announcements and alerts.', style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
          ],
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.surfaceContainerLow,
            foregroundColor: AppColors.primary,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4), side: BorderSide(color: AppColors.outlineVariant.withOpacity(0.15))),
          ),
          child: const Text('Mark All Read', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildFilterTabs(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.surfaceContainerHighest))),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_tabs.length, (index) {
            final isSelected = _selectedTabIndex == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedTabIndex = index),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.surfaceContainerLowest : Colors.transparent,
                  border: isSelected ? const Border(bottom: BorderSide(color: AppColors.primary, width: 2)) : null,
                ),
                child: Text(
                  _tabs[index],
                  style: TextStyle(fontSize: 14, fontWeight: isSelected ? FontWeight.bold : FontWeight.w600, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, {String? badge, bool isMuted = false}) {
    return Row(
      children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isMuted ? AppColors.onSurfaceVariant : AppColors.primary)),
        if (badge != null) ...[
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: AppColors.secondaryFixed, borderRadius: BorderRadius.circular(20)),
            child: Text(badge, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSecondaryFixed)),
          ),
        ],
      ],
    );
  }

  Widget _buildNotificationCard({
    required String title,
    required String time,
    required String desc,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required Color accentColor,
    String? actionLabel,
    String? chipLabel,
    bool isUnread = false,
    bool isMuted = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: accentColor != Colors.transparent ? Border(left: BorderSide(color: accentColor, width: 4)) : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
                child: Icon(icon, color: iconColor, size: 24, fill: 1),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isMuted ? AppColors.primary.withOpacity(0.6) : AppColors.primary))),
                        Text(time, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(desc, style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant.withOpacity(isMuted ? 0.6 : 1.0), height: 1.5)),
                    if (chipLabel != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(4), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15))),
                        child: Text(chipLabel, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      ),
                    ],
                    if (actionLabel != null) ...[
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.surfaceContainerLow,
                          foregroundColor: AppColors.primary,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                        ),
                        child: Text(actionLabel, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ],
                ),
              ),
              if (isUnread) ...[
                const SizedBox(width: 12),
                Container(width: 8, height: 8, decoration: BoxDecoration(color: accentColor, shape: BoxShape.circle)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

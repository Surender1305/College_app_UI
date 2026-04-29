import 'dart:io';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';
import '../../core/services/auth_service.dart';

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 5,
      role: 'student',
      title: 'Profile',
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildHero(context),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Builder(builder: (context) {
                final isWide = MediaQuery.of(context).size.width > 900;
                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _buildMainColumn(context)),
                      const SizedBox(width: 24),
                      Expanded(flex: 1, child: _buildSideColumn(context)),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildMainColumn(context),
                      const SizedBox(height: 32),
                      _buildSideColumn(context),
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
      child: Stack(
        children: [
          Positioned(
            right: -50,
            top: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.secondary.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 64, 32, 48),
            child: Builder(builder: (context) {
              final isMobile = MediaQuery.of(context).size.width < 600;
              return Column(
                children: [
                  isMobile
                      ? Column(
                          children: [
                            _buildAvatar(),
                            const SizedBox(height: 24),
                            _buildHeroText(context, isMobile: true),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _buildAvatar(),
                            const SizedBox(width: 32),
                            Expanded(child: _buildHeroText(context)),
                          ],
                        ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            color: Colors.white24,
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 60,
            backgroundColor: AppColors.secondaryContainer,
            child: const Icon(Symbols.person, size: 60, color: AppColors.primary),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: AppColors.secondary,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
            ),
            child: const Icon(Symbols.photo_camera, color: Colors.white, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroText(BuildContext context, {bool isMobile = false}) {
    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          'Rahul Kumar',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
                fontSize: isMobile ? 32 : 40,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'Bachelor of Computer Applications (BCA)',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: isMobile ? 14 : 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            _buildBadge('Semester V', AppColors.secondaryContainer, AppColors.onSecondaryContainer),
            const SizedBox(width: 12),
            _buildBadge('Roll No: MCA22001', Colors.white12, Colors.white),
          ],
        ),
      ],
    );
  }

  Widget _buildBadge(String label, Color bg, Color text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(100)),
      child: Text(
        label,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: text),
      ),
    );
  }

  Widget _buildMainColumn(BuildContext context) {
    return Column(
      children: [
        _buildSectionCard(
          context,
          'Academic Standing',
          Symbols.analytics,
          [
            Row(
              children: [
                Expanded(child: _buildStatItem('GPA', '3.8', 'Top 5%', AppColors.primary)),
                Expanded(child: _buildStatItem('Attendance', '82%', '+2% Target', AppColors.secondary)),
                Expanded(child: _buildStatItem('Credits', '64', '8 Left', AppColors.onPrimaryFixedVariant)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildSectionCard(
          context,
          'Personal Information',
          Symbols.person_outline,
          [
            _buildDetailRow('Institutional Email', 'rahul.k@pjpii.edu', Symbols.mail),
            _buildDetailRow('Phone Number', '+91 98765 43210', Symbols.phone),
            _buildDetailRow('Date of Birth', '15 August 2002', Symbols.calendar_today),
            _buildDetailRow('Blood Group', 'O+', Symbols.bloodtype),
            _buildDetailRow('Address', '42, Academic Heights, South Block, Pondicherry', Symbols.location_on),
          ],
        ),
        const SizedBox(height: 24),
        _buildSectionCard(
          context,
          'Guardian Details',
          Symbols.supervisor_account,
          [
            _buildDetailRow('Father\'s Name', 'Rajesh Kumar', Symbols.person),
            _buildDetailRow('Emergency Contact', '+91 98765 00000', Symbols.emergency),
          ],
        ),
      ],
    );
  }

  Widget _buildSideColumn(BuildContext context) {
    return Column(
      children: [
        _buildSectionCard(
          context,
          'Documents',
          Symbols.folder_open,
          [
            _buildDocItem('Digital ID Card', Symbols.id_card),
            _buildDocItem('Sem IV Marksheet', Symbols.description),
            _buildDocItem('Fee Receipt #405', Symbols.receipt_long),
            _buildDocItem('Library Pass', Symbols.library_books),
          ],
        ),
        const SizedBox(height: 24),
        _buildSectionCard(
          context,
          'Security & System',
          Symbols.settings,
          [
            _buildActionItem(context, 'Change Password', Symbols.lock, () {}),
            _buildActionItem(context, 'Two-Factor Auth', Symbols.security, () {}),
            _buildActionItem(context, 'Device Management', Symbols.devices, () {}),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final auth = AuthService();
                await auth.logout();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error.withOpacity(0.1),
                foregroundColor: AppColors.error,
                elevation: 0,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Symbols.logout, size: 20),
                  SizedBox(width: 12),
                  Text('Logout Session', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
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

  Widget _buildStatItem(String label, String value, String sub, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: color)),
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
          child: Text(sub, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: color)),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, size: 18, color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocItem(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold))),
          const Icon(Symbols.download, size: 18, color: AppColors.onSurfaceVariant),
        ],
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColors.onSurfaceVariant, size: 22),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      trailing: const Icon(Symbols.chevron_right, size: 20),
    );
  }
}

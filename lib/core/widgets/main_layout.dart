import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../theme/app_colors.dart';
import '../services/auth_service.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final int currentIndex;
  final String role; // 'admin', 'student', 'faculty'
  final String title;

  const MainLayout({
    super.key,
    required this.child,
    required this.currentIndex,
    required this.role,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        drawer: !isDesktop ? _buildSidebar(context) : null,
        body: Column(
          children: [
            _buildTopHeader(context),
            if (isDesktop)
              Expanded(
                child: Row(
                  children: [
                    _buildSidebar(context),
                    Expanded(child: child),
                  ],
                ),
              )
            else
              Expanded(child: child),
          ],
        ),
        bottomNavigationBar: !isDesktop ? _buildBottomNav(context) : null,
      ),
    );
  }

  Widget _buildTopHeader(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Brand Logo
          Image.asset(
            'assets/logo.png',
            height: 40,
            width: 40,
            fit: BoxFit.contain,
          ),
          
          if (isDesktop) ...[
            const SizedBox(width: 64),
            Expanded(
              flex: 3,
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Symbols.search, size: 20, color: AppColors.onSurfaceVariant),
                    SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search for resources, files, or users...',
                          hintStyle: TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          
          const Spacer(),
          
          // Notifications
          IconButton(
            icon: const Icon(Symbols.notifications, size: 24, color: AppColors.onSurfaceVariant),
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
          ),
          const SizedBox(width: 12),
          
          // Profile Mini
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/profile'),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.secondary.withOpacity(0.3), width: 1.5),
              ),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.surfaceContainerHigh,
                child: const Icon(Symbols.person, size: 18, color: AppColors.primary, fill: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    final navItems = _getNavItems(role);
    
    return Container(
      width: 280,
      color: AppColors.surfaceContainerLow,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 32),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.surfaceVariant,
                  child: const Icon(Symbols.person, fill: 1, color: AppColors.primary),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        role == 'admin' ? 'Academic Registrar' : 'Rahul Kumar',
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        role == 'admin' ? 'Administrator' : 'Student • SEM V',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.onSurfaceVariant.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Nav Items
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: navItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final item = navItems[index];
                final isActive = currentIndex == index;
                
                return InkWell(
                  onTap: () {
                    if (item.route != null) {
                      Navigator.pushNamedAndRemoveUntil(context, item.route!, (route) => false);
                    }
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.surfaceContainerLowest : Colors.transparent,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                      border: Border(
                        left: BorderSide(
                          color: isActive ? AppColors.secondary : Colors.transparent,
                          width: 4,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          item.icon,
                          color: isActive ? AppColors.primary : AppColors.onSurfaceVariant,
                          fill: isActive ? 1 : 0,
                          size: 24,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            item.label,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                              color: isActive ? AppColors.primary : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Brand Section & Logout
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                InkWell(
                  onTap: () async {
                    final auth = AuthService();
                    await auth.logout();
                    if (context.mounted) {
                      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                    }
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Symbols.logout, color: AppColors.error, size: 24),
                        SizedBox(width: 16),
                        Text(
                          'Logout',
                          style: TextStyle(
                            color: AppColors.error,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(color: AppColors.outlineVariant, thickness: 0.2),
                const SizedBox(height: 16),
                Text(
                  'JP2 COLLEGE',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    letterSpacing: 2,
                    fontSize: 14,
                    color: AppColors.onSurfaceVariant.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    final navItems = _getNavItems(role);
    
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.outlineVariant.withOpacity(0.1))),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: List.generate(navItems.length, (index) {
            final item = navItems[index];
            final isActive = currentIndex == index;
            
            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (item.route != null && !isActive) {
                    Navigator.pushNamedAndRemoveUntil(context, item.route!, (route) => false);
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: isActive ? 24 : 0,
                        height: 2,
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Icon(
                        item.icon,
                        color: isActive ? AppColors.primary : AppColors.outline,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label.split(' ').first,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                          color: isActive ? AppColors.primary : AppColors.outline,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  List<_NavItem> _getNavItems(String role) {
    if (role == 'admin') {
      return [
        _NavItem(Symbols.dashboard, 'Dashboard', '/admin'),
        _NavItem(Symbols.person, 'Users', '/admin/users'),
        _NavItem(Symbols.campaign, 'Notices', '/admin/notices'),
        _NavItem(Symbols.calendar_view_month, 'Timetable', '/admin/timetable'),
        _NavItem(Symbols.settings, 'Settings', '/settings'),
      ];
    } else if (role == 'faculty') {
      return [
        _NavItem(Symbols.home, 'HOME', '/faculty'),
        _NavItem(Symbols.person_check, 'ATTENDANCE', '/faculty/attendance'),
        _NavItem(Symbols.star, 'MARKS', '/faculty/uploads'),
        _NavItem(Symbols.groups, 'STUDENTS', '/faculty/students'),
        _NavItem(Symbols.account_circle, 'PROFILE', '/profile'),
      ];
    } else {
      return [
        _NavItem(Symbols.dashboard, 'Dashboard', '/student'),
        _NavItem(Symbols.calendar_month, 'Timetable', '/student/timetable'),
        _NavItem(Symbols.rule, 'Attendance', '/student/attendance'),
        _NavItem(Symbols.school, 'Academic', '/student/academic'),
        _NavItem(Symbols.payments, 'Finance', '/student/finance'),
      ];
    }
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final String? route;
  _NavItem(this.icon, this.label, this.route);
}

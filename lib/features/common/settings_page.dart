import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';
import '../../core/services/settings_service.dart';
import '../../core/services/auth_service.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final SettingsService _settingsService = SettingsService();
  bool _isLoading = true;
  Map<String, dynamic>? _userData;
  bool _biometricEnabled = true;
  bool _pushEnabled = true;
  bool _remindersEnabled = true;
  bool _emailEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await _settingsService.getSettings();
    if (mounted && settings != null) {
      setState(() {
        _userData = settings['user'];
        _biometricEnabled = settings['biometric_enabled'] ?? true;
        _pushEnabled = settings['push_enabled'] ?? true;
        _remindersEnabled = settings['reminders_enabled'] ?? true;
        _emailEnabled = settings['email_enabled'] ?? false;
        _isLoading = false;
      });
    } else if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _showProfileEditor() async {
    if (_userData == null) return;
    
    final firstNameController = TextEditingController(text: _userData!['first_name']);
    final lastNameController = TextEditingController(text: _userData!['last_name']);
    final phoneController = TextEditingController(text: _userData!['phone_number']);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Personal Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: firstNameController, decoration: const InputDecoration(labelText: 'First Name')),
            TextField(controller: lastNameController, decoration: const InputDecoration(labelText: 'Last Name')),
            TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Phone Number')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              // Update user via ProfileSettingsView (it supports nested user update if we implement it, 
              // or we use UserProfileView)
              // For simplicity, let's just use the current profile update and assume we can pass user data
              final success = await _settingsService.updateSettings({
                'user': {
                  'first_name': firstNameController.text,
                  'last_name': lastNameController.text,
                  'phone_number': phoneController.text,
                }
              });
              if (success) {
                _loadSettings();
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _showPasswordEditor() async {
    final passController = TextEditingController();
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: TextField(
          controller: passController,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'New Password'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final success = await _settingsService.updateSettings({
                'user': {'password': passController.text}
              });
              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password changed successfully')));
                Navigator.pop(context);
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  Future<void> _updateSetting(String key, bool value) async {
    // Optimistic UI update
    setState(() {
      if (key == 'biometric_enabled') _biometricEnabled = value;
      if (key == 'push_enabled') _pushEnabled = value;
      if (key == 'reminders_enabled') _remindersEnabled = value;
      if (key == 'email_enabled') _emailEnabled = value;
    });

    final success = await _settingsService.updateSettings({key: value});
    if (!success && mounted) {
      // Revert if failed
      setState(() {
        if (key == 'biometric_enabled') _biometricEnabled = !value;
        if (key == 'push_enabled') _pushEnabled = !value;
        if (key == 'reminders_enabled') _remindersEnabled = !value;
        if (key == 'email_enabled') _emailEnabled = !value;
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to update setting.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 4, 
      role: 'admin',
      title: 'Settings',
      child: _isLoading ? const Center(child: CircularProgressIndicator()) : SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 64),
                _buildSection(
                  context,
                  'Account Security',
                  Symbols.manage_accounts,
                  [
                    _buildNavigationItem('Personal Profile', 'Update your demographic details', Symbols.person, onTap: _showProfileEditor),
                    _buildNavigationItem('Change Password', 'Update your account security', Symbols.lock, onTap: _showPasswordEditor),
                    _buildSwitchItem('Biometric Login', 'Face ID / Touch ID', _biometricEnabled, (val) => _updateSetting('biometric_enabled', val), icon: Symbols.fingerprint),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSection(
                  context,
                  'Notifications',
                  Symbols.notifications_active,
                  [
                    _buildSwitchItem('Push Notifications', 'Receive alerts on your device', _pushEnabled, (val) => _updateSetting('push_enabled', val)),
                    _buildSwitchItem('Class Reminders', '15 minutes before schedule', _remindersEnabled, (val) => _updateSetting('reminders_enabled', val)),
                    _buildSwitchItem('Email Updates', 'Weekly digests and announcements', _emailEnabled, (val) => _updateSetting('email_enabled', val)),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSection(
                  context,
                  'Appearance',
                  Symbols.palette,
                  [
                    _buildDropdownItem('Dark Mode', 'System default applied', 'System'),
                    _buildDropdownItem('Language', 'Interface localization', 'English'),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSection(
                  context,
                  'About',
                  Symbols.info,
                  [
                    _buildLinkItem('College Information'),
                    _buildLinkItem('Help & Support'),
                    _buildLinkItem('Privacy Policy'),
                  ],
                ),
                const SizedBox(height: 48),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      final auth = AuthService();
                      await auth.logout();
                      if (context.mounted) {
                        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                      }
                    },
                    icon: const Icon(Symbols.logout, size: 20),
                    label: const Text('Sign Out Securely'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error.withOpacity(0.1),
                      foregroundColor: AppColors.error,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                Center(
                  child: Column(
                    children: [
                      const Text('Pope John Paul II College of Education', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.onSurfaceVariant)),
                      Text('App Version 1.0.0', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant.withOpacity(0.6))),
                    ],
                  ),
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
      children: [
        Container(width: 4, height: 64, decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.secondary, AppColors.secondaryFixed]), borderRadius: BorderRadius.circular(10))),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_userData != null ? '${_userData!['first_name']} ${_userData!['last_name']}' : 'Settings', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 48, color: AppColors.primary, height: 1.0)),
            Text(_userData != null ? _userData!['email'] : 'Manage your academic profile, preferences, and security settings.', style: const TextStyle(fontSize: 16, color: AppColors.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, IconData icon, List<Widget> items) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(32)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary.withOpacity(0.7), size: 24),
              const SizedBox(width: 12),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 32),
          Column(children: items),
        ],
      ),
    );
  }

  Widget _buildNavigationItem(String title, String subtitle, IconData icon, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          onTap: onTap,
          leading: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.05), shape: BoxShape.circle), child: Icon(icon, color: AppColors.primary, size: 20)),
          title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
          subtitle: Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
          trailing: const Icon(Symbols.chevron_right, color: AppColors.onSurfaceVariant, size: 20),
        ),
      ),
    );
  }

  Widget _buildSwitchItem(String title, String subtitle, bool value, ValueChanged<bool> onChanged, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: icon != null ? Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.05), shape: BoxShape.circle), child: Icon(icon, color: AppColors.primary, size: 20)) : null,
          title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
          subtitle: Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
          trailing: Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.surfaceContainerHigh,
            inactiveThumbColor: Colors.white,
            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownItem(String title, String subtitle, String selectedValue) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  Text(selectedValue, style: const TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w500)),
                  const SizedBox(width: 8),
                  const Icon(Symbols.expand_more, size: 16, color: AppColors.primary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLinkItem(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          onTap: () {},
          title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
          trailing: const Icon(Symbols.open_in_new, color: AppColors.onSurfaceVariant, size: 16),
        ),
      ),
    );
  }
}

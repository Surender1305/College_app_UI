import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';
import '../../core/services/user_service.dart';

class UserManagementPage extends StatefulWidget {
  const UserManagementPage({super.key});

  @override
  State<UserManagementPage> createState() => _UserManagementPageState();
}

class _UserManagementPageState extends State<UserManagementPage> {
  final UserService _userService = UserService();
  List<dynamic> _users = [];
  List<dynamic> _departments = [];
  bool _isLoading = true;
  String _selectedRoleTab = 'Student';

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedRole = 'STUDENT';
  dynamic _selectedDepartment;
  int _selectedYear = 1;

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    _fetchUsers();
    final depts = await _userService.getDepartments();
    if (mounted) {
      setState(() {
        _departments = depts;
        if (_departments.isNotEmpty) {
          _selectedDepartment = _departments.first;
        }
      });
    }
  }

  Future<void> _fetchUsers() async {
    setState(() => _isLoading = true);
    final users = await _userService.getUsers(role: _selectedRoleTab);
    setState(() {
      _users = users;
      _isLoading = false;
    });
  }

  Future<void> _handleCreateUser() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in Name and Email')),
      );
      return;
    }

    final userData = {
      'username': _emailController.text.split('@').first,
      'first_name': _nameController.text.split(' ').first,
      'last_name': _nameController.text.contains(' ') ? _nameController.text.split(' ').last : '',
      'email': _emailController.text,
      'role': _selectedRole,
      'phone_number': _phoneController.text,
      'department': _selectedDepartment?['id'],
      'year': _selectedYear,
    };

    final result = await _userService.createUser(userData);
    if (result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User Created Successfully')),
      );
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _fetchUsers();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'] ?? 'Failed to create user')),
      );
    }
  }

  Future<void> _handleDeleteUser(int id) async {
    final success = await _userService.deleteUser(id);
    if (success) {
      _fetchUsers();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;

    return MainLayout(
      currentIndex: 1,
      role: 'admin',
      title: 'User Management',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPageHeader(context),
            const SizedBox(height: 32),
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 7, child: _buildUserListSection(context)),
                  const SizedBox(width: 24),
                  Expanded(flex: 4, child: _buildQuickCreateForm(context)),
                ],
              )
            else
              Column(
                children: [
                  _buildUserListSection(context),
                  const SizedBox(height: 32),
                  _buildQuickCreateForm(context),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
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
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'User Management',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                const Text(
                  'Create, update, and manage institutional access.',
                  style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUserListSection(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 500;
              return Flex(
                direction: isNarrow ? Axis.vertical : Axis.horizontal,
                children: [
                  Expanded(
                    flex: isNarrow ? 0 : 1,
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Symbols.search, size: 20),
                        hintText: 'Search users...',
                        hintStyle: const TextStyle(fontSize: 13),
                        filled: true,
                        fillColor: AppColors.surfaceContainerLow,
                        contentPadding: const EdgeInsets.symmetric(vertical: 0),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  if (isNarrow) const SizedBox(height: 16) else const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildTabButton('Student', _selectedRoleTab == 'Student'),
                          _buildTabButton('Faculty', _selectedRoleTab == 'Faculty'),
                          _buildTabButton('Admin', _selectedRoleTab == 'Admin'),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('EXISTING ${_selectedRoleTab.toUpperCase()}S', style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2, fontSize: 13)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(color: AppColors.secondaryFixed.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                      child: Text('${_users.length} Active', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.all(40.0),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_users.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(40.0),
                  child: Center(child: Text('No users found.')),
                )
              else
                ..._users.take(10).map((user) => _buildUserItem(
                  user['username'].substring(0, 2).toUpperCase(),
                  '${user['first_name'] ?? ''} ${user['last_name'] ?? ''}',
                  user['username'],
                  user['role'],
                  true,
                  user['id'],
                )),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabButton(String label, bool isActive) {
    return GestureDetector(
      onTap: () {
        setState(() => _selectedRoleTab = label);
        _fetchUsers();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppColors.surfaceContainerLowest : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: isActive ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)] : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
            color: isActive ? AppColors.primary : AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  Widget _buildUserItem(String initials, String name, String id, String details, bool isActive, int dbId) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.surfaceContainerLow, width: 1)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.surfaceVariant,
            child: Text(initials, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name.trim().isEmpty ? id : name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
                Text('ID: $id • $details', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _buildIconButton(Symbols.edit, 'Edit', onPressed: () {}),
          _buildIconButton(Symbols.block, 'Delete', isError: true, onPressed: () => _handleDeleteUser(dbId)),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, String tooltip, {bool isError = false, required VoidCallback onPressed}) {
    return IconButton(
      icon: Icon(icon, size: 18, color: isError ? AppColors.error : AppColors.onSurfaceVariant),
      onPressed: onPressed,
      tooltip: tooltip,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.surfaceContainerLow.withOpacity(0.5),
        padding: const EdgeInsets.all(8),
      ),
    );
  }

  Widget _buildQuickCreateForm(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Symbols.person, color: AppColors.secondary, size: 24),
              SizedBox(width: 12),
              Text('Quick Create', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 24),
          _buildField('Full Name', 'Enter full name', _nameController),
          const SizedBox(height: 16),
          _buildRoleDropdown(),
          const SizedBox(height: 16),
          _buildField('Email Address', 'example@pjpcollege.com', _emailController),
          const SizedBox(height: 16),
          _buildField('Phone Number', '+91 XXXXX XXXXX', _phoneController),
          const SizedBox(height: 16),
          _buildDepartmentDropdown(),
          const SizedBox(height: 16),
          _buildYearDropdown(),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: _handleCreateUser,
            icon: const Icon(Symbols.send, size: 18),
            label: const Text('CREATE USER'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 20),
              minimumSize: const Size(double.infinity, 56),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField(String label, String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppColors.outline.withOpacity(0.3), fontSize: 13),
            fillColor: AppColors.surfaceContainerLowest,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleDropdown() {
    return _buildDropdown('Role', _selectedRole, [
      const DropdownMenuItem(value: 'STUDENT', child: Text('Student')),
      const DropdownMenuItem(value: 'FACULTY', child: Text('Faculty')),
      const DropdownMenuItem(value: 'ADMIN', child: Text('Admin')),
    ], (val) => setState(() => _selectedRole = val!));
  }

  Widget _buildDepartmentDropdown() {
    return _buildDropdown('Department', _selectedDepartment, _departments.map((d) {
      return DropdownMenuItem(value: d, child: Text(d['name']));
    }).toList(), (val) => setState(() => _selectedDepartment = val));
  }

  Widget _buildYearDropdown() {
    return _buildDropdown('Year', _selectedYear, List.generate(4, (i) => i + 1).map((y) {
      return DropdownMenuItem(value: y, child: Text('Year $y'));
    }).toList(), (val) => setState(() => _selectedYear = val!));
  }

  Widget _buildDropdown(String label, dynamic value, List<DropdownMenuItem<dynamic>> items, ValueChanged<dynamic> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: const BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            border: Border(bottom: BorderSide(color: AppColors.primaryFixed)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<dynamic>(
              value: value,
              isExpanded: true,
              style: const TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w500),
              icon: const Icon(Symbols.arrow_drop_down, size: 20),
              items: items,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

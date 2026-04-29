import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/services/auth_service.dart';
import '../student/student_dashboard.dart';
import '../faculty/faculty_dashboard.dart';
import '../admin/admin_dashboard.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String _selectedRole = 'Student';
  bool _obscurePassword = true;
  bool _isLoading = false;
  
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both username and password')),
      );
      return;
    }

    setState(() => _isLoading = true);

    bool success = await _authService.login(
      _usernameController.text,
      _passwordController.text,
    );

    if (success) {
      // Fetch profile to verify role
      final profile = await _authService.getProfile();
      setState(() => _isLoading = false);

      if (profile != null) {
        String role = profile['role']; // ADMIN, FACULTY, STUDENT
        
        if (context.mounted) {
          String route = '/student';
          if (role == 'ADMIN') route = '/admin';
          if (role == 'FACULTY') route = '/faculty';
          
          Navigator.pushReplacementNamed(context, route);
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login successful but failed to fetch profile.')),
          );
        }
      }
    } else {
      setState(() => _isLoading = false);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login failed. Please check your credentials and server connection.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Watermark
          Positioned(
            right: -100,
            bottom: -50,
            child: Opacity(
              opacity: 0.03,
              child: Image.asset(
                'assets/logo.png',
                width: 500,
                height: 500,
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: _buildFormContent(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormContent(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 64),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Center Logo
            Center(
              child: Image.asset(
                'assets/logo.png',
                height: 110,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            _buildHeader(context),
            const SizedBox(height: 24),
            _buildRoleSelector(),
            const SizedBox(height: 24),
            _buildInputFields(),
            const SizedBox(height: 32),
            _buildActionButton(),
            const SizedBox(height: 40),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Welcome Back! 👋 Login to continue',
          style: TextStyle(
            fontSize: 18, 
            color: Color(0xFF44474E), 
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFB8860B), Color(0xFFFFD700)],
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SELECT ROLE',
          style: TextStyle(
            fontSize: 12, 
            fontWeight: FontWeight.bold, 
            color: Color(0xFF44474E), 
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFD6E3FF), width: 2),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedRole,
              isExpanded: true,
              icon: const Icon(Symbols.expand_more, color: Color(0xFF001B3D)),
              dropdownColor: Colors.white,
              elevation: 4,
              style: const TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.w600, 
                color: Color(0xFF001B3D),
              ),
              items: ['Student', 'Faculty', 'Admin'].map((String role) {
                return DropdownMenuItem<String>(
                  value: role,
                  child: Text(role),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() => _selectedRole = newValue);
                }
              },
            ),
          ),
        ),
      ],
    );
  }



  Widget _buildInputFields() {
    return Column(
      children: [
        _buildTextField('USER ID / EMAIL', 'Enter your credentials'),
        const SizedBox(height: 24),
        _buildPasswordField(),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            child: const Text(
              'Forgot Password?',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label, 
          style: const TextStyle(
            fontSize: 12, 
            fontWeight: FontWeight.bold, 
            color: Color(0xFF44474E), 
            letterSpacing: 1.2,
          ),
        ),
        TextField(
          controller: _usernameController,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 18, color: Color(0xFF9EA0A5)),
            enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD6E3FF), width: 2)),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF001B3D), width: 2)),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PASSWORD', 
          style: const TextStyle(
            fontSize: 12, 
            fontWeight: FontWeight.bold, 
            color: Color(0xFF44474E), 
            letterSpacing: 1.2,
          ),
        ),
        TextField(
          controller: _passwordController,
          obscureText: _obscurePassword,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: '••••••••',
            hintStyle: const TextStyle(fontSize: 18, color: Color(0xFF9EA0A5)),
            enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD6E3FF), width: 2)),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF001B3D), width: 2)),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword ? Symbols.visibility_off : Symbols.visibility,
                color: Color(0xFF44474E),
              ),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF000A1E),
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 72),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: _isLoading 
          ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
          : const Text('LOGIN', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: 1.5)),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Symbols.support_agent, size: 20, color: Colors.black),
            const SizedBox(width: 8),
            const Icon(Symbols.call, size: 20, color: Colors.black),
            const SizedBox(width: 8),
            const Text(
              '0413-XXXXXXX', 
              style: TextStyle(fontSize: 14, color: Colors.black, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'v1.0 | PJP College 2025', 
          style: TextStyle(fontSize: 14, color: Color(0xFF44474E), fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

}

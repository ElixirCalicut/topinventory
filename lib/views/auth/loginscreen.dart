import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:topinv/views/core/db/storedprocedure.dart';
import 'package:topinv/views/dashboard/homescreen.dart';

import '../dashboard/dialog.dart';

/// Login Screen Widget for user authentication
///
/// Connects to SQL database to validate user credentials.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // ──────────────────────────────────────────────────────────────
  // UI constants
  static const double _dialogHeightRatio = 0.38;
  static const double _dialogWidthRatio = 0.34;
  static const double _logoHeight = 80.0;
  static const double _fieldSpacing = 10.0;
  static const double _buttonHeight = 30.0;
  static const double _mobileButtonHeight = 40.0;
  static const double _buttonWidth = 80.0;
  static const double _buttonSpacing = 30.0;

  static const TextStyle _inputTextStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.black,
    fontFamily: 'Roboto',
  );

  static const TextStyle _buttonTextStyle = TextStyle(
    color: Colors.black,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  // ──────────────────────────────────────────────────────────────
  // Controllers
  final TextEditingController _userController =
      TextEditingController(text: "Admin");
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ──────────────────────────────────────────────────────────────
  // Authentication logic
  Future<bool> _loginFromDatabase(String username, String password) async {
    try {
      // Convert username to uppercase to match DB (if DB stores uppercase)
      final upperUsername = username.toUpperCase();

      final DatabaseService databaseService = DatabaseService();
      final json = await databaseService.search(
        'User Mst', // <-- no [ ] here
        '[User Name] = @userName',
        {'userName': upperUsername},
      );

      final rows = _parseJsonRows(json);
      if (rows.isEmpty) return false; // user not found

      final user = rows.first;

      final dbHash = user['Pwd'] as String? ?? '';
      final enteredHash = _hashPassword(password);

      final isActive = user['ACTIVE'] == 1;

      return isActive && dbHash == enteredHash;
    } catch (e, st) {
      debugPrint('Login DB check failed: $e\n$st');
      return false;
    }
  }

  List<Map<String, dynamic>> _parseJsonRows(String json) {
    final list = jsonDecode(json);
    return List<Map<String, dynamic>>.from(list);
  }

  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<void> _handleLogin() async {
    final username = _userController.text.trim();
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Please enter both username and password',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );

      return;
    }

    final ok = await _loginFromDatabase(username, password);
    if (ok) {
      _navigateToHomeScreen();
    } else {
      showCustomDialog(
        context: context,
        title: 'Error',
        content: 'Invalid credentials or inactive user',
        buttonName: 'OK',
        onRetry: () => Navigator.of(context).pop(),
      );
    }
  }

  void _navigateToHomeScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  // ──────────────────────────────────────────────────────────────
  // UI BUILD
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: _buildLoginDialog(size),
      ),
    );
  }

  Widget _buildLoginDialog(Size size) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        height: size.height * _dialogHeightRatio,
        width: size.width * _dialogWidthRatio,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(10),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              _buildLogo(),
              const SizedBox(height: 3),
              _buildUsernameField(),
              const SizedBox(height: _fieldSpacing),
              _buildPasswordField(),
              const SizedBox(height: 20),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Row(
      children: [
        Icon(Icons.vpn_key, size: 24),
        SizedBox(width: 5),
        Text(
          'Enter Login Password',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildLogo() {
    return Row(
      children: [
        Expanded(
          child: Image.asset(
            'assets/images/password.png',
            height: _logoHeight,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: _logoHeight,
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported, size: 40),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildUsernameField() {
    return Row(
      children: [
        const SizedBox(
          width: 80,
          child: Text("User:"),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextFormField(
            controller: _userController,
            style: _inputTextStyle,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Username is required';
              }
              return null;
            },
            autocorrect: false,
            enableSuggestions: false,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Row(
      children: [
        const SizedBox(
          width: 80,
          child: Text("Password:"),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextFormField(
            controller: _passwordController,
            style: _inputTextStyle,
            obscureText: true,
            enableSuggestions: false,
            autocorrect: false,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Password is required';
              }
              return null;
            },
            onFieldSubmitted: (value) => _handleLogin(),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildActionButton(label: 'OK', onPressed: _handleLogin),
        const SizedBox(width: _buttonSpacing),
        _buildActionButton(
          label: 'Close',
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: Platform.isWindows ? _buttonHeight : _mobileButtonHeight,
      width: _buttonWidth,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1.0),
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(4),
      ),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: Text(
          label,
          style: _buttonTextStyle,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:topinv/core/controls/controlspage.dart';
import 'package:topinv/core/controls/coommonbutton.dart';
import 'package:topinv/core/controls/textcontrols.dart';
import 'package:topinv/views/auth/loginscreen.dart';
import 'package:topinv/views/core/db/storedprocedure.dart';
import 'package:topinv/views/dashboard/dialog.dart';
import 'package:topinv/views/dashboard/xl_PrinterConfig.dart';
import 'package:crypto/crypto.dart';
import 'package:intl/intl.dart';

/// Database Settings Screen for configuring database connection
/// Handles SQL Server connection configuration and testing
class DatabaseSettingsScreen extends StatefulWidget {
  const DatabaseSettingsScreen({super.key});

  @override
  State<DatabaseSettingsScreen> createState() => _DatabaseSettingsScreenState();
}

class _DatabaseSettingsScreenState extends State<DatabaseSettingsScreen> {
  // Constants for UI dimensions and styling
  static const double _dialogHeightRatio = 0.6;
  static const double _dialogWidthRatio = 0.35;
  static const double _fieldHeightRatio = 0.025;
  static const double _buttonHeightRatio = 0.03;
  static const double _buttonWidthRatio = 0.05;
  static const String _defaultDatabase = 'topinvatom';
  static const String _defaultAuthMethod = 'Sql Server Connection';

  // Form and validation
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Database configuration
  late String _databaseName;
  final DatabaseService _databaseService = DatabaseService();

  // Device information
  static final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  Map<String, dynamic> _deviceData = <String, dynamic>{};

  @override
  void initState() {
    super.initState();
    _initializeScreen();
  }

  /// Initialize screen with default values and device data
  Future<void> _initializeScreen() async {
    try {
      _databaseName = _defaultDatabase;
      await _loadDeviceData();
    } catch (error) {
      debugPrint('Error initializing screen: $error');
      // Continue with initialization even if device data fails
    }
  }

  /// Load device information and set default server name
  Future<void> _loadDeviceData() async {
    if (!Platform.isWindows) {
      serverController.text = '';
      return;
    }

    try {
      final windowsInfo = await _deviceInfoPlugin.windowsInfo;
      _deviceData = _extractWindowsDeviceInfo(windowsInfo);

      setState(() {
        serverController.text = _deviceData['computerName'] ?? '';
      });
    } catch (error) {
      debugPrint('Error loading device data: $error');
      // Set empty server name on error
      serverController.text = '';
    }
  }

  /// Extract relevant information from Windows device info
  Map<String, dynamic> _extractWindowsDeviceInfo(WindowsDeviceInfo data) {
    return <String, dynamic>{
      'computerName': data.computerName,
    };
  }

  /// Test database connection with current settings
  Future<bool> _testDatabaseConnection(BuildContext context) async {
    try {
      // Store configuration before testing
      await _storeDatabaseConfiguration();

      // Attempt connection
      final isConnected = await _databaseService.connect(context);
      debugPrint('Database connection test result: $isConnected');

      return isConnected ?? false;
    } catch (e) {
      debugPrint('Database connection test failed: $e');
      return false;
    }
  }

  /// Store database configuration settings
  Future<void> _storeDatabaseConfiguration() async {
    try {
      final config = xl_Printerconfig();
      await config.loadConfig();

      await config.storeDatabaseConfigDetails(
        serverName: serverController.text.trim(),
        databaseName: _databaseName,
        userName: userNameController.text.trim(),
        password: passwordController.text,
        ipAddress: ipAddressController.text.trim(),
      );

      await config.getDatabaseConfigDetails();
      debugPrint('Database configuration stored successfully');
    } catch (e, stackTrace) {
      debugPrint('Error storing database configuration: $e');
      debugPrint('Stack trace: $stackTrace');
      rethrow; // Re-throw to handle at higher level
    }
  }

  /// Create default admin user in the database


  Future<void> _createAdminUser() async {
    try {
      // 1️⃣ Check if an ADMIN user already exists
      final existing = await _databaseService.search(
        'User Mst',                  // 👈 no brackets here
        '[User Name] = @userName',
        {'userName': 'ADMIN'},
      );

      // The service methods (listAll/search) normally return a JSON string.
      // Adjust this depending on the real return type of your _sql.getData.
      final List<dynamic> rows = jsonDecode(existing);

      if (rows.isNotEmpty) {
        debugPrint('ADMIN user already exists – skipping creation');
        return;
      }

      // 2️⃣ Insert if no ADMIN found
      final currentTime =
      DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

      await _databaseService.create('[User Mst]', {
        'Company ID': 1,
        'User Code': 1,
        'User Name': 'ADMIN',
        'Pwd': _hashPassword('admin@123'),
        'Contact Number': '9999999999',
        'ADMIN': 1,
        'ACTIVE': 1,
        'Remarks': 'Initial admin user',
        'Hide Main Menu Screen': 0,
        'Entered By': 1,
        'Entry Date': currentTime,
        'flgdeleted': 0,
      });

      debugPrint('Admin user created successfully');
    } catch (e) {
      debugPrint('Error creating admin user: $e');
      rethrow;
    }
  }


  /// Hash password using SHA256
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Handle successful database connection
  Future<void> _handleSuccessfulConnection() async {
    showCustomDialog(
      context: context,
      title: 'Elixir POS',
      content: 'Database is connected successfully.',
      buttonName: 'OK',
      onRetry: () async {
        try {
          await _createAdminUser();

          if (mounted) {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          }
        } catch (e) {
          debugPrint('Error in post-connection setup: $e');
          if (mounted) {
            _showErrorDialog('Failed to complete setup: $e');
          }
        }
      },
    );
  }

  /// Handle failed database connection
  void _handleFailedConnection() {
    showCustomDialog(
      context: context,
      title: 'Elixir POS',
      content: 'Database connection Failed.',
      buttonName: 'Retry',
      onRetry: () => Navigator.of(context).pop(),
    );
  }

  /// Show error dialog with custom message
  void _showErrorDialog(String message) {
    showCustomDialog(
      context: context,
      title: 'Error',
      content: message,
      buttonName: 'OK',
      onRetry: () => Navigator.of(context).pop(),
    );
  }

  /// Handle OK button press - test connection and proceed
  Future<void> _handleOkButton() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {
      final isConnected = await _testDatabaseConnection(context);

      if (isConnected) {
        await _handleSuccessfulConnection();
      } else {
        _handleFailedConnection();
      }
    } catch (e) {
      debugPrint('Error in OK button handler: $e');
      _showErrorDialog('Connection test failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: _buildDialog(size),
      ),
    );
  }

  /// Build main dialog container
  Widget _buildDialog(Size size) {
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            _buildContent(size),
          ],
        ),
      ),
    );
  }

  /// Build dialog header with title and close button
  Widget _buildHeader() {
    return AppBar(
      title: const Text(
        'Data Connection',
        style: TextStyle(color: Colors.black, fontSize: 12),
      ),
      toolbarHeight: 25,
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.close, size: 14, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  /// Build main content area with form
  Widget _buildContent(Size size) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildServerNameField(size),
                const SizedBox(height: 5),
                _buildIpAddressField(size),
                const SizedBox(height: 5),
                _buildAuthenticationSection(size),
                const SizedBox(height: 5),
                _buildUsernameField(size),
                const SizedBox(height: 5),
                _buildPasswordField(size),
                const SizedBox(height: 5),
                _buildDatabaseSection(),
                const SizedBox(height: 40),
                _buildDivider(size),
                const SizedBox(height: 5),
                _buildButtonRow(size),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build server name input field
  Widget _buildServerNameField(Size size) {
    return CommonTextInput(
      controller: serverController,
      label: 'Server name',
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter the server name';
        }
        return null;
      },
      height: size.height * _fieldHeightRatio,
    );
  }

  /// Build IP address input field
  Widget _buildIpAddressField(Size size) {
    return CommonTextInput(
      controller: ipAddressController,
      label: 'IP Address',
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter IP address';
        }
        // Basic IP format validation could be added here
        return null;
      },
      height: size.height * _fieldHeightRatio,
    );
  }

  /// Build authentication method section
  Widget _buildAuthenticationSection(Size size) {
    return Row(
      children: [
        const SizedBox(
          width: 100,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.0),
            child: Text(
              'Authentication',
              style: TextStyle(fontSize: 10.0, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        Expanded(
          child: Container(
            color: Colors.grey[300],
            height: size.height * 0.03,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: DropdownButton<String>(
              underline: Container(),
              value: _defaultAuthMethod,
              isExpanded: true,
              onChanged: (String? newValue) {
                // Handle dropdown changes if needed
                // Currently only SQL Server authentication is supported
              },
              items: [_defaultAuthMethod].map<DropdownMenuItem<String>>((value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  /// Build username input field
  Widget _buildUsernameField(Size size) {
    return CommonTextInput(
      controller: userNameController,
      label: 'Username',
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter username';
        }
        return null;
      },
      height: size.height * _fieldHeightRatio,
    );
  }

  /// Build password input field
  Widget _buildPasswordField(Size size) {
    return CommonTextInput(
      controller: passwordController,
      label: 'Password',
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter password';
        }
        return null;
      },
      height: size.height * _fieldHeightRatio,
    );
  }

  /// Build database selection section
  Widget _buildDatabaseSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(4.0),
          child: Text(
            'Connect To a Database',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 10),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(4.0),
          ),
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Transform.scale(
                    scale: 0.8,
                    child: Radio<bool>(
                      value: true,
                      groupValue: true,
                      onChanged: (value) {
                        // Database name entry is the only option currently
                      },
                    ),
                  ),
                  const Text(
                    'Enter a database name',
                    style: TextStyle(fontSize: 10.0, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey),
                      ),
                      child: DropdownButton<String>(
                        value: _databaseName,
                        underline: Container(),
                        isExpanded: true,
                        items: [
                          DropdownMenuItem<String>(
                            value: _databaseName,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text(
                                _databaseName,
                                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _databaseName = value;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Build divider line
  Widget _buildDivider(Size size) {
    return SizedBox(
      width: size.width * (_dialogWidthRatio - 0.019), // Adjust for padding
      child: const Divider(
        color: Colors.black,
        thickness: 1.0,
      ),
    );
  }

  /// Build button row with actions
  Widget _buildButtonRow(Size size) {
    return Row(
      children: [
        CommonButton(
          onPressed: () async {
            if (!_formKey.currentState!.validate()) {
              return;
            }

            try {
              final isConnected = await _testDatabaseConnection(context);
              final message = isConnected
                  ? 'Connection successful!'
                  : 'Connection failed. Please check your settings.';

              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(message)),
                );
              }
            } catch (e) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Test failed: $e')),
                );
              }
            }
          },
          text: 'Test Connection',
          buttonColor: Colors.grey.shade300,
          borderColor: Colors.grey,
          height: size.height * _buttonHeightRatio,
          width: size.width * _buttonWidthRatio,
        ),
        const Spacer(),
        CommonButton(
          onPressed: _handleOkButton,
          text: 'OK',
          buttonColor: Colors.grey.shade300,
          borderColor: Colors.grey,
          height: size.height * _buttonHeightRatio,
          width: size.width * _buttonWidthRatio,
        ),
        CommonButton(
          onPressed: () => Navigator.of(context).pop(),
          text: 'Close',
          buttonColor: Colors.grey.shade300,
          borderColor: Colors.grey,
          height: size.height * _buttonHeightRatio,
          width: size.width * _buttonWidthRatio,
        ),
      ],
    );
  }
}
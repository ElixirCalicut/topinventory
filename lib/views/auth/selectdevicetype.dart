import 'package:flutter/material.dart';
import 'package:topinv/views/auth/databasesettings.dart';

class SelectDeviceTypeScreen extends StatefulWidget {
  const SelectDeviceTypeScreen({super.key});

  @override
  State<SelectDeviceTypeScreen> createState() => _SelectDeviceTypeScreenState();
}

class _SelectDeviceTypeScreenState extends State<SelectDeviceTypeScreen> {
  String _deviceType = 'StandAlone';

  static const _kDialogHeight = 0.45;
  static const _kDialogWidth = 0.28;
  static const _kHeaderHeight = 0.06;
  static const _kButtonHeight = 0.055;
  static const _kBorderRadius = 12.0;
  static const _kContentPadding = 24.0;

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

  Widget _buildDialog(Size size) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        height: size.height * _kDialogHeight,
        width: size.width * _kDialogWidth,
        decoration: _buildDialogDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(size),
            _buildContent(size),
          ],
        ),
      ),
    );
  }

  BoxDecoration _buildDialogDecoration() {
    return BoxDecoration(
      color: Colors.grey[100],
      borderRadius: BorderRadius.circular(_kBorderRadius),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }

  Widget _buildHeader(Size size) {
    return Container(
      height: size.height * _kHeaderHeight,
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(_kBorderRadius),
          topRight: Radius.circular(_kBorderRadius),
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          const Icon(Icons.devices, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          const Text(
            'Select Device Type',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.close, size: 18, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
            splashRadius: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildContent(Size size) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(_kContentPadding),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildDeviceSelection(),
            const Spacer(),
            _buildContinueButton(size),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildDeviceSelection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          _buildDeviceOption(
            value: 'StandAlone',
            label: 'Stand Alone',
            icon: Icons.computer,
          ),
          const SizedBox(height: 8),
          _buildDeviceOption(
            value: 'MultipleDevice',
            label: 'Multiple Devices',
            icon: Icons.devices_other,
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceOption({
    required String value,
    required String label,
    required IconData icon,
  }) {
    return InkWell(
      onTap: () => _updateDeviceType(value),
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Transform.scale(
              scale: 0.9,
              child: Radio<String>(
                value: value,
                groupValue: _deviceType,
                onChanged: (value) => _updateDeviceType(value!),
                activeColor: Colors.grey[700],
              ),
            ),
            const SizedBox(width: 8),
            Icon(icon, size: 16, color: Colors.grey[600]),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton(Size size) {
    return SizedBox(
      width: double.infinity,
      height: size.height * _kButtonHeight,
      child: ElevatedButton(
        onPressed: _handleContinue,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[700],
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text(
          'Continue',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _updateDeviceType(String value) {
    setState(() {
      _deviceType = value;
    });
  }

  void _handleContinue() {
    // TODO: Implement device type saving
    // await _saveDeviceType(_deviceType);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DatabaseSettingsScreen(),
      ),
    );
  }
}
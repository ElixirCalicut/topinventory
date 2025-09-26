import 'dart:io';
import 'package:flutter/material.dart';
import 'package:topinv/views/auth/selectdevicetype.dart';

class OnlineActivationScreen extends StatefulWidget {
  final String uniqueIdentifier;
  const OnlineActivationScreen({required this.uniqueIdentifier, super.key});

  @override
  State<OnlineActivationScreen> createState() => _OnlineActivationScreenState();
}

class _OnlineActivationScreenState extends State<OnlineActivationScreen> {
  // Constants
  static const Color _primaryColor = Color(0xFF812626);
  static const double _fieldHeight = 0.028;
  static const double _buttonHeight = 0.035;
  static const EdgeInsets _fieldPadding = EdgeInsets.all(4.0);
  static const TextStyle _labelStyle = TextStyle(fontSize: 11, fontWeight: FontWeight.w500);
  static const TextStyle _fieldStyle = TextStyle(fontSize: 12, fontWeight: FontWeight.w500);

  // Form key
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // State variables
  String _systemType = '';
  String _licenseType = '';
  final ValueNotifier<bool> _isSystemTypeDropdownOpen = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _isLicenseTypeDropdownOpen = ValueNotifier<bool>(false);

  // Lists
  final List<String> _licenseTypeList = ['Demo/Trial(1 Month)', 'License for 1 year'];
  final List<String> _systemTypeList = ['Main Computer', 'Client System', 'Android TAB', 'Windows'];

  // Controllers
  late final Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _setDefaultValues();
  }

  void _initializeControllers() {
    _controllers = {
      'purpose': TextEditingController(),
      'machineCode': TextEditingController(),
      'project': TextEditingController(),
      'customerName': TextEditingController(),
      'contactNo': TextEditingController(),
      'email': TextEditingController(),
      'country': TextEditingController(),
      'address': TextEditingController(),
      'salePrice': TextEditingController(),
      'days': TextEditingController(),
      'startDate': TextEditingController(),
      'expiryOn': TextEditingController(),
      'remarks': TextEditingController(),
    };
  }

  void _setDefaultValues() {
    _controllers['project']!.text = 'Restaurant Management System';
    _controllers['purpose']!.text = 'New Installation';
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _isSystemTypeDropdownOpen.dispose();
    _isLicenseTypeDropdownOpen.dispose();
    super.dispose();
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

  Widget _buildDialog(Size size) {
    final dialogHeight = Platform.isWindows ? size.height * 0.9 : size.height * 0.95;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        height: dialogHeight,
        width: size.width * 0.45,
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
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(),
                _buildTabSection(),
                _buildFormContent(size),
                _buildFooter(size),
              ],
            ),
            ..._buildDropdownOverlays(size),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return AppBar(
      title: const Text('Online Product Activation', style: TextStyle(color: Colors.black, fontSize: 12)),
      toolbarHeight: 25,
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.close, size: 14, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  Widget _buildTabSection() {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0),
          child: Container(
            width: 80,
            height: 35,
            decoration: const BoxDecoration(
              color: Colors.white60,
              border: Border(
                top: BorderSide(color: Colors.black12),
                left: BorderSide(color: Colors.black12),
                right: BorderSide(color: Colors.black12),
              ),
            ),
            child: TextButton(
              onPressed: () {},
              child: const Text('Activation', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormContent(Size size) {
    final contentHeight = Platform.isWindows ? size.height * 0.7 : size.height * 0.78;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 8.0),
        child: Container(
          height: contentHeight,
          width: size.width * 0.441,
          decoration: BoxDecoration(
            color: Colors.white10,
            border: Border.all(color: Colors.black12),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildFormHeader(size),
                Expanded(child: _buildFormFields(size)),
                _buildActivateButton(size),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormHeader(Size size) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 4, top: 4.0, bottom: 16),
      child: Container(
        color: _primaryColor,
        height: size.height * 0.06,
        child: Row(
          children: [
            const Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 8.0),
                child: Text('Activation Details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ),
            _buildHeaderButton('Back', () => Navigator.of(context).pop()),
            const SizedBox(width: 8),
            _buildHeaderButton('Activation History', () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderButton(String text, VoidCallback onPressed) {
    return Container(
      width: text == 'Back' ? 100 : 110,
      height: Platform.isWindows ? 35 : 40,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(6.0),
      ),
      child: TextButton(
        onPressed: onPressed,
        child: Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black)),
      ),
    );
  }

  Widget _buildFormFields(Size size) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildTextField('Purpose:', 'purpose'),
          _buildTextField('Machine Code:', 'machineCode'),
          _buildTextField('Product:', 'project'),
          _buildTextFormField('Customer Name:', 'customerName', isRequired: true),
          _buildTextFormField('Contact No.:', 'contactNo', isRequired: true),
          _buildTextFormField('Email:', 'email', isRequired: true),
          _buildTextFormField('Country:', 'country', isRequired: true),
          _buildTextFormField('Address:', 'address', isRequired: true),
          _buildRowWithDropdownAndField('System Type:', _buildSystemTypeDropdown(), 'Sale Price:', 'salePrice'),
          _buildRowWithDropdownAndField('License Type:', _buildLicenseTypeDropdown(), 'Days:', 'days'),
          _buildDoubleTextField('Start Date:', 'startDate', 'Expires On:', 'expiryOn'),
          _buildTextField('Remarks:', 'remarks'),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, String controllerKey) {
    return Padding(
      padding: _fieldPadding,
      child: Row(
        children: [
          _buildLabel(label),
          Expanded(child: _buildTextFieldContainer(_controllers[controllerKey]!)),
        ],
      ),
    );
  }

  Widget _buildTextFormField(String label, String controllerKey, {bool isRequired = false}) {
    return Padding(
      padding: _fieldPadding,
      child: Row(
        children: [
          _buildLabel(label),
          Expanded(child: _buildTextFormFieldContainer(_controllers[controllerKey]!, isRequired)),
        ],
      ),
    );
  }

  Widget _buildDoubleTextField(String label1, String key1, String label2, String key2) {
    return Padding(
      padding: _fieldPadding,
      child: Row(
        children: [
          _buildLabel(label1),
          Expanded(child: _buildTextFieldContainer(_controllers[key1]!)),
          const Spacer(),
          _buildLabel(label2),
          Expanded(child: _buildTextFieldContainer(_controllers[key2]!)),
        ],
      ),
    );
  }

  Widget _buildRowWithDropdownAndField(String label1, Widget dropdown, String label2, String key2) {
    return Padding(
      padding: _fieldPadding,
      child: Row(
        children: [
          _buildLabel(label1),
          dropdown,
          const Spacer(),
          _buildLabel(label2),
          Expanded(child: _buildTextFieldContainer(_controllers[key2]!)),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0),
      child: SizedBox(
        width: 120,
        child: Text(text, style: _labelStyle),
      ),
    );
  }

  Widget _buildTextFieldContainer(TextEditingController controller) {
    return Container(
      height: MediaQuery.sizeOf(context).height * _fieldHeight,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, bottom: 2),
        child: TextField(
          controller: controller,
          style: _fieldStyle,
          decoration: const InputDecoration(
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormFieldContainer(TextEditingController controller, bool isRequired) {
    return Container(
      height: MediaQuery.sizeOf(context).height * _fieldHeight,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, bottom: 2),
        child: TextFormField(
          controller: controller,
          style: _fieldStyle,
          decoration: const InputDecoration(
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorStyle: TextStyle(height: 0),
          ),
          validator: isRequired ? (value) => (value == null || value.isEmpty) ? '' : null : null,
        ),
      ),
    );
  }

  Widget _buildSystemTypeDropdown() {
    return ValueListenableBuilder<bool>(
      valueListenable: _isSystemTypeDropdownOpen,
      builder: (context, isOpen, child) {
        return GestureDetector(
          onTap: () => _toggleDropdown(_isSystemTypeDropdownOpen, _isLicenseTypeDropdownOpen),
          child: Container(
            height: 28,
            width: 200,
            decoration: BoxDecoration(
              color: isOpen ? Colors.grey : Colors.grey.shade300,
              border: Border.all(color: Colors.grey.shade500),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      _systemType.toUpperCase(),
                      style: TextStyle(
                        color: isOpen ? Colors.white : Colors.black,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLicenseTypeDropdown() {
    return ValueListenableBuilder<bool>(
      valueListenable: _isLicenseTypeDropdownOpen,
      builder: (context, isOpen, child) {
        return GestureDetector(
          onTap: () => _toggleDropdown(_isLicenseTypeDropdownOpen, _isSystemTypeDropdownOpen),
          child: Container(
            height: 28,
            width: 200,
            decoration: BoxDecoration(
              color: isOpen ? Colors.grey : Colors.grey.shade300,
              border: Border.all(color: Colors.grey.shade500),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      _licenseType.toUpperCase(),
                      style: TextStyle(
                        color: isOpen ? Colors.white : Colors.black,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        );
      },
    );
  }

  void _toggleDropdown(ValueNotifier<bool> target, ValueNotifier<bool> other) {
    target.value = !target.value;
    other.value = false;
  }

  List<Widget> _buildDropdownOverlays(Size size) {
    return [
      _buildDropdownOverlay(
        _isSystemTypeDropdownOpen,
        _systemTypeList,
            (value) => setState(() => _systemType = value),
        _systemType,
        size.height * 0.428,
        size.width * 0.06,
      ),
      _buildDropdownOverlay(
        _isLicenseTypeDropdownOpen,
        _licenseTypeList,
            (value) => setState(() => _licenseType = value),
        _licenseType,
        size.height * 0.46,
        size.width * 0.061,
      ),
    ];
  }

  Widget _buildDropdownOverlay(
      ValueNotifier<bool> notifier,
      List<String> items,
      Function(String) onTap,
      String selectedValue,
      double top,
      double left,
      ) {
    return Positioned(
      top: top,
      left: left,
      child: ValueListenableBuilder<bool>(
        valueListenable: notifier,
        builder: (context, isOpen, child) {
          if (!isOpen) return const SizedBox.shrink();

          return Container(
            width: 200,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade500),
            ),
            child: Column(
              children: items.map((value) {
                final isSelected = selectedValue == value;
                return InkWell(
                  onTap: () {
                    onTap(value);
                    notifier.value = false;
                  },
                  child: Container(
                    width: 200,
                    color: isSelected ? Colors.blue : Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                    child: Text(
                      value.toUpperCase(),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActivateButton(Size size) {
    return Padding(
      padding: const EdgeInsets.only(left: 100, top: 20, right: 4),
      child: Center(
        child: Container(
          width: 200,
          height: Platform.isWindows ? size.height * _buttonHeight : size.height * 0.04,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
          child: TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SelectDeviceTypeScreen()),
              );
            },
            child: const Text('Activate', style: TextStyle(color: Colors.black, fontSize: 12)),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(Size size) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 4, top: 4.0, bottom: 16),
      child: Row(
        children: [
          const Spacer(),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            width: 80,
            height: Platform.isWindows ? size.height * _buttonHeight : size.height * 0.04,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black12),
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black)),
            ),
          ),
        ],
      ),
    );
  }
}
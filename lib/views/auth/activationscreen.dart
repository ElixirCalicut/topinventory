import 'dart:io';
import 'package:flutter/material.dart';
import 'package:topinv/views/auth/onlineactivation.dart';

class ActivationScreen extends StatefulWidget {
  const ActivationScreen({super.key});

  @override
  State<ActivationScreen> createState() => _ActivationScreenState();
}

class _ActivationScreenState extends State<ActivationScreen> {
  final _machineCodeController = TextEditingController();
  final _activationKeyController = TextEditingController();
  final _extraFieldController   = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isWindows    = Platform.isWindows;
    final screenSize   = MediaQuery.sizeOf(context);
    final screenHeight = screenSize.height;
    final screenWidth  = screenSize.width;

    return Center(
      child: Dialog(
        child: Container(
          height: isWindows ? screenHeight * 0.5 : screenHeight * 0.55,
          width : screenWidth  * 0.36,
          color : Colors.grey[200],
          child : Column(
            children: [
              _buildAppBar(context, screenHeight),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    _buildLabelWithButton(
                      label: 'Machine Code',
                      buttonText: 'Copy Machine Code',
                      onPressed: () {},
                      screenHeight: screenHeight,
                      screenWidth : screenWidth,
                    ),
                    _buildTextField(_machineCodeController, 30),

                    _buildLabelWithButton(
                      label: 'Activation Key',
                      buttonText: 'Paste Activation Key',
                      onPressed: () {},
                      screenHeight: screenHeight,
                      screenWidth : screenWidth,
                    ),
                    _buildTextField(_activationKeyController, screenHeight * 0.18),
                    _buildTextField(_extraFieldController,   screenHeight * 0.05),

                    SizedBox(height: isWindows ? screenHeight * 0.005 : screenHeight * 0.01),

                    Row(
                      children: [
                        _buildActionButton(
                          text: 'Online Activation',
                          width: screenWidth * 0.1,
                          screenHeight: screenHeight,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const OnlineActivationScreen(uniqueIdentifier: ''),
                              ),
                            );
                          },
                        ),
                        const Spacer(),
                        _buildActionButton(
                          text: 'Activate',
                          width: screenWidth * 0.07,
                          screenHeight: screenHeight,
                          onPressed: () {},
                        ),
                        _buildActionButton(
                          text: 'Close',
                          width: screenWidth * 0.07,
                          screenHeight: screenHeight,
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, double screenHeight) {
    return AppBar(
      title: const Text('Activate', style: TextStyle(color: Colors.black, fontSize: 12)),
      toolbarHeight: screenHeight * 0.03,
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.close, size: 14, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  Widget _buildLabelWithButton({
    required String label,
    required String buttonText,
    required VoidCallback onPressed,
    required double screenHeight,
    required double screenWidth,
  }) {
    final buttonHeight = Platform.isWindows ? screenHeight * 0.035 : screenHeight * 0.04;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
            ),
          ),
          _borderedButton(
            width: screenWidth * 0.1,
            height: buttonHeight,
            text: buttonText,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, double height) {
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12, width: 1),
      ),
      child: TextField(
        controller: controller,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 8),
        ),
        style: const TextStyle(fontSize: 12, color: Colors.black),
        maxLines: height > 40 ? null : 1,
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required double width,
    required double screenHeight,
    required VoidCallback onPressed,
  }) {
    final buttonHeight = Platform.isWindows ? screenHeight * 0.035 : screenHeight * 0.04;
    return _borderedButton(
      width: width,
      height: buttonHeight,
      text: text,
      onPressed: onPressed,
    );
  }

  Widget _borderedButton({
    required double width,
    required double height,
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: width,
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white60,
        border: Border.all(color: Colors.black12, width: 1),
      ),
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black),
        ),
      ),
    );
  }
}

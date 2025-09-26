import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:topinv/views/auth/activationscreen.dart';
import 'package:window_manager/window_manager.dart';

/// Entry point of the Flutter application.
Future<void> main() async {
  // Ensure Flutter engine and plugin services are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Set device orientation to landscape only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  // Optional: Enable full screen on Windows
  // (Uncomment if you need the app to run fullscreen on Windows desktop)
  /*
  if (Platform.isWindows) {
    await windowManager.ensureInitialized();
    await windowManager.setFullScreen(true);
  }
  */

  runApp(const MyApp());
}

/// Root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// Checks whether the configuration file `systemconfig.pak` exists.
  /// Returns `true` if the file is present, otherwise `false`.
  Future<bool> _checkFileExists() async {
    bool fileExists;

    if (Platform.isWindows) {
      // For Windows: Check in current working directory
      final file = File('systemconfig.pak');
      fileExists = file.existsSync();
    } else {
      // For Android/iOS: Check in external storage directory
      final directory = await getExternalStorageDirectory();
      final file = File('${directory?.path}/systemconfig.pak');
      fileExists = file.existsSync();
    }

    return fileExists; // true => file exists, false => file not found
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: ActivationScreen(),
    );
  }
}

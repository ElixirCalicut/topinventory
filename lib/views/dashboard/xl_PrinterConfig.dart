import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:path_provider/path_provider.dart';
import 'package:topinv/views/core/db/databaseconfig.dart';

/// Handles printer and database configuration settings.
/// Stores configuration in a JSON file (`systemconfig.pak`) and supports
/// secure AES-GCM password encryption.
class xl_Printerconfig {
  /// Absolute path to configuration file
  late String filePath;

  /// Loaded configuration data as a Map
  Map<String, dynamic>? configData;
  xl_Printerconfig() {
    initialize();
  }

  /// Initialize configuration: ensure file exists and load its data
  Future<xl_Printerconfig> initialize() async {
    await _initializeConfigData();
    return this;
  }

  /// Return external storage directory (mobile) or application directory
  Future<Directory?> getDirectory() async {
    return await getExternalStorageDirectory();
  }

  /// Create default configuration and write to file if it does not exist.
  Future<void> _initializeConfigData() async {
    try {
      // Determine file path depending on platform
      if (Platform.isWindows) {
        filePath = 'systemconfig.pak';
      } else {
        final directory = await getDirectory();
        filePath = '${directory?.path}/systemconfig.pak';
      }

      await _ensureConfigFileExists();

      final content = await File(filePath).readAsString();
      configData = jsonDecode(content);
    } catch (e) {
      // If something goes wrong, start with default config
      configData = jsonDecode(_defaultConfig());
    }
  }

  /// Ensure that configuration file exists, otherwise create with default data
  Future<void> _ensureConfigFileExists() async {
    final file = File(filePath);
    if (!await file.exists()) {
      await file.writeAsString(_defaultConfig());
    }
  }

  /// Default configuration values in JSON format
  String _defaultConfig() {
    final config = {
      'wt_POSdevice': 'True',
      'wt_port': 'COM3',
      'wt_weightcodelen': '7',
      'wt_weightprefix': '1',
      'wt_weightpricelen': '6',
      'wt_weightstatus': 'False',
      'wt_KitchenPrinter': '',
      'wt_InvoicePrinter': '',
      'wt_JuicePrinter': '',
      'wt_PrinterKitchen': {
        'type': '',
        'details': {
          'address': '',
          'ip': '',
          'port': '',
          'vendor_id': '',
          'product_id': '',
          'path': ''
        }
      },
      'wt_PrinterInvoice': {
        'type': '',
        'details': {
          'address': '',
          'ip': '',
          'port': '9100',
          'vendor_id': '',
          'product_id': '',
          'path': ''
        }
      },
      'wt_PrinterJuice': {
        'type': 'usb',
        'details': {
          'address': '',
          'ip': '',
          'port': '',
          'vendor_id': '',
          'product_id': '',
          'path': ''
        }
      },
      'wt_AllowKitchenPrintOnInvoice': 'NO',
      'wt_AllowPrintOnInvoice': 'YES',
      'wt_AllowPrintOnJuice': 'NO',
      'wt_DisplayPanel': 'POSINVOICE',
      'wt_DeviceType': 'StandAlone',
      'wt_DBName': 'ERPDB1',
      'wt_IPAddress': '',
      'wt_Username': '',
      'wt_Password': '',
      'wt_ServerName': '',
      'wt_key': '',
      'wt_iv': ''
    };
    return jsonEncode(config);
  }

  /// Update printer configuration and save to file
  Future<void> updateSettings({
    required String printerKot,
    required String printerInvoice,
    required String printerJuice,
    required Map<String, dynamic> kot,
    required Map<String, dynamic> invoice,
    required Map<String, dynamic> juice,
    String kotDirect = 'NO',
    String invoiceDirect = 'NO',
    String juiceDirect = 'NO',
  }) async {
    if (configData == null) return;

    configData?["wt_KitchenPrinter"] = printerKot;
    configData?["wt_JuicePrinter"] = printerJuice;
    configData?["wt_InvoicePrinter"] = printerInvoice;
    configData?["wt_AllowKitchenPrintOnInvoice"] = kotDirect;
    configData?["wt_AllowPrintOnInvoice"] = invoiceDirect;
    configData?["wt_AllowPrintOnJuice"] = juiceDirect;
    configData?["wt_PrinterKitchen"] = kot;
    configData?["wt_PrinterJuice"] = juice;
    configData?["wt_PrinterInvoice"] = invoice;

    await File(filePath).writeAsString(jsonEncode(configData));
  }

  /// Retrieve printer details
  Map<String, dynamic>? getPrinterInvoiceDetails() => configData?["wt_PrinterInvoice"];
  Map<String, dynamic>? getPrinterKOTDetails() => configData?["wt_PrinterKitchen"];
  Map<String, dynamic>? getPrinterJuiceDetails() => configData?["wt_PrinterJuice"];

  /// Retrieve printer names and print permissions
  String getInvoicePrinter() => configData?["wt_InvoicePrinter"] ?? '';
  String allowInvoicePrinter() => configData?["wt_AllowPrintOnInvoice"] ?? '';
  String getKOTPrinter() => configData?["wt_KitchenPrinter"] ?? '';
  String allowKOTPrinter() => configData?["wt_AllowKitchenPrintOnInvoice"] ?? '';
  String getJuicePrinter() => configData?["wt_JuicePrinter"] ?? '';
  String allowJuicePrinter() => configData?["wt_AllowPrintOnJuice"] ?? '';

  /// Encrypt a password using AES-GCM (AES-256) with random key & nonce.
  Future<Map<String, String>> encryptPassword(String password) async {
    final algorithm = AesGcm.with256bits();
    final secretKey = await algorithm.newSecretKey();
    final nonce = algorithm.newNonce();

    final secretBox = await algorithm.encrypt(
      utf8.encode(password),
      secretKey: secretKey,
      nonce: nonce,
    );

    final keyBytes = await secretKey.extractBytes();
    return {
      'cipherText': base64Encode(secretBox.cipherText),
      'mac': base64Encode(secretBox.mac.bytes),
      'key': base64Encode(keyBytes),
      'nonce': base64Encode(nonce),
    };
  }

  /// Decrypt a password back to plain text
  Future<String> decryptPassword(Map<String, String> data) async {
    final algorithm = AesGcm.with256bits();
    final key = SecretKey(base64Decode(data['key']!));
    final nonce = base64Decode(data['nonce']!);
    final cipherText = base64Decode(data['cipherText']!);
    final mac = Mac(base64Decode(data['mac']!));

    final secretBox = SecretBox(cipherText, nonce: nonce, mac: mac);
    final clearBytes = await algorithm.decrypt(secretBox, secretKey: key);

    return utf8.decode(clearBytes);
  }

  /// Store database connection details with encrypted password
  Future<void> storeDatabaseConfigDetails({
    required String serverName,
    required String databaseName,
    required String userName,
    required String password,
    required String ipAddress,
  }) async {
    final encrypted = await encryptPassword(password);

    configData?["wt_ServerName"] = serverName;
    configData?["wt_DBName"] = databaseName;
    configData?["wt_Username"] = userName;
    configData?["wt_Password_cipherText"] = encrypted['cipherText']!;
    configData?["wt_Password_mac"] = encrypted['mac']!;
    configData?["wt_Password_key"] = encrypted['key']!;
    configData?["wt_Password_nonce"] = encrypted['nonce']!;
    configData?["wt_IPAddress"] = ipAddress;

    await File(filePath).writeAsString(jsonEncode(configData));
  }

  /// Load configuration from file
  Future<void> loadConfig() async {
    final file = File(filePath);
    if (await file.exists()) {
      final contents = await file.readAsString();
      configData = Map<String, dynamic>.from(jsonDecode(contents));
    } else {
      configData = jsonDecode(_defaultConfig());
    }
  }

  /// Retrieve database configuration and decrypt password
  Future<void> getDatabaseConfigDetails() async {
    if (configData == null || configData!.isEmpty) {
      print("Config not loaded yet");
      return;
    }

    final username = configData!["wt_Username"];
    if (username != null && username.isNotEmpty) {
      final encryptedMap = {
        'cipherText': configData!["wt_Password_cipherText"].toString() ?? '',
        'mac': configData!["wt_Password_mac"].toString() ?? '',
        'key': configData!["wt_Password_key"].toString() ?? '',
        'nonce': configData!["wt_Password_nonce"].toString() ?? '',
      };

      final decryptedPassword = await decryptPassword(encryptedMap);

      DatabaseConfig.server = configData!["wt_ServerName"] ?? "";
      DatabaseConfig.databaseName = configData!["wt_DBName"] ?? "";
      DatabaseConfig.username = username;
      DatabaseConfig.password = decryptedPassword;
      DatabaseConfig.ipAddress = configData!["wt_IPAddress"] ?? "";
    }
  }

  /// Get or set device type in DatabaseConfig
  void getDeviceType() {
    DatabaseConfig.deviceType = configData?["wt_DeviceType"];
  }

  Future<void> setDeviceType(String deviceType) async {
    configData?["wt_DeviceType"] = deviceType;
    await File(filePath).writeAsString(jsonEncode(configData));
    DatabaseConfig.deviceType = deviceType;
  }

  /// Generate random bytes of given [length]
  Uint8List generateRandomBytes(int length) {
    final random = Random.secure();
    final values = List<int>.generate(length, (_) => random.nextInt(256));
    return Uint8List.fromList(values);
  }
}

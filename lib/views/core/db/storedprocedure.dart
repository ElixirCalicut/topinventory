import 'dart:io';
import 'package:flutter/material.dart';
import 'package:mssql_connection/mssql_connection.dart';
import 'package:topinv/views/auth/loginscreen.dart';
import 'package:topinv/views/core/db/databaseconfig.dart';
import 'package:topinv/views/dashboard/backoffice.dart';

/// Handles SQL-Server connection and stored-procedure execution.
/// UI dialogs are triggered from small helper methods.
class DatabaseService {
  final _sql = MssqlConnection.getInstance();
  bool isConnected = false;

  Future<bool> connect(BuildContext ctx) async {
    try {
      final String ip = DatabaseConfig.ipAddress ?? '127.0.0.1';
      final String database = DatabaseConfig.databaseName ?? '';
      final String user = DatabaseConfig.username ?? '';
      final String pass = DatabaseConfig.password ?? '';

      // Always use 1433 unless you really need a custom port
      await _sql.connect(
        ip: ip,
        port: '1433',
        databaseName: database,
        username: user,
        password: pass,
        timeoutInSeconds: 15,
      );

      isConnected = true;
      return true;
    } catch (e) {
      isConnected = false;
      _showErrorDialog(ctx, e.toString());
      return false;
    }
  }

  Future<void> disconnect() async {
    try {
      // if your driver supports close:
      // await _sql.close();
    } catch (_) {}
    isConnected = false;
  }

  // ---------------------------------------------------------------------------
  // Generic CRUD calls
  // ---------------------------------------------------------------------------

  /// Insert a record and return the newly generated identity value.
  Future<String> create(
      String table,
      Map<String, dynamic> values,
      ) async {
    // 1️⃣ Map each column to a safe parameter name
    final safe = <String, String>{};
    int i = 0;
    for (final col in values.keys) {
      safe[col] = 'p$i'; // becomes @p0, @p1 ...
      i++;
    }

    // 2️⃣ Build SQL parts
    final columns    = values.keys.map((c) => '[$c]').join(', ');
    final parameters = safe.values.map((p) => '@$p').join(', ');
    final paramDefs  = safe.values.map((p) => '@$p NVARCHAR(MAX)').join(', ');

    final paramBindings = safe.entries.map((e) {
      final val = _formatValue(values[e.key]);
      return '@${e.value} = $val';
    }).join(', ');

    // 3️⃣ Final query
    final query = '''
    DECLARE @sql NVARCHAR(MAX) =
      N'INSERT INTO $table ($columns) VALUES ($parameters);
        SELECT SCOPE_IDENTITY() AS LastInsertedID;';

    EXEC sp_executesql @sql,
      N'$paramDefs',
      $paramBindings;
  ''';

    return await _sql.getData(query);
  }

  /// Escape and quote Dart values for SQL
  String _formatValue(dynamic v) {
    if (v == null) return 'NULL';
    if (v is num) return v.toString();
    // escape single quotes inside strings
    final s = v.toString().replaceAll("'", "''");
    return "N'$s'";
  }


  String _paramSafeName(String name) =>
      name.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');

  /// Update rows with a simple where clause like "Id=@Id".
  Future<void> update(
      String table,
      Map<String, dynamic> values,
      String where,
      Map<String, dynamic> whereParams,
      ) async {

    // 1️⃣ Build SET clause and map to safe param names
    final setParts = <String>[];
    final safeValues = <String, dynamic>{};

    values.forEach((col, val) {
      final safe = _paramSafeName(col);      // e.g. "Group ID" → "Group_ID"
      setParts.add('[$col] = @$safe');       // [Group ID] = @Group_ID
      safeValues[safe] = val;
    });

    // 2️⃣ Also make sure whereParams keys are already safe
    final safeWhere = <String, dynamic>{};
    whereParams.forEach((k, v) => safeWhere[_paramSafeName(k)] = v);

    // 3️⃣ Parameter definitions
    final paramDefs = [
      ...safeValues.entries.map((e) =>
      '@${e.key} ${e.value is int ? 'INT' : 'NVARCHAR(MAX)'}'),
      ...safeWhere.entries.map((e) =>
      '@${e.key} ${e.value is int ? 'INT' : 'NVARCHAR(MAX)'}'),
    ].join(',');

    // 4️⃣ Merge all params
    final allParams = {...safeValues, ...safeWhere};

    // 5️⃣ Final query
    final query = '''
    DECLARE @sql NVARCHAR(MAX) =
      N'UPDATE ' + QUOTENAME('${table.replaceAll("'", "''")}') +
      N' SET ${setParts.join(', ')} WHERE $where';

    EXEC sp_executesql @sql,
      N'$paramDefs',
      ${_paramBindings(allParams)};
  ''';

    await _sql.writeData(query);
  }



  Future<void> delete(
      String table,
      String where,
      Map<String, dynamic> whereParams,
      ) async {
    // Build the parameter definitions based on the actual Dart type
    final paramDefs = whereParams.entries.map((e) {
      final value = e.value;
      final sqlType = (value is int) ? 'INT' : 'NVARCHAR(MAX)';
      return '@${e.key} $sqlType';
    }).join(',');

    final query = '''
    DECLARE @sql NVARCHAR(MAX) =
      N'DELETE FROM ' + QUOTENAME('${table.replaceAll("'", "''")}') +
      N' WHERE $where';

    EXEC sp_executesql @sql,
      N'$paramDefs',
      ${_paramBindings(whereParams)};
  ''';

    await _sql.writeData(query);
  }


  Future<String> listAll(String table) =>
      _sql.getData('SELECT * FROM [$table]');

  Future<String> getSingle(
      String table, String where, Map<String, dynamic> params) {

    final paramDefs = params.keys.map((c) => '@$c NVARCHAR(MAX)').join(',');
    final bindings  = _paramBindings(params);

    final query = '''
    DECLARE @sql NVARCHAR(MAX) =
      N'SELECT * FROM [${table}] WHERE $where';

    EXEC sp_executesql
      @sql,
      N'$paramDefs',
      $bindings;
  ''';

    return _sql.getData(query);
  }



  Future<String> search(
      String table, String where, Map<String, dynamic> params) =>
      getSingle(table, where, params);

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  String _paramBindings(Map<String, dynamic> map) =>
      map.entries.map((e) => '@${e.key} = N\'${e.value}\'').join(',');

  // ---------------------------------------------------------------------------
  // UI helpers – keep UI separate but small
  // ---------------------------------------------------------------------------

  void _showErrorDialog(BuildContext context, String msg) {
    showDialog(
      context: context,
      builder: (_) => _buildDialog(
        context,
        title: 'Connection Error',
        message: msg,
      ),
    );
  }

  void showSuccessDialog(BuildContext context, bool initial) {
    showDialog(
      context: context,
      builder: (_) => _buildDialog(
        context,
        title: 'Success!',
        message: 'Successfully connected to the database.',
        onOk: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              initial ? const LoginScreen() : const BackOfficeScreen(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDialog(BuildContext context,
      {required String title,
        required String message,
        VoidCallback? onOk}) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onOk?.call();
          },
          child: const Text('OK'),
        ),
      ],
    );
  }
}

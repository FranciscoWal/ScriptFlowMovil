import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _requestPermissions();
  runApp(const MyApp());
}

Future<void> _requestPermissions() async {
  final status = await Permission.storage.request();
  if (!status.isGranted) {
    // Puedes manejar la denegación de permisos aquí, si es necesario
  }
}

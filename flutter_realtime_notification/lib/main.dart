import 'package:flutter/material.dart';
import 'services/notification_service.dart';
import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  await NotificationService().requestNotificationPermission();
  runApp(const MyApp());
}

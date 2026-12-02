import 'package:flutter/material.dart';
import 'package:flutter_realtime_notification/core/services/notification_service.dart';
import 'package:flutter_realtime_notification/my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  await NotificationService().requestNotificationPermission();
  runApp(const MyApp());
}

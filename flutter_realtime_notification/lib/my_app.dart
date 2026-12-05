import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_realtime_notification/features/auth/pages/login_page.dart';
import 'package:flutter_realtime_notification/features/auth/state/session_provider.dart';
import 'package:flutter_realtime_notification/features/announcement/state/announcement_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SessionProvider()),
        ChangeNotifierProvider(create: (_) => AnnouncementProvider()),
      ],
      child: MaterialApp(
        title: 'Realtime Announcement',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.indigo,
        ),
        home: const LoginPage(),
      ),
    );
  }
}

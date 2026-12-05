import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_realtime_notification/core/models/user_role.dart';
import 'package:flutter_realtime_notification/features/announcement/pages/announcement_page.dart';
import 'package:flutter_realtime_notification/features/auth/state/session_provider.dart';
import 'package:flutter_realtime_notification/features/auth/widgets/name_field.dart';
import 'package:flutter_realtime_notification/features/auth/widgets/role_selector.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _nameController = TextEditingController();
  UserRole _role = UserRole.sender;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _goToAnnouncementPage() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama tidak boleh kosong')),
      );
      return;
    }

    context.read<SessionProvider>().login(userName: name, role: _role);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const AnnouncementPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Sederhana')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            NameField(controller: _nameController),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Pilih Mode:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            RoleSelector(
              value: _role,
              onChanged: (UserRole? value) {
                if (value == null) return;
                setState(() => _role = value);
              },
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _goToAnnouncementPage,
                child: const Text('Masuk'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

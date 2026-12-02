import 'package:flutter/material.dart';
import 'package:flutter_realtime_notification/core/models/user_role.dart';
import 'package:flutter_realtime_notification/features/announcement/pages/announcement_page.dart';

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

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AnnouncementPage(userName: name, role: _role),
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
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Anda',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Pilih Mode:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            RadioGroup<UserRole>(
              groupValue: _role,
              onChanged: (UserRole? value) {
                if (value == null) return;
                setState(() => _role = value);
              },
              child: const Column(
                children: [
                  RadioListTile<UserRole>(
                    title: Text('Sebagai Pengirim (Sender)'),
                    value: UserRole.sender,
                  ),
                  RadioListTile<UserRole>(
                    title: Text('Sebagai Penerima (Receiver)'),
                    value: UserRole.receiver,
                  ),
                ],
              ),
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

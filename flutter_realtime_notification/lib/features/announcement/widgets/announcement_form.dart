import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_realtime_notification/features/announcement/state/announcement_provider.dart';

class AnnouncementForm extends StatelessWidget {
  const AnnouncementForm({
    super.key,
    required this.controller,
    required this.onSend,
  });

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final isConnected = context.select<AnnouncementProvider, bool>((p) => p.isConnected);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Kirim Pengumuman:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Tulis pengumuman...',
              border: OutlineInputBorder(),
            ),
            minLines: 1,
            maxLines: 3,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isConnected ? onSend : null,
              icon: const Icon(Icons.send),
              label: const Text('Kirim Pengumuman'),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AnnouncementTile extends StatelessWidget {
  const AnnouncementTile({super.key, required this.item});

  final Map<String, dynamic> item;

  @override
  Widget build(BuildContext context) {
    final senderName = item['senderName'] ?? '';
    final message = item['message'] ?? '';
    final timestamp = item['timestamp'] ?? '';
    return ListTile(
      leading: const Icon(Icons.notifications),
      title: Text(message),
      subtitle: Text(
        'Dari: $senderName\n$timestamp',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

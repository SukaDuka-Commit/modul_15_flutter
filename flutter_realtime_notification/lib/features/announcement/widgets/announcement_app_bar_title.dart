import 'package:flutter/material.dart';

class AnnouncementAppBarTitle extends StatelessWidget {
  const AnnouncementAppBarTitle({
    super.key,
    required this.userName,
    required this.isSender,
  });

  final String userName;
  final bool isSender;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Pengumuman Realtime'),
        Text(
          'Anda: $userName (${isSender ? 'Pengirim' : 'Penerima'})',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

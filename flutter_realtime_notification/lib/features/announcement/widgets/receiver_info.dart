import 'package:flutter/material.dart';

class ReceiverInfo extends StatelessWidget {
  const ReceiverInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Text(
        'Mode Penerima: Anda akan menerima notifikasi ketika ada pengumuman baru.',
        style: TextStyle(fontStyle: FontStyle.italic),
      ),
    );
  }
}

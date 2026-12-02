import 'package:flutter/material.dart';

class HistoryHeader extends StatelessWidget {
  const HistoryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Riwayat Pengumuman:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

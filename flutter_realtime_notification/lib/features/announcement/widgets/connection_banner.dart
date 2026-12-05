import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_realtime_notification/features/announcement/state/announcement_provider.dart';

class ConnectionBanner extends StatelessWidget {
  const ConnectionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final isConnected = context.select<AnnouncementProvider, bool>((p) => p.isConnected);
    return Container(
      color: isConnected ? Colors.green.shade100 : Colors.red.shade100,
      padding: const EdgeInsets.all(8.0),
      width: double.infinity,
      child: Row(
        children: [
          Icon(
            isConnected ? Icons.check_circle : Icons.error,
            color: isConnected ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 8),
          Text(
            isConnected
                ? 'Terhubung ke server'
                : 'Tidak terhubung ke server',
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_realtime_notification/core/models/user_role.dart';
import 'package:flutter_realtime_notification/core/services/notification_service.dart';
import 'package:flutter_realtime_notification/core/services/socket_service.dart';

class AnnouncementPage extends StatefulWidget {
  final String userName;
  final UserRole role;

  const AnnouncementPage({
    super.key,
    required this.userName,
    required this.role,
  });

  @override
  State<AnnouncementPage> createState() => _AnnouncementPageState();
}

class _AnnouncementPageState extends State<AnnouncementPage> {
  final SocketService _socketService = SocketService();
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _announcements = [];

  bool _isConnected = false;
  static const String _serverUrl =
      'http://192.168.100.7:3000'; // sesuaikan IP Anda

  @override
  void initState() {
    super.initState();
    _connectSocket();
  }

  void _connectSocket() {
    setState(() => _isConnected = _socketService.isConnected);

    _socketService.connect(
      serverUrl: _serverUrl,
      onAnnouncementReceived: (data) async {
        setState(() {
          _announcements.insert(0, data);
        });

        final senderName = data['senderName'] ?? 'Unknown';
        final message = data['message'] ?? '';

        await NotificationService().showNotification(
          title: 'Pengumuman dari $senderName',
          body: message,
        );
      },
      onConnected: () {
        setState(() => _isConnected = true);
      },
      onDisconnected: () {
        setState(() => _isConnected = false);
      },
    );
  }

  void _sendAnnouncement() {
    final message = _messageController.text.trim();
    if (message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesan pengumuman tidak boleh kosong')),
      );
      return;
    }

    _socketService.sendAnnouncement(
      senderName: widget.userName,
      message: message,
    );

    setState(() {
      _announcements.insert(0, {
        'senderName': widget.userName,
        'message': message,
        'timestamp': DateTime.now().toIso8601String(),
      });
    });

    _messageController.clear();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSender = widget.role == UserRole.sender;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pengumuman Realtime'),
            Text(
              'Anda: ${widget.userName} (${isSender ? 'Pengirim' : 'Penerima'})',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            color: _isConnected ? Colors.green.shade100 : Colors.red.shade100,
            padding: const EdgeInsets.all(8.0),
            width: double.infinity,
            child: Row(
              children: [
                Icon(
                  _isConnected ? Icons.check_circle : Icons.error,
                  color: _isConnected ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 8),
                Text(
                  _isConnected
                      ? 'Terhubung ke server'
                      : 'Tidak terhubung ke server',
                ),
              ],
            ),
          ),
          if (isSender)
            Padding(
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
                    controller: _messageController,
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
                      onPressed: _isConnected ? _sendAnnouncement : null,
                      icon: const Icon(Icons.send),
                      label: const Text('Kirim Pengumuman'),
                    ),
                  ),
                ],
              ),
            )
          else
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Mode Penerima: Anda akan menerima notifikasi ketika ada pengumuman baru.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Riwayat Pengumuman:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: _announcements.isEmpty
                ? const Center(child: Text('Belum ada pengumuman.'))
                : ListView.builder(
                    itemCount: _announcements.length,
                    itemBuilder: (context, index) {
                      final item = _announcements[index];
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
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

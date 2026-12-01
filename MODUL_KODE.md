# MODUL_KODE.md — Kode Sumber Persis Modul 15

Sumber: Modul 15 – Realtime Websocket Flutter Notification (Fachrul Pralienka Bani Muhamad, S.ST., M.Kom.).

## Cara membaca file ini (untuk agent)

- Setiap file kode diawali baris header berformat `==================== path ====================`, diikuti satu blok kode.
- Salin isi blok kode PERSIS ke path yang tertulis di header. Jangan merapikan, memperbaiki, menambah komentar, atau mengganti nama apa pun.
- Path `server.js` berada di folder `flutter-realtime-server/`.
- Path berawalan `lib/` berada di dalam proyek `flutter_realtime_notification/`.
- Alamat server pada `lib/pages/announcement_page.dart` sengaja `http://10.0.143.104:3000` (nilai dari modul). Baru diganti pada langkah 10 praktikum.
- Enum `UserRole` berada di dalam `lib/pages/login_page.dart` (seperti modul). Tidak ada folder `lib/models/`.

Daftar file (7):

1. `server.js`
2. `lib/main.dart`
3. `lib/my_app.dart`
4. `lib/services/notification_service.dart`
5. `lib/services/socket_service.dart`
6. `lib/pages/login_page.dart`
7. `lib/pages/announcement_page.dart`

---

==================== server.js ====================

```js
const express = require('express');
const http = require('http');
const { Server } = require('socket.io');
const app = express();
const server = http.createServer(app);
const io = new Server(server, {
    cors: {
        origin: '*',
        methods: ['GET', 'POST'],
    },
});
const PORT = 3000;
const announcements = [];
io.on('connection', (socket) => {
    console.log('Client connected:', socket.id);

    // Kirim riwayat pengumuman awal
    socket.emit('announcement:history', announcements);

    // Terima event ketika ada pengumuman baru dari client
    socket.on('announcement:send', (data) => {
        console.log('New announcement from', data.senderName, ':', data.message);
        const announcement = {
            senderName: data.senderName,
            message: data.message,
            timestamp: data.timestamp,
        };
        announcements.push(announcement);

        // Broadcast ke semua client lain (kecuali pengirim)
        socket.broadcast.emit('announcement:received', announcement);

    });

    // Event ketika client terputus
    socket.on('disconnect', () => {
        console.log('Client disconnected:', socket.id);
    });
});

// Endpoint sederhana untuk cek server
app.get('/', (req, res) => {
    res.send('Realtime Announcement Server is running.');
});

// Jalankan server
server.listen(PORT, () => {
    console.log('Server listening on port', PORT);
});
```

==================== lib/main.dart ====================

```dart
import 'package:flutter/material.dart';
import 'services/notification_service.dart';
import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  await NotificationService().requestNotificationPermission();
  runApp(const MyApp());
}
```

==================== lib/my_app.dart ====================

```dart
import 'package:flutter/material.dart';
import 'pages/login_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Realtime Announcement',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const LoginPage(),
    );
  }
}
```

==================== lib/services/notification_service.dart ====================

```dart
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._internal();
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    _initialized = true;
  }

  Future<bool> requestNotificationPermission() async {
    final android = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    final granted = await android?.requestNotificationsPermission() ?? false;
    debugPrint('Notification permission granted: $granted');
    return granted;
  }

  Future<void> showNotification({
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'realtime_announcement_channel',
          'Realtime Announcement',
          channelDescription: 'Channel untuk notifikasi pengumuman realtime',
          importance: Importance.high,
          priority: Priority.high,
          playSound: true,
        );
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      platformChannelSpecifics,
    );
  }
}
```

==================== lib/services/socket_service.dart ====================

```dart
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'dart:developer';
import 'dart:ui';

typedef AnnouncementHandler = void Function(Map<String, dynamic> data);

class SocketService {
  SocketService._internal();
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;

  io.Socket? _socket;

  String? _serverUrl;

  AnnouncementHandler? _onAnnouncementReceived;
  VoidCallback? _onConnected;
  VoidCallback? _onDisconnected;

  bool get isConnected => _socket?.connected ?? false;

  void connect({
    required String serverUrl,
    required AnnouncementHandler onAnnouncementReceived,
    VoidCallback? onConnected,
    VoidCallback? onDisconnected,
  }) {
    connectIfNeeded(
      serverUrl: serverUrl,
      onAnnouncementReceived: onAnnouncementReceived,
      onConnected: onConnected,
      onDisconnected: onDisconnected,
    );
  }

  // Global atau session-scope.
  void connectIfNeeded({
    required String serverUrl,
    required AnnouncementHandler onAnnouncementReceived,
    VoidCallback? onConnected,
    VoidCallback? onDisconnected,
  }) {
    _serverUrl = serverUrl;
    _onAnnouncementReceived = onAnnouncementReceived;
    _onConnected = onConnected;
    _onDisconnected = onDisconnected;

    // Jika socket sudah ada dan connected:
    // - tidak membuat koneksi baru
    // - tapi panggil onConnected supaya UI halaman baru update
    if (_socket != null && _socket!.connected) {
      _onConnected?.call();
      return;
    }

    // Jika socket ada tapi tidak connected (state nyangkut), reset dulu.
    if (_socket != null) {
      try {
        _socket!.disconnect();
        _socket!.dispose();
      } catch (_) {}
      _socket = null;
    }

    _socket = io.io(
      serverUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .enableReconnection()
          .setReconnectionAttempts(100)
          .setReconnectionDelay(1000)
          .build(),
    );

    _bindCoreListeners();
    _bindBusinessListeners();

    _socket!.connect();
  }

  void _bindCoreListeners() {
    final s = _socket;
    if (s == null) return;

    s.off('connect');
    s.off('disconnect');
    s.off('connect_error');
    s.off('error');

    s.onConnect((_) {
      log('Socket connected: ${s.id}');
      _onConnected?.call();
    });

    s.onDisconnect((_) {
      log('Socket disconnected');
      _onDisconnected?.call();
    });

    s.onConnectError((data) {
      log('Connect error: $data');
      // Optional: anggap sebagai disconnected agar UI tidak "nyangkut hijau"
      _onDisconnected?.call();
    });

    s.onError((data) {
      log('Socket error: $data');
    });
  }

  void _bindBusinessListeners() {
    final s = _socket;
    if (s == null) return;

    s.off('announcement:received');

    s.on('announcement:received', (data) {
      if (data is Map) {
        _onAnnouncementReceived?.call(Map<String, dynamic>.from(data));
      }
    });
  }

  void sendAnnouncement({required String senderName, required String message}) {
    final s = _socket;
    if (s == null || !s.connected) {
      log('sendAnnouncement ignored: socket not connected');
      return;
    }

    final payload = {
      'senderName': senderName,
      'message': message,
      'timestamp': DateTime.now().toIso8601String(),
    };

    s.emit('announcement:send', payload);
  }

  void disconnect() {
    final s = _socket;
    if (s == null) return;

    try {
      s.disconnect();
      s.dispose();
    } catch (e) {
      log('disconnect error: $e');
    } finally {
      _socket = null;
    }
  }

  void reconnect() {
    if (_serverUrl == null || _onAnnouncementReceived == null) return;

    connectIfNeeded(
      serverUrl: _serverUrl!,
      onAnnouncementReceived: _onAnnouncementReceived!,
      onConnected: _onConnected,
      onDisconnected: _onDisconnected,
    );
  }
}
```

==================== lib/pages/login_page.dart ====================

```dart
import 'package:flutter/material.dart';
import 'announcement_page.dart';

enum UserRole { sender, receiver }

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
```

==================== lib/pages/announcement_page.dart ====================

```dart
import 'package:flutter/material.dart';
import 'package:flutter_realtime_notification/services/notification_service.dart';
import 'package:flutter_realtime_notification/services/socket_service.dart';
import 'login_page.dart';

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
      'http://10.0.143.104:3000'; // sesuaikan IP Anda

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
```

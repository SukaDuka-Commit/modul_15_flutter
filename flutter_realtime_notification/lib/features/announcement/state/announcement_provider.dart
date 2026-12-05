import 'package:flutter/foundation.dart';
import 'package:flutter_realtime_notification/core/config/app_config.dart';
import 'package:flutter_realtime_notification/core/services/notification_service.dart';
import 'package:flutter_realtime_notification/core/services/socket_service.dart';

class AnnouncementProvider extends ChangeNotifier {
  AnnouncementProvider({
    SocketService? socketService,
    NotificationService? notificationService,
  })  : _socket = socketService ?? SocketService(),
        _notifications = notificationService ?? NotificationService();

  final SocketService _socket;
  final NotificationService _notifications;

  final List<Map<String, dynamic>> _items = [];
  bool _isConnected = false;
  bool _disposed = false;

  List<Map<String, dynamic>> get items => List.unmodifiable(_items);
  bool get isConnected => _isConnected;

  void connect() {
    _isConnected = _socket.isConnected;
    _socket.connect(
      serverUrl: AppConfig.serverUrl,
      onAnnouncementReceived: _handleReceived,
      onHistoryReceived: _handleHistory,
      onConnected: () => _setConnected(true),
      onDisconnected: () => _setConnected(false),
    );
  }

  void send({required String senderName, required String message}) {
    _socket.sendAnnouncement(senderName: senderName, message: message);
    _items.insert(0, {
      'senderName': senderName,
      'message': message,
      'timestamp': DateTime.now().toIso8601String(),
    });
    _notify();
  }

  Future<void> _handleReceived(Map<String, dynamic> data) async {
    _items.insert(0, data);
    _notify();
    final senderName = data['senderName'] ?? 'Unknown';
    final message = data['message'] ?? '';
    await _notifications.showNotification(
      title: 'Pengumuman dari $senderName',
      body: '$message',
    );
  }

  void _handleHistory(List<Map<String, dynamic>> history) {
    _items
      ..clear()
      ..addAll(history.reversed);
    _notify();
  }

  void _setConnected(bool value) {
    if (_isConnected == value) return;
    _isConnected = value;
    _notify();
  }

  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

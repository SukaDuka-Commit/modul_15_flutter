import 'package:flutter/foundation.dart';
import 'package:flutter_realtime_notification/core/models/user_role.dart';

class SessionProvider extends ChangeNotifier {
  String _userName = '';
  UserRole _role = UserRole.sender;

  String get userName => _userName;
  UserRole get role => _role;
  bool get isSender => _role == UserRole.sender;

  void login({required String userName, required UserRole role}) {
    _userName = userName;
    _role = role;
    notifyListeners();
  }
}

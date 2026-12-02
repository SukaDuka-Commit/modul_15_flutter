import 'package:flutter/material.dart';
import 'package:flutter_realtime_notification/core/models/user_role.dart';

class RoleSelector extends StatelessWidget {
  const RoleSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final UserRole value;
  final ValueChanged<UserRole?> onChanged;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<UserRole>(
      groupValue: value,
      onChanged: onChanged,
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
    );
  }
}

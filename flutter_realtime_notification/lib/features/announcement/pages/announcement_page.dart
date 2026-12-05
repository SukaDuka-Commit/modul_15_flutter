import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_realtime_notification/features/announcement/state/announcement_provider.dart';
import 'package:flutter_realtime_notification/features/auth/state/session_provider.dart';
import 'package:flutter_realtime_notification/features/announcement/widgets/announcement_app_bar_title.dart';
import 'package:flutter_realtime_notification/features/announcement/widgets/connection_banner.dart';
import 'package:flutter_realtime_notification/features/announcement/widgets/announcement_form.dart';
import 'package:flutter_realtime_notification/features/announcement/widgets/receiver_info.dart';
import 'package:flutter_realtime_notification/features/announcement/widgets/history_header.dart';
import 'package:flutter_realtime_notification/features/announcement/widgets/announcement_list.dart';

class AnnouncementPage extends StatefulWidget {
  const AnnouncementPage({super.key});

  @override
  State<AnnouncementPage> createState() => _AnnouncementPageState();
}

class _AnnouncementPageState extends State<AnnouncementPage> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AnnouncementProvider>().connect();
    });
  }

  void _sendAnnouncement() {
    final message = _messageController.text.trim();
    if (message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesan pengumuman tidak boleh kosong')),
      );
      return;
    }

    final session = context.read<SessionProvider>();
    context.read<AnnouncementProvider>().send(senderName: session.userName, message: message);
    _messageController.clear();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionProvider>();
    final isSender = session.isSender;

    return Scaffold(
      appBar: AppBar(
        title: AnnouncementAppBarTitle(
          userName: session.userName,
          isSender: isSender,
        ),
      ),
      body: Column(
        children: [
          ConnectionBanner(),
          if (isSender)
            AnnouncementForm(
              controller: _messageController,
              onSend: _sendAnnouncement,
            )
          else
            const ReceiverInfo(),
          const Divider(),
          const HistoryHeader(),
          Expanded(
            child: AnnouncementList(),
          ),
        ],
      ),
    );
  }
}

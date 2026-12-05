import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_realtime_notification/features/announcement/state/announcement_provider.dart';
import 'package:flutter_realtime_notification/features/announcement/widgets/announcement_tile.dart';

class AnnouncementList extends StatelessWidget {
  const AnnouncementList({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<AnnouncementProvider>().items;
    if (items.isEmpty) {
      return const Center(child: Text('Belum ada pengumuman.'));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return AnnouncementTile(item: item);
      },
    );
  }
}

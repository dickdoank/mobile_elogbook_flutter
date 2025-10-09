import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:urolog/features/konsulen/notifikasi/model/notification_response_model.dart';

import '../viewmodel/view_model.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // langsung fetch saat dibuat
      create: (_) => NotificationViewModel()..load(),
      child: const _NotificationBody(),
    );
  }
}

class _NotificationBody extends StatelessWidget {
  const _NotificationBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NotificationViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Builder(
        builder: (_) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (vm.error != null && vm.error!.isNotEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  vm.error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          }
          if (vm.items.isEmpty) {
            return const Center(child: Text('No notifications yet'));
          }

          // Flat list (kalau butuh pengelompokan berdasarkan tanggal,
          // tinggal tambahkan grouping di sini bila API punya timestamp)
          return ListView.separated(
            itemCount: vm.items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 6),
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            itemBuilder: (_, i) {
              final n = vm.items[i];

              final unread =
                  n.pivot?.status?.name == StatusName.NOT_SEAN ||
                  n.pivot?.status?.name == null;

              final icon = _iconFor(n.name);
              final color = _colorFor(n.name);
              final title = _titleFor(n.name);
              final subtitle = n.message ?? '-';

              return Opacity(
                opacity: unread ? 1.0 : 0.45,
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(icon, color: color),
                    title: Text(title),
                    subtitle: Text(subtitle),
                    onTap: () {
                      // TODO: arahkan ke screen sesuai target/payload
                      // contoh:
                      // final target = n.mobileTarget;
                      // final payload = n.payload;
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ===== helpers ui mapping =====
  String _titleFor(NotificationResponseDataName? name) {
    switch (name) {
      case NotificationResponseDataName.MINI_CEX_EVALUATED:
        return 'Mini-CEX Evaluated';
      case NotificationResponseDataName.MINI_CEX_REJECTED:
        return 'Mini-CEX Rejected';
      case NotificationResponseDataName.RESEARCH_UPDATED:
        return 'Research Updated';
      default:
        return 'Notification';
    }
  }

  IconData _iconFor(NotificationResponseDataName? name) {
    switch (name) {
      case NotificationResponseDataName.MINI_CEX_EVALUATED:
        return Icons.verified;
      case NotificationResponseDataName.MINI_CEX_REJECTED:
        return Icons.cancel;
      case NotificationResponseDataName.RESEARCH_UPDATED:
        return Icons.science;
      default:
        return Icons.notifications;
    }
  }

  Color _colorFor(NotificationResponseDataName? name) {
    switch (name) {
      case NotificationResponseDataName.MINI_CEX_EVALUATED:
        return Colors.green;
      case NotificationResponseDataName.MINI_CEX_REJECTED:
        return Colors.red;
      case NotificationResponseDataName.RESEARCH_UPDATED:
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }
}

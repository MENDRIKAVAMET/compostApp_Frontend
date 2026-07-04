import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/notification_provider.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(notificationsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: const Color(0xFFC8E6C9),
            title: const Text(
              'Notifications',
              style: TextStyle(
                color: Color(0xFF1B5E20),
                fontWeight: FontWeight.bold,
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF1B5E20)),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          notificationsAsync.when(
            data: (notifications) {
              if (notifications.isEmpty) {
                return const SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(48),
                      child: Text('Aucune notification'),
                    ),
                  ),
                );
              }
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final notif = notifications[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 6),
                      child: ListTile(
                        leading: const Icon(Icons.notifications,
                            color: Color(0xFF4CAF50)),
                        title: Text(notif.titre),
                        subtitle: Text(notif.message),
                        trailing: notif.lu
                            ? null
                            : Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                        onTap: () {
                          // TODO: Marquer comme lu
                        },
                      ),
                    );
                  },
                  childCount: notifications.length,
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, __) => SliverToBoxAdapter(
              child: Center(
                child: TextButton(
                  onPressed: () => ref.invalidate(notificationsProvider),
                  child: const Text('Réessayer'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

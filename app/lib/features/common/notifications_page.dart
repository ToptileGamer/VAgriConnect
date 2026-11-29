import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/providers.dart';
import '../../shared/ui/common.dart';

/// In-app notification list (PRD FR-N1): booking, payment and refund events
/// recorded on this device, newest first, with mark-all-read.
class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  static IconData _icon(String titleKey) => switch (titleKey) {
        'notifNewRequest' => Icons.inbox_rounded,
        'notifAccepted' => Icons.check_circle_outline_rounded,
        'notifRejected' => Icons.block_rounded,
        'notifPaymentSuccess' => Icons.payments_outlined,
        'notifPaymentFailed' => Icons.error_outline_rounded,
        'notifRefund' => Icons.currency_rupee_rounded,
        'notifCompleted' => Icons.task_alt_rounded,
        _ => Icons.notifications_none_rounded,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);
    final items = data.notifications;
    final unread = data.unreadNotificationCount;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.notifTitle),
        actions: [
          if (unread > 0)
            TextButton(
              onPressed: () => ref.read(appDataProvider).markAllRead(),
              child: Text(l.notifMarkAllRead),
            ),
        ],
      ),
      body: items.isEmpty
          ? EmptyState(
              icon: Icons.notifications_none_rounded,
              title: l.notifTitle,
              message: l.notifEmpty,
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
              itemCount: items.length,
              separatorBuilder: (_, i) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final n = items[i];
                return Card(
                  color: n.isRead
                      ? theme.colorScheme.surface
                      : theme.colorScheme.primaryContainer.withValues(
                          alpha: 0.35,
                        ),
                  child: ListTile(
                    leading: Icon(
                      _icon(n.title),
                      color: n.isRead
                          ? theme.colorScheme.onSurfaceVariant
                          : theme.colorScheme.primary,
                    ),
                    title: Text(
                      notificationTitle(l, n.title, n.body),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight:
                            n.isRead ? FontWeight.w400 : FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      Fmt.time(n.createdAt),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

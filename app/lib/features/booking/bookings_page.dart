import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/booking.dart';
import '../../data/models/enums.dart';
import '../../data/providers.dart';
import '../../shared/ui/common.dart';

/// Booking list (PRD FR-B6): upcoming bookings first, then history, with
/// status chips and schedule lines.
class BookingsPage extends ConsumerWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);
    final bookings = data.bookingsForMe()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final upcoming = bookings.where((b) => b.isUpcoming).toList();
    final history = bookings.where((b) => !b.isUpcoming).toList();

    return Scaffold(
      appBar: AppBar(title: Text(l.bookingsTitle)),
      body: bookings.isEmpty
          ? EmptyState(
              icon: Icons.receipt_long_outlined,
              title: l.bookingsEmpty,
              message: l.homePilotNote,
              actionLabel: l.navSearch,
              onAction: () => context.go(P.search),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
              children: [
                if (upcoming.isNotEmpty) ...[
                  SectionHeader(title: l.bookingsUpcoming),
                  for (final b in upcoming)
                    _BookingRow(booking: b).animate().fadeIn(duration: 160.ms),
                ],
                if (history.isNotEmpty) ...[
                  SectionHeader(title: l.bookingsHistory),
                  for (final b in history)
                    _BookingRow(booking: b).animate().fadeIn(duration: 160.ms),
                ],
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    l.homePilotNote,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _BookingRow extends ConsumerWidget {
  const _BookingRow({required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final listing = ref.read(appDataProvider).listingById(booking.listingId);
    final isRejected =
        booking.status.isFinal && booking.status != BookingStatus.completed;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => context.push(P.withId(P.bookingDetail, booking.id)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    booking.operation.icon,
                    size: 20,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      listing?.title ?? booking.listingId,
                      style: theme.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  StatusChip(
                    label: bookingStatusName(l, booking.status.name),
                    tone: switch (booking.status) {
                      BookingStatus.pendingPayment => StatusTone.warning,
                      BookingStatus.awaitingProvider => StatusTone.info,
                      BookingStatus.accepted => StatusTone.positive,
                      BookingStatus.inProgress => StatusTone.positive,
                      BookingStatus.completed => StatusTone.positive,
                      BookingStatus.rejected ||
                      BookingStatus.cancelled => StatusTone.negative,
                      BookingStatus.disputed => StatusTone.warning,
                      BookingStatus.expired => StatusTone.neutral,
                    },
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '${Fmt.dateFull(booking.scheduledDate)}, '
                '${Fmt.timeOfDay(booking.startTime)}  '
                '${l.estimateRange(Fmt.inr(booking.estimatedMin), Fmt.inr(booking.estimatedMax))}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isRejected && booking.reasonLabel != null
                      ? theme.colorScheme.error
                      : theme.colorScheme.onSurfaceVariant,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

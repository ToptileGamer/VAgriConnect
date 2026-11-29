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
import '../../shared/ui/stars.dart';

/// Provider home (PRD FR-PV1): incoming requests, the job schedule and the
/// simulated settlement summary. Numbers on this screen are derived only
/// from this device's own booking activity.
class ProviderDashboardPage extends ConsumerWidget {
  const ProviderDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);

    final bookings = data.bookingsForMe()
      ..sort((a, b) => a.scheduledDate.compareTo(b.scheduledDate));

    final requests = bookings
        .where((b) => b.status == BookingStatus.awaitingProvider)
        .toList();
    final schedule = bookings
        .where((b) =>
            b.status == BookingStatus.accepted ||
            b.status == BookingStatus.inProgress)
        .toList();

    // Settlement simulation: completed jobs count as settled, anything paid
    // but not finished stays pending, refunded or failed payments are not
    // counted at all. Each payout is shown net of the platform fee
    // (Flat 20 rupees or 2 percent, whichever is higher).
    final paid = bookings
        .map((b) => (
              b,
              b.payments
                  .where((p) => p.status == PaymentStatus.success)
                  .lastOrNull,
            ))
        .where((r) => r.$2 != null)
        .toList();
    final settled = paid
        .where((r) => r.$1.status == BookingStatus.completed)
        .toList();
    final pending = paid
        .where((r) =>
            r.$1.status == BookingStatus.accepted ||
            r.$1.status == BookingStatus.inProgress)
        .toList();

    double sumNet(List<(Booking, PaymentEvent?)> rows) => rows.fold(
          0.0,
          (acc, r) =>
              acc +
              (r.$2!.amount - data.pricing.platformFee(r.$2!.amount))
                  .clamp(0.0, double.infinity)
                  .toDouble(),
        );

    final info = data.myProviderInfo;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.providerDashboard),
        actions: [
          IconButton(
            tooltip: l.navNotifications,
            icon: Badge.count(
              count: data.unreadNotificationCount,
              isLabelVisible: data.unreadNotificationCount > 0,
              child: const Icon(Icons.notifications_none_rounded),
            ),
            onPressed: () => context.push(P.notifications),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          // ------------------------------------------------- earnings card
          SectionHeader(title: l.providerEarnings),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  KeyValueRow(
                    label: l.providerEarningsSettled,
                    value: Fmt.inr(sumNet(settled)),
                  ),
                  KeyValueRow(
                    label: l.providerEarningsPending,
                    value: Fmt.inr(sumNet(pending)),
                  ),
                  const Divider(height: 18),
                  KeyValueRow(
                    label: l.providerJobsDone,
                    value: Fmt.num(info.jobsCompleted),
                  ),
                  KeyValueRow(
                    label: l.providerAvgRating,
                    value: info.ratingCount == 0
                        ? '-'
                        : '${Fmt.dec(info.rating)} '
                            '(${Fmt.num(info.ratingCount)})',
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: StarRow(value: info.rating),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l.homePilotNote,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ------------------------------------------------------ requests
          if (requests.isEmpty) ...[
            SectionHeader(title: l.providerRequests),
            Text(
              l.providerScheduleEmpty,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ] else ...[
            SectionHeader(title: l.providerRequests),
            for (final b in requests)
              _JobRow(booking: b).animate().fadeIn(duration: 160.ms),
          ],

          // ------------------------------------------------------ schedule
          if (schedule.isNotEmpty) ...[
            SectionHeader(title: l.providerSchedule),
            for (final b in schedule)
              _JobRow(booking: b).animate().fadeIn(duration: 160.ms),
          ],

          const SizedBox(height: 10),
          Text(
            l.providerResponseTime,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// One job row on the dashboard: listing, date, amount, status.
class _JobRow extends ConsumerWidget {
  const _JobRow({required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.read(appDataProvider);
    final listing = data.listingById(booking.listingId);
    final farm = data.farmById(booking.farmId);

    final paid = booking.payments
        .where((p) => p.status == PaymentStatus.success)
        .lastOrNull;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => context.push(P.withId(P.providerBooking, booking.id)),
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
                  Text(
                    paid != null
                        ? Fmt.inr(paid.amount)
                        : l.estimateRange(
                            Fmt.inr(booking.estimatedMin),
                            Fmt.inr(booking.estimatedMax),
                          ),
                    style: theme.textTheme.labelLarge,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${categoryName(l, booking.operation)}  -  '
                '${Fmt.dateFull(booking.scheduledDate)}, '
                '${Fmt.timeOfDay(booking.startTime)}'
                '${farm == null ? '' : '  -  ${farm.village}'}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

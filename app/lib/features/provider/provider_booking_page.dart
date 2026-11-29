import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/booking.dart';
import '../../data/models/enums.dart';
import '../../data/providers.dart';
import '../../shared/ui/common.dart';

/// Request handling for providers (PRD FR-PV2): one booking, accept or
/// decline while it waits, mark work done once accepted. Refunds on decline
/// go back to the farmer in full (PRD 6.4).
class ProviderBookingPage extends ConsumerWidget {
  const ProviderBookingPage({super.key, required this.bookingId});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);
    final booking = data.bookingById(bookingId);

    if (booking == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.receipt_long_outlined,
          title: 'Booking not found',
          message: 'Return to the provider home and try again.',
        ),
      );
    }

    final listing = data.listingById(booking.listingId);
    final farm = data.farmById(booking.farmId);
    final payment = booking.payments
        .where((p) => p.status == PaymentStatus.success)
        .lastOrNull;

    final isWaiting = booking.status == BookingStatus.awaitingProvider;
    final canMarkDone = booking.status == BookingStatus.accepted;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isWaiting
              ? l.requestFrom(farm?.name ?? booking.farmerId)
              : bookingStatusName(l, booking.status.name),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // -------------------------------------------------- summary card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: ShapeDecoration(
                          color: booking.operation.coverColor,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppTheme.controlRadius),
                          ),
                        ),
                        child: Icon(
                          booking.operation.icon,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              listing?.title ?? booking.listingId,
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              categoryName(l, booking.operation),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusChip(
                        label: bookingStatusName(l, booking.status.name),
                        tone: switch (booking.status) {
                          BookingStatus.awaitingProvider => StatusTone.info,
                          BookingStatus.accepted => StatusTone.positive,
                          BookingStatus.inProgress => StatusTone.positive,
                          BookingStatus.completed => StatusTone.positive,
                          BookingStatus.rejected ||
                          BookingStatus.cancelled => StatusTone.negative,
                          _ => StatusTone.neutral,
                        },
                      ),
                    ],
                  ),
                  const Divider(height: 22),
                  KeyValueRow(
                    label: l.bookingSchedule,
                    value:
                        '${Fmt.dateFull(booking.scheduledDate)}, ${Fmt.timeOfDay(booking.startTime)}',
                  ),
                  if (farm != null)
                    KeyValueRow(
                      label: l.bookingFarm,
                      value: '${farm.name}, ${farm.village}',
                    ),
                  KeyValueRow(
                    label: booking.quantityUnit == RateUnit.acre
                        ? l.bookingAcreage
                        : l.bookingDuration,
                    value: booking.quantityUnit == RateUnit.acre
                        ? '${Fmt.km(booking.quantity)} ${l.farmAcreageSuffix}'
                        : '${booking.quantity.round()} '
                            '${booking.quantityUnit == RateUnit.hour ? l.bookingHours : l.bookingDays}',
                  ),
                  if (booking.workerCount > 0)
                    KeyValueRow(
                      label: l.bookingWorkersNeeded,
                      value: '${booking.workerCount}',
                    ),
                  KeyValueRow(
                    label: l.bookingTotal,
                    value: Fmt.inr(
                      payment?.amount ??
                          ((booking.estimatedMin + booking.estimatedMax) / 2),
                    ),
                    strong: true,
                  ),
                ],
              ),
            ),
          ),

          // ------------------------------------------------ payment state
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: KeyValueRow(
              label: l.receiptStatus,
              value: paymentStatusName(l, booking.paymentStatus.name),
            ),
          ),
          if (isWaiting)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: InfoBanner(
                icon: Icons.schedule_rounded,
                text: l.requestDeadline(
                  Fmt.time(booking.responseDeadline),
                ),
              ),
            ),
          if (booking.paymentStatus == PaymentStatus.refunded ||
              booking.ledger.any((e) => e.type == LedgerEventType.refunded))
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: InfoBanner(
                icon: Icons.currency_rupee_rounded,
                text: l.stateRefunded,
                tone: InfoTone.success,
              ),
            ),
          if (booking.status.isFinal && booking.reasonLabel != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: InfoBanner(
                icon: Icons.info_outline_rounded,
                text: booking.reasonLabel!,
                tone: booking.status == BookingStatus.completed
                    ? InfoTone.success
                    : InfoTone.warning,
              ),
            ),

          // --------------------------------------------- farmer-side note
          if (booking.status == BookingStatus.inProgress)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                l.providerWaitingConfirm,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          if (booking.status == BookingStatus.completed)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                l.providerResponseTime,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isWaiting) ...[
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => _accept(context, ref, booking),
                    child: Text(l.requestAccept),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _reject(context, ref, booking),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                      side: BorderSide(color: theme.colorScheme.error),
                    ),
                    child: Text(l.requestReject),
                  ),
                ),
              ],
              if (canMarkDone)
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => _markDone(context, ref, booking),
                    child: Text(l.markDone),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _accept(
    BuildContext context,
    WidgetRef ref,
    Booking booking,
  ) async {
    final data = ref.read(appDataProvider);
    await data.acceptBooking(booking.id);
  }

  Future<void> _reject(
    BuildContext context,
    WidgetRef ref,
    Booking booking,
  ) async {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.requestReject),
        content: Text(l.requestRejectConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.confirm),
          ),
        ],
      ),
    );
    if (confirm != true || !context.mounted) return;

    final data = ref.read(appDataProvider);
    await data.rejectBooking(
      booking.id,
      scope: l.requestDeclinedByProvider,
    );
  }

  Future<void> _markDone(
    BuildContext context,
    WidgetRef ref,
    Booking booking,
  ) async {
    final data = ref.read(appDataProvider);
    await data.markWorkDone(booking.id);
    if (!context.mounted) return;
    final l = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l.stateInProgress),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

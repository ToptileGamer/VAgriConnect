import 'package:flutter/material.dart';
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

/// Payment receipt (PRD FR-P7): booking id, transaction id, verified status,
/// amount and time. Links to the booking for tracking.
class ReceiptPage extends ConsumerWidget {
  const ReceiptPage({super.key, required this.bookingId});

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
          message: 'Return to bookings and try again.',
        ),
      );
    }

    final payment =
        booking.payments.where((PaymentEvent p) => p.status == PaymentStatus.success).lastOrNull ??
            booking.payments.lastOrNull;
    final listing = data.listingById(booking.listingId);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.receiptTitle),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            tooltip: l.close,
            icon: const Icon(Icons.close_rounded),
            onPressed: () => context.go(P.bookings),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 56,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              l.paymentSuccess,
              style: theme.textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              l.paymentSuccessDesc,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  KeyValueRow(
                    label: l.bookingTotal,
                    value: Fmt.inr(payment?.amount ?? booking.estimatedMax),
                    strong: true,
                  ),
                  const Divider(height: 18),
                  KeyValueRow(
                    label: l.receiptBookingId,
                    value: booking.id,
                  ),
                  KeyValueRow(
                    label: l.receiptTxnId,
                    value: payment?.gatewayPaymentId ?? '-',
                  ),
                  KeyValueRow(
                    label: l.receiptStatus,
                    value: paymentStatusName(
                      l,
                      (payment?.status ?? booking.paymentStatus).name,
                    ),
                  ),
                  if (payment?.paidAt != null)
                    KeyValueRow(
                      label: l.receiptPaymentTime,
                      value: Fmt.dateFull(payment!.paidAt!),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  KeyValueRow(
                    label: l.bookingProvider,
                    value: listing?.title ?? booking.listingId,
                  ),
                  KeyValueRow(
                    label: l.bookingSchedule,
                    value:
                        '${Fmt.dateFull(booking.scheduledDate)}, ${Fmt.timeOfDay(booking.startTime)}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            l.providerResponseTime,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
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
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () =>
                      context.pushReplacement(P.withId(P.bookingDetail, booking.id)),
                  child: Text(l.bookingDetailTitle),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => context.go(P.bookings),
                  child: Text(l.bookingsTitle),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

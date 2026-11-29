import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/booking.dart';
import '../../data/models/enums.dart';
import '../../data/models/entities.dart';
import '../../data/providers.dart';
import '../../data/seed_data.dart';
import '../../shared/ui/common.dart';
import '../../shared/ui/stars.dart';

/// Booking detail (PRD FR-B6, FR-B7): progress timeline, refund-rule aware
/// cancellation, completion confirmation and the once-per-booking rating.
class BookingDetailPage extends ConsumerWidget {
  const BookingDetailPage({super.key, required this.bookingId});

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

    final listing = data.listingById(booking.listingId);
    final farm = data.farmById(booking.farmId);

    // Cancellation stays possible for every non-final state, PROVIDED the
    // refund rules shown in the dialog apply.
    final canCancel = booking.isUpcoming;
    final needsPayment = booking.status == BookingStatus.pendingPayment;
    final canConfirm = booking.status == BookingStatus.inProgress;
    final Review? review = data.reviewForBooking(booking.id);
    final canRate =
        booking.status == BookingStatus.completed && review == null;

    return Scaffold(
      appBar: AppBar(
        title: Text(bookingStatusName(l, booking.status.name)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          _SummaryCard(
            booking: booking,
            listingTitle: listing?.title ?? booking.listingId,
            farmName: farm == null ? '-' : '${farm.name}, ${farm.village}',
          ),
          const SizedBox(height: 14),

          // --------------------------------------------------- timeline
          SectionHeader(title: l.timelineTitle),
          _Timeline(booking: booking, l: l),
          if (booking.status == BookingStatus.awaitingProvider)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                l.providerResponseTime,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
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
          if (booking.paymentStatus == PaymentStatus.refunded ||
              booking.ledger.any((e) => e.type == LedgerEventType.refunded))
            const Padding(
              padding: EdgeInsets.only(top: 10),
              child: _RefundNote(),
            ),

          // ----------------------------------------------------- review
          if (review != null) ...[
            SectionHeader(title: l.rateTitle),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StarRow(value: review.rating.toDouble()),
                    if (review.comment != null &&
                        review.comment!.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(review.comment!),
                    ],
                    const SizedBox(height: 6),
                    Text(
                      l.rateOnceNote,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: _ActionBar(
        booking: booking,
        needsPayment: needsPayment,
        canConfirm: canConfirm,
        canCancel: canCancel,
        canRate: canRate,
      ),
    );
  }
}

/// Flat note rendered when a refund event is on the ledger.
class _RefundNote extends ConsumerWidget {
  const _RefundNote();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    return InfoBanner(
      icon: Icons.currency_rupee_rounded,
      text: l.stateRefunded,
      tone: InfoTone.success,
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.booking,
    required this.listingTitle,
    required this.farmName,
  });

  final Booking booking;
  final String listingTitle;
  final String farmName;

  String _quantityLabel(AppLocalizations l) {
    if (booking.quantityUnit == RateUnit.acre) return l.bookingAcreage;
    return l.bookingDuration;
  }

  String _quantityValue(AppLocalizations l) => switch (booking.quantityUnit) {
        RateUnit.acre =>
          '${Fmt.km(booking.quantity)} ${l.farmAcreageSuffix}',
        RateUnit.hour => '${booking.quantity.round()} ${l.bookingHours}',
        RateUnit.day => '${booking.quantity.round()} ${l.bookingDays}',
      };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final amount = booking.finalAmount ??
        ((booking.estimatedMin + booking.estimatedMax) / 2).roundToDouble();

    return Card(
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
                      Text(listingTitle, style: theme.textTheme.titleMedium),
                      Text(
                        categoryName(l, booking.operation),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  Fmt.inr(amount),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const Divider(height: 22),
            KeyValueRow(
              label: l.bookingSchedule,
              value:
                  '${Fmt.dateFull(booking.scheduledDate)}, ${Fmt.timeOfDay(booking.startTime)}',
            ),
            KeyValueRow(label: l.bookingFarm, value: farmName),
            KeyValueRow(
              label: _quantityLabel(l),
              value: _quantityValue(l),
            ),
            if (booking.workerCount > 0)
              KeyValueRow(
                label: l.bookingWorkersNeeded,
                value: '${booking.workerCount}',
              ),
          ],
        ),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.booking, required this.l});

  final Booking booking;
  final AppLocalizations l;

  @override
  Widget build(BuildContext context) {
    final steps = _steps();
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
        child: Column(
          children: [
            for (var i = 0; i < steps.length; i++)
              _StepRow(
                step: steps[i],
                isLast: i == steps.length - 1,
              ),
          ],
        ),
      ),
    );
  }

  List<_Step> _steps() {
    final created = booking.ledger
        .where((e) => e.type == LedgerEventType.orderCreated)
        .toList();
    final captured = booking.ledger
        .where((e) => e.type == LedgerEventType.captured)
        .toList();
    final failed = booking.ledger
        .where((e) => e.type == LedgerEventType.failed)
        .toList();

    final reachedAccepted = booking.status == BookingStatus.accepted ||
        booking.status == BookingStatus.inProgress ||
        booking.status == BookingStatus.completed;
    final reachedDone = booking.status == BookingStatus.inProgress ||
        booking.status == BookingStatus.completed;
    final reachedCompleted = booking.status == BookingStatus.completed;

    return [
      _Step(
        label: l.stateCreated,
        done: created.isNotEmpty,
        time: created.isEmpty ? null : created.first.at,
      ),
      _Step(
        label: failed.isEmpty ? l.statePaymentSuccess : l.statePaymentFailed,
        done: captured.isNotEmpty,
        time: captured.isEmpty ? null : captured.last.at,
        negative: captured.isEmpty && failed.isNotEmpty,
      ),
      _Step(
        label: l.stateAwaitingProvider,
        done: reachedAccepted,
      ),
      _Step(
        label: l.stateAccepted,
        done: reachedAccepted,
      ),
      _Step(
        label: l.stateInProgress,
        done: reachedDone,
        time: booking.providerMarkedDoneAt,
      ),
      _Step(
        label: l.stateCompleted,
        done: reachedCompleted,
        time: booking.farmerConfirmedAt,
      ),
    ];
  }
}

class _Step {
  const _Step({
    required this.label,
    required this.done,
    this.time,
    this.negative = false,
  });

  final String label;
  final bool done;
  final DateTime? time;
  final bool negative;
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.step, required this.isLast});

  final _Step step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = step.negative
        ? theme.colorScheme.error
        : step.done
            ? theme.colorScheme.primary
            : theme.colorScheme.outline;

    return IntrinsicHeight(
      child: Row(
        children: [
          Icon(
            step.done
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            size: 20,
            color: color,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: 2,
                bottom: isLast ? 16 : 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          step.label,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight:
                                step.done ? FontWeight.w600 : FontWeight.w400,
                            color: step.done
                                ? theme.colorScheme.onSurface
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      if (step.time != null)
                        Text(
                          Fmt.time(step.time!),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bottom action bar: payment retry, completion confirmation, cancellation
/// with refund notice, rating.
class _ActionBar extends ConsumerWidget {
  const _ActionBar({
    required this.booking,
    required this.needsPayment,
    required this.canConfirm,
    required this.canCancel,
    required this.canRate,
  });

  final Booking booking;
  final bool needsPayment;
  final bool canConfirm;
  final bool canCancel;
  final bool canRate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final Widget buttons;
    if (needsPayment) {
      buttons = FilledButton(
        onPressed: () =>
            context.pushReplacement(P.withId(P.payment, booking.id)),
        child: Text(l.bookingPayPending),
      );
    } else if (canConfirm) {
      buttons = FilledButton(
        onPressed: () => _confirmCompletion(context, ref),
        child: Text(l.confirmCompletion),
      );
    } else if (canRate) {
      buttons = FilledButton(
        onPressed: () => _openRatingSheet(context, ref),
        child: Text(l.rateTitle),
      );
    } else {
      buttons = OutlinedButton(
        onPressed: () => context.go(P.bookings),
        child: Text(l.bookingsTitle),
      );
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (canCancel)
              TextButton.icon(
                onPressed: () => _cancelFlow(context, ref),
                icon: const Icon(Icons.cancel_outlined),
                style: TextButton.styleFrom(
                  foregroundColor: theme.colorScheme.error,
                ),
                label: Text(l.bookingCancel),
              ),
            SizedBox(width: double.infinity, child: buttons),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmCompletion(BuildContext context, WidgetRef ref) async {
    final data = ref.read(appDataProvider);
    await data.confirmCompletion(booking.id);
    if (!context.mounted) return;
    final l = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l.stateCompleted),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Cancellation with the PRD refund preview: full before acceptance,
  /// 80 percent beyond 24 hours, 50 percent within, platform fee held.
  Future<void> _cancelFlow(BuildContext context, WidgetRef ref) async {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.read(appDataProvider);
    final accepted = booking.status == BookingStatus.accepted ||
        booking.status == BookingStatus.inProgress;
    final beforeStart =
        booking.scheduledDate.difference(DateTime.now()).abs();
    final share = data.pricing.refundShare(
      accepted: accepted,
      beforeJobStart: beforeStart,
    );
    final payment = booking.payments
        .where((p) => p.status == PaymentStatus.success)
        .lastOrNull;
    final refund = payment == null
        ? null
        : ((payment.amount - platformFeeFlat)
                .clamp(0, double.infinity) *
                share)
            .roundToDouble();

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.bookingCancel),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.bookingCancelConfirm),
            if (refund != null && refund > 0) ...[
              const SizedBox(height: 10),
              Text(
                l.bookingCancelledRefund(Fmt.inr(refund)),
                style:
                    theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.confirm),
          ),
        ],
      ),
    );
    if (confirm != true || !context.mounted) return;

    await data.cancelBooking(booking.id, confirmText: 'cancelled by farmer');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          refund != null && refund > 0
              ? l.bookingCancelledRefund(Fmt.inr(refund))
              : l.stateCancelled,
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openRatingSheet(BuildContext context, WidgetRef ref) {
    final data = ref.read(appDataProvider);
    final listing = data.listingById(booking.listingId);
    final provider =
        listing == null ? null : data.providerById(listing.providerId);
    final providerName = provider?.displayName ?? listing?.title ?? '';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => _RatingSheet(
        bookingId: booking.id,
        providerName: providerName,
        onSubmit: (int rating, String? comment) async {
          final nav = Navigator.of(sheetContext);
          final appData = ref.read(appDataProvider);
          await appData.submitReview(
            bookingId: booking.id,
            rating: rating,
            comment: comment,
          );
          nav.pop();
          if (context.mounted) {
            final l = AppLocalizations.of(context)!;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l.stateCompleted),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
      ),
    );
  }
}

/// Rating sheet: star input, optional comment, once per booking note.
class _RatingSheet extends ConsumerStatefulWidget {
  const _RatingSheet({
    required this.bookingId,
    required this.providerName,
    required this.onSubmit,
  });

  final String bookingId;
  final String providerName;
  final Future<void> Function(int rating, String? comment) onSubmit;

  @override
  ConsumerState<_RatingSheet> createState() => _RatingSheetState();
}

class _RatingSheetState extends ConsumerState<_RatingSheet> {
  int _rating = 0;
  final _comment = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.rateTitle, style: theme.textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                l.rateQuestion(widget.providerName),
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              StarInput(
                value: _rating,
                onChanged: (int v) => setState(() => _rating = v),
              ),
              const SizedBox(height: 4),
              TextField(
                controller: _comment,
                maxLines: 2,
                maxLength: 200,
                decoration: InputDecoration(
                  hintText: l.rateCommentHint,
                  counterText: '',
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l.rateOnceNote,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: (_rating == 0 || _busy)
                      ? null
                      : () async {
                          setState(() => _busy = true);
                          await widget.onSubmit(
                            _rating,
                            _comment.text.trim().isEmpty
                                ? null
                                : _comment.text.trim(),
                          );
                        },
                  child: Text(l.rateSubmit),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

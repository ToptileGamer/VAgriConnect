import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/enums.dart';
import '../../data/providers.dart';
import '../../shared/ui/common.dart';

enum _UpiApp { gpay, phonePe, any }

/// Payment step (PRD FR-P2 to FR-P5): a simulated UPI checkout in test mode.
/// Marking success only happens through the "verified" path in AppData, and
/// an explicit demo control confirms a failed payment leaves the booking
/// unpaid.
class PaymentPage extends ConsumerStatefulWidget {
  const PaymentPage({super.key, required this.bookingId});

  final String bookingId;

  @override
  ConsumerState<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends ConsumerState<PaymentPage> {
  _UpiApp? _selected;
  bool _waiting = false;
  bool _orderStarted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_ensureOrder());
    });
  }

  /// Creates the gateway order once. Retries after failure create a new
  /// payment event each time the sheet is used again.
  Future<void> _ensureOrder() async {
    if (_orderStarted) return;
    final data = ref.read(appDataProvider);
    final booking = data.bookingById(widget.bookingId);
    if (booking == null) return;
    if (booking.paymentStatus == PaymentStatus.success) {
      if (mounted) {
        context.pushReplacement(P.withId(P.receipt, booking.id));
      }
      return;
    }
    _orderStarted = true;
    await data.startPayment(booking);
  }

  Future<void> _pay(AppLocalizations l, bool success) async {
    final data = ref.read(appDataProvider);
    final booking = data.bookingById(widget.bookingId);
    if (booking == null || _waiting) return;
    setState(() => _waiting = true);

    // Simulated UPI app round trip.
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    await data.resolvePayment(booking: booking, success: success);
    if (!mounted) return;

    if (success) {
      context.pushReplacement(P.withId(P.receipt, booking.id));
    } else {
      setState(() => _waiting = false);
      _orderStarted = false;
      unawaited(_ensureOrder());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.paymentFailed), behavior: SnackBarBehavior.floating),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);
    final booking = data.bookingById(widget.bookingId);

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
    final farm = data.farms.isEmpty
        ? null
        : data.farms.firstWhere((f) => f.id == booking.farmId);
    final amount = booking.payments.isNotEmpty
        ? booking.payments.last.amount
        : ((booking.estimatedMin + booking.estimatedMax) / 2).roundToDouble();

    return Scaffold(
      appBar: AppBar(title: Text(l.paymentTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // ------------------------------------------------- amount card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: ShapeDecoration(
              color: theme.colorScheme.primaryContainer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.pageRadius),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l.paymentAmount,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                Text(
                  Fmt.inr(amount),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ---------------------------------------------- booking summary
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  KeyValueRow(
                    label: l.bookingOperation,
                    value: categoryName(l, booking.operation),
                  ),
                  KeyValueRow(
                    label: l.bookingDate,
                    value:
                        '${Fmt.date(booking.scheduledDate)}, ${Fmt.timeOfDay(booking.startTime)}',
                  ),
                  if (listing != null)
                    KeyValueRow(label: l.bookingProvider, value: listing.title),
                  if (farm != null)
                    KeyValueRow(
                      label: l.bookingFarm,
                      value: '${farm.name}, ${farm.village}',
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // --------------------------------------------------- UPI apps
          Text(l.paymentUpiSheet, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          _UpiTile(
            icon: Icons.account_balance_wallet_rounded,
            title: l.paymentGPay,
            selected: _selected == _UpiApp.gpay,
            onTap: () => setState(() => _selected = _UpiApp.gpay),
          ),
          const SizedBox(height: 6),
          _UpiTile(
            icon: Icons.phone_android_rounded,
            title: l.paymentPhonePe,
            selected: _selected == _UpiApp.phonePe,
            onTap: () => setState(() => _selected = _UpiApp.phonePe),
          ),
          const SizedBox(height: 6),
          _UpiTile(
            icon: Icons.qr_code_rounded,
            title: l.paymentAnyUpi,
            selected: _selected == _UpiApp.any,
            onTap: () => setState(() => _selected = _UpiApp.any),
          ),
          const SizedBox(height: 12),
          InfoBanner(
            icon: Icons.info_outline_rounded,
            text: l.paymentTestNote,
            tone: InfoTone.warning,
          ),
          const SizedBox(height: 14),

          if (_waiting) ...[
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 10),
                Text(
                  l.waitingPayment,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ],

          if (booking.paymentStatus == PaymentStatus.failed)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: InfoBanner(
                icon: Icons.error_outline_rounded,
                text: l.paymentFailedDesc,
                tone: InfoTone.danger,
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
                  onPressed:
                      (_selected == null || _waiting) ? null : () => _pay(l, true),
                  child: Text(l.paymentPayNow(Fmt.inr(amount))),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed:
                      (_selected == null || _waiting) ? null : () => _pay(l, false),
                  icon: const Icon(Icons.block_rounded),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.error,
                    side: BorderSide(color: theme.colorScheme.error),
                  ),
                  label: Text(l.simulateFailure),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UpiTile extends StatelessWidget {
  const _UpiTile({
    required this.icon,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color:
          selected ? theme.colorScheme.primaryContainer : theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.controlRadius),
        side: BorderSide(
          color: selected ? theme.colorScheme.primary : theme.colorScheme.outline,
          width: selected ? 1.6 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.controlRadius),
        child: Container(
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(
                icon,
                size: 22,
                color: selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 20,
                color: selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

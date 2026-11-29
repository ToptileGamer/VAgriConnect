/// Maps enums to localized display text in one place so every screen shows
/// the same wording.
library;

import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../data/models/enums.dart';

/// Localized operation/category name.
String categoryName(AppLocalizations l, ServiceCategory c) => switch (c) {
      ServiceCategory.ploughing => l.catPloughing,
      ServiceCategory.tillage => l.catTillage,
      ServiceCategory.harvesting => l.catHarvesting,
      ServiceCategory.spraying => l.catSpraying,
      ServiceCategory.transport => l.catTransport,
      ServiceCategory.sowing => l.catSowing,
      ServiceCategory.irrigation => l.catIrrigation,
      ServiceCategory.labour => l.catLabour,
    };

/// Localized label for a listing type.
String listingTypeName(AppLocalizations l, ListingType t) => switch (t) {
      ListingType.machinery => l.typeMachinery,
      ListingType.labour => l.typeLabour,
    };

/// Localized label for a rate unit.
String rateUnitName(AppLocalizations l, RateUnit u) => switch (u) {
      RateUnit.hour => l.unitHour,
      RateUnit.acre => l.unitAcre,
      RateUnit.day => l.unitDay,
    };

/// Localized label for a booking lifecycle state (PRD section 7 states).
String bookingStatusName(AppLocalizations l, String s) => switch (s) {
      'pendingPayment' => l.statePendingPayment,
      'awaitingProvider' => l.stateAwaitingProvider,
      'accepted' => l.stateAccepted,
      'inProgress' => l.stateInProgress,
      'completed' => l.stateCompleted,
      'rejected' => l.stateRejected,
      'cancelled' => l.stateCancelled,
      'expired' => l.stateExpired,
      'disputed' => l.stateDisputed,
      _ => l.statePendingPayment,
    };

/// Localized label for a payment state.
String paymentStatusName(AppLocalizations l, String s) => switch (s) {
      'created' => l.stateCreated,
      'pending' => l.statePendingPayment,
      'success' => l.statePaymentSuccess,
      'failed' => l.statePaymentFailed,
      'refundPending' => l.stateRefundPending,
      'refunded' => l.stateRefunded,
      _ => l.stateCreated,
    };

/// Localized notification title, resolved from the stored key with the
/// listing/booking subject that AppData recorded alongside it.
String notificationTitle(AppLocalizations l, String titleKey, String subject) =>
    switch (titleKey) {
      'notifNewRequest' => l.notifNewRequest(subject),
      'notifAccepted' => l.notifAccepted(subject),
      'notifRejected' => l.notifRejected(subject),
      'notifPaymentSuccess' => l.notifPaymentSuccess(subject),
      'notifPaymentFailed' => l.notifPaymentFailed(subject),
      'notifRefund' => l.notifRefund(subject),
      'notifCompleted' => l.notifCompleted(subject),
      _ => subject,
    };

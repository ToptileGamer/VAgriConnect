/// Shared enumerations and their presentation metadata.
library;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

enum UserRole { farmer, provider }

enum Language { en, kn }

/// Job operation types. Machinery listings carry one of the machinery
/// categories; labour listings use [labour].
enum ServiceCategory {
  ploughing,
  tillage,
  harvesting,
  spraying,
  transport,
  sowing,
  irrigation,
  labour;

  IconData get icon => switch (this) {
        ServiceCategory.ploughing => Icons.agriculture_rounded,
        ServiceCategory.tillage => Icons.landscape_rounded,
        ServiceCategory.harvesting => Icons.grass_rounded,
        ServiceCategory.spraying => Icons.water_drop_rounded,
        ServiceCategory.transport => Icons.local_shipping_rounded,
        ServiceCategory.sowing => Icons.spa_rounded,
        ServiceCategory.irrigation => Icons.shower_rounded,
        ServiceCategory.labour => Icons.groups_rounded,
      };

  Color get coverColor => switch (this) {
        ServiceCategory.ploughing => AppColors.machineryBg,
        ServiceCategory.tillage => AppColors.machineryBg,
        ServiceCategory.harvesting => AppColors.harvesterBg,
        ServiceCategory.spraying => AppColors.sprayerBg,
        ServiceCategory.transport => AppColors.trolleyBg,
        ServiceCategory.sowing => AppColors.harvesterBg,
        ServiceCategory.irrigation => AppColors.sprayerBg,
        ServiceCategory.labour => AppColors.labourBg,
      };

  bool get isLabour => this == ServiceCategory.labour;
}

enum ListingType { machinery, labour }

/// How a listing's base rate is charged.
enum RateUnit { hour, acre, day }

enum VerificationStatus { pending, verified }

/// Booking lifecycle. Booking state and payment state are tracked separately;
/// a booking is never confirmed just because a payment was started.
enum BookingStatus {
  pendingPayment,
  awaitingProvider,
  accepted,
  inProgress,
  completed,
  rejected,
  cancelled,
  expired,
  disputed;

  bool get isFinal => this == BookingStatus.completed ||
      this == BookingStatus.rejected ||
      this == BookingStatus.cancelled ||
      this == BookingStatus.expired;

  bool get isUpcoming =>
      this == BookingStatus.pendingPayment ||
      this == BookingStatus.awaitingProvider ||
      this == BookingStatus.accepted ||
      this == BookingStatus.inProgress;
}

enum PaymentStatus { created, pending, success, failed, refundPending, refunded }

/// Payment ledger event types (mirrors gateway webhook events).
enum LedgerEventType { orderCreated, authorized, captured, failed, refunded }

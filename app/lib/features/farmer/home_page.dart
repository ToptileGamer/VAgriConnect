import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/booking.dart';
import '../../data/models/enums.dart';
import '../../data/providers.dart';
import '../../shared/ui/common.dart';
import '../../shared/ui/listing_cover.dart';

/// Farmer home: search entry, service categories, active bookings.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  static const _categories = <ServiceCategory>[
    ServiceCategory.ploughing,
    ServiceCategory.tillage,
    ServiceCategory.harvesting,
    ServiceCategory.spraying,
    ServiceCategory.transport,
    ServiceCategory.sowing,
    ServiceCategory.labour,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);
    final user = data.user;

    final activeBookings = data
        .bookingsForMe()
        .where((b) => b.isUpcoming)
        .toList()
      ..sort((a, b) => a.scheduledDate.compareTo(b.scheduledDate));

    return Scaffold(
      appBar: AppBar(
        title: Text(l.homeGreeting(user?.fullName ?? '')),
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
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          const SizedBox(height: 4),
          _SearchEntry(theme: theme, onTap: () => context.go(P.search)),
          SectionHeader(title: l.homeCategories),
          SizedBox(
            height: 158,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, i) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final category = _categories[i];
                return _CategoryTile(
                  category: category,
                  label: categoryName(l, category),
                )
                    .animate(delay: 36.ms * i)
                    .fadeIn(duration: 200.ms)
                    .slideY(begin: 0.12, end: 0, duration: 200.ms);
              },
            ),
          ),
          SectionHeader(
            title: l.homeActiveBookings,
            actionLabel: l.homeViewAll,
            onAction: () => context.go(P.bookings),
          ),
          if (activeBookings.isEmpty)
            Text(
              l.homeNoActiveBookings,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          else ...[
            for (final b in activeBookings.take(2))
              _ActiveBookingRow(booking: b),
          ],
          const SizedBox(height: 28),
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

class _SearchEntry extends StatelessWidget {
  const _SearchEntry({required this.theme, required this.onTap});

  final ThemeData theme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        decoration: ShapeDecoration(
          color: theme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: theme.colorScheme.outline),
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.search_rounded, color: theme.colorScheme.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l.homeSearchHint,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.label});

  final ServiceCategory category;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: () => context.go(P.search),
        child: SizedBox(
          width: 124,
          child: Column(
            children: [
              Expanded(
                child: ListingCover(
                  background: category.coverColor,
                  icon: category.icon,
                  title: label,
                  height: double.infinity,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  label,
                  style: theme.textTheme.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActiveBookingRow extends StatelessWidget {
  const _ActiveBookingRow({required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => context.go(P.withId(P.bookingDetail, booking.id)),
        borderRadius: BorderRadius.circular(AppTheme.pageRadius),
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
                      categoryName(l, booking.operation),
                      style: theme.textTheme.titleSmall,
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
                      _ => StatusTone.neutral,
                    },
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '${Fmt.date(booking.scheduledDate)}, '
                '${Fmt.timeOfDay(booking.startTime)}',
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

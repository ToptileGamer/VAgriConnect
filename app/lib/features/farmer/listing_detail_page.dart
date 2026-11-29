import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/entities.dart';
import '../../data/models/enums.dart';
import '../../data/models/listing.dart';
import '../../data/providers.dart';
import '../../data/services/pricing_service.dart';
import '../../data/seed_data.dart' as seed;
import '../../shared/ui/common.dart';
import '../../shared/ui/listing_cover.dart';
import '../../shared/ui/stars.dart';

/// Listing detail: provider facts, 14 day availability, verified reviews and
/// the itemised fair-price estimate with its ten percent range.
class ListingDetailPage extends ConsumerWidget {
  const ListingDetailPage({super.key, required this.listingId});

  final String listingId;

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.read(appDataProvider);

    final listing = data.listingById(listingId);
    if (listing == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.inventory_2_outlined,
          title: 'Listing not found',
          message: 'The listing is no longer active.',
        ),
      );
    }
    final provider = data.providerById(listing.providerId)!;
    final farm = data.primaryFarm;
    final distance = farm == null
        ? 0.0
        : seed.distanceKm(farm.lat, farm.lng, provider.baseLat, provider.baseLng);

    // Headline estimate: farm acreage for acre rates, one day for labour,
    // five hours for hour-rated machinery jobs.
    final quantity = switch (listing.rateUnit) {
      RateUnit.acre => farm?.acreage ?? 1.0,
      RateUnit.day => 1.0,
      RateUnit.hour => 5.0,
    };
    final estimate = data.pricing.estimate(
      listing: listing,
      distanceKm: distance,
      quantity: quantity,
    );
    final refRow = seed.priceReferences.firstWhere(
      (r) => r.category == listing.category,
      orElse: () => PriceReference(
        category: listing.category,
        typicalMin: 0,
        typicalMax: 0,
        unit: listing.rateUnit,
      ),
    );
    final higherThanUsual = listing.rateUnit == refRow.unit &&
        refRow.typicalMax > 0 &&
        refRow.isHigh(listing.rate);

    final outOfRadius = farm != null && distance > listing.serviceRadiusKm;
    final unavailableToday = data.isBlocked(listing.id, _today());
    final reviews = data.reviewsForListing(listing.id);
    final days = List.generate(14, (i) => _today().add(Duration(days: i)));

    return Scaffold(
      appBar: AppBar(title: Text(categoryName(l, listing.category))),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          ListingCover(
            background: listing.category.coverColor,
            icon: listing.category.icon,
            title: provider.displayName,
            height: 132,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        listing.title,
                        style: theme.textTheme.headlineSmall,
                      ),
                    ),
                    if (higherThanUsual)
                      StatusChip(
                        label: l.badgeHigherThanUsual,
                        tone: StatusTone.warning,
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  provider.displayName,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    StarRow(
                      value: provider.rating,
                      count: provider.ratingCount,
                    ),
                    const SizedBox(width: 14),
                    Icon(
                      Icons.location_on_outlined,
                      size: 15,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      l.rankDistance(Fmt.km(distance)),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (outOfRadius)
                  InfoBanner(
                    icon: Icons.social_distance_rounded,
                    text: l.listingOutOfRadius(
                      Fmt.km(distance),
                      listing.serviceRadiusKm,
                    ),
                    tone: InfoTone.warning,
                  )
                else if (unavailableToday)
                  InfoBanner(
                    icon: Icons.event_busy_rounded,
                    text: l.listingUnavailableDate,
                    tone: InfoTone.warning,
                  ),
                SectionHeader(title: l.listingAbout),
                _FactsCard(listing: listing, provider: provider),
                SectionHeader(title: l.listingAvailability),
                _AvailabilityDays(listing: listing, days: days),
                SectionHeader(title: l.listingEstimate),
                _EstimateCard(
                  listing: listing,
                  estimate: estimate,
                  quantity: quantity,
                  distanceKm: distance,
                  refRow: refRow,
                ),
                SectionHeader(title: l.listingReviews),
                if (reviews.isEmpty)
                  Text(
                    l.listingNoReviews,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  ...reviews.map((r) => _ReviewRow(review: r)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border(
              top: BorderSide(
                color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l.listingEstimate,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      l.estimateRange(
                        Fmt.inr(estimate.min),
                        Fmt.inr(estimate.max),
                      ),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              FilledButton.icon(
                onPressed: () =>
                    context.go(P.withId(P.createBooking, listing.id)),
                icon: const Icon(Icons.arrow_forward_rounded),
                label: Text(l.listingBook),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FactsCard extends StatelessWidget {
  const _FactsCard({required this.listing, required this.provider});

  final Listing listing;
  final ProviderInfo provider;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final rate = switch (listing.rateUnit) {
      RateUnit.acre => l.listingRatePerAcre(Fmt.inr(listing.rate)),
      RateUnit.day => l.listingRatePerDay(Fmt.inr(listing.rate)),
      RateUnit.hour => l.listingRatePerHour(Fmt.inr(listing.rate)),
    };

    final inclusions = listing.type == ListingType.machinery
        ? [
            listing.operatorIncluded
                ? l.listingOperatorIncluded
                : l.listingOperatorExcluded,
            listing.fuelIncluded ? l.listingFuelIncluded : l.listingFuelExcluded,
          ]
        : <String>[];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            KeyValueRow(label: l.listingRate, value: rate, strong: true),
            KeyValueRow(
              label: l.filterType,
              value: listingTypeName(l, listing.type),
            ),
            if (listing.type == ListingType.labour)
              KeyValueRow(
                label: l.listingWorkersCount,
                value: '${listing.workerCount}',
              ),
            if (listing.type == ListingType.machinery &&
                (listing.model?.isNotEmpty ?? false))
              KeyValueRow(
                label: l.detailModel,
                value: listing.model!,
              ),
            if (listing.type == ListingType.labour &&
                (listing.skills?.isNotEmpty ?? false))
              KeyValueRow(
                label: l.detailSkills,
                value: listing.skills!,
              ),
            KeyValueRow(
              label: l.filterMaxDistance,
              value: l.detailServiceArea(listing.serviceRadiusKm),
            ),
            KeyValueRow(
              label: l.listingTravelPerKm,
              value: Fmt.inr(listing.travelRatePerKm),
            ),
            KeyValueRow(
              label: l.village,
              value: provider.baseVillage,
            ),
            if (inclusions.isNotEmpty)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      for (final text in inclusions)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: ShapeDecoration(
                            color: theme.colorScheme.secondaryContainer,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          child: Text(
                            text,
                            style: theme.textTheme.labelSmall,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AvailabilityDays extends ConsumerWidget {
  const _AvailabilityDays({required this.listing, required this.days});

  final Listing listing;
  final List<DateTime> days;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.read(appDataProvider);
    final theme = Theme.of(context);

    return SizedBox(
      height: 54,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, i) => const SizedBox(width: 6),
        itemBuilder: (context, i) {
          final d = days[i];
          final blocked = data.isBlocked(listing.id, d);
          return Container(
            width: 50,
            decoration: ShapeDecoration(
              color: blocked
                  ? theme.colorScheme.errorContainer
                  : theme.colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: blocked
                      ? theme.colorScheme.error
                      : theme.colorScheme.outlineVariant,
                ),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  Fmt.weekdayShort(d),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: blocked
                        ? theme.colorScheme.error
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  '${d.day}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _EstimateCard extends StatelessWidget {
  const _EstimateCard({
    required this.listing,
    required this.estimate,
    required this.quantity,
    required this.distanceKm,
    required this.refRow,
  });

  final Listing listing;
  final Estimate estimate;
  final double quantity;
  final double distanceKm;
  final PriceReference refRow;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final qtyLabel = switch (listing.rateUnit) {
      RateUnit.acre => '${Fmt.km(quantity)} ${l.farmAcreageSuffix}',
      RateUnit.hour => '${Fmt.km(quantity)} ${l.bookingHours}',
      RateUnit.day => '${Fmt.km(quantity)} ${l.bookingDays}',
    };

    double amountOf(String key) {
      final matches =
          estimate.lines.where((x) => x.label == key).toList();
      return matches.isEmpty ? 0 : matches.first.amount;
    }

    final hasTravel = estimate.lines.any((EstimateLine x) => x.label == 'travel');
    final hasOperator =
        estimate.lines.any((EstimateLine x) => x.label == 'operator');
    final hasFuel = estimate.lines.any((EstimateLine x) => x.label == 'fuel');

    final rows = <KeyValueRow>[
      KeyValueRow(
        label: l.estimateBase(qtyLabel, Fmt.inr(listing.rate)),
        value: Fmt.inr(amountOf('base')),
      ),
      if (hasTravel)
        KeyValueRow(
          label: l.estimateTravel(
            Fmt.km(distanceKm),
            Fmt.inr(listing.travelRatePerKm),
          ),
          value: Fmt.inr(amountOf('travel')),
        ),
      if (hasOperator)
        KeyValueRow(
          label: l.estimateOperator,
          value: Fmt.inr(amountOf('operator')),
        ),
      if (hasFuel)
        KeyValueRow(
          label: l.estimateFuel,
          value: Fmt.inr(amountOf('fuel')),
        ),
      KeyValueRow(
        label: l.estimatePlatform,
        value: Fmt.inr(amountOf('platform')),
      ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...rows,
            const Divider(height: 18),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l.estimateRange(
                      Fmt.inr(estimate.min),
                      Fmt.inr(estimate.max),
                    ),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                StatusChip(label: l.listingEstimate, tone: StatusTone.positive),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              l.estimateRangeNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
            if (refRow.typicalMax > 0) ...[
              const SizedBox(height: 8),
              Text(
                l.estimateTypical(
                  categoryName(l, listing.category),
                  Fmt.inr(refRow.typicalMin),
                  Fmt.inr(refRow.typicalMax),
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    review.farmerName,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                StarRow(value: review.rating.toDouble(), size: 12),
              ],
            ),
            if (review.comment != null && review.comment!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                review.comment!,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
              ),
            ],
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  Fmt.dateShort(review.createdAt),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: ShapeDecoration(
                    color: theme.colorScheme.secondaryContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text(
                    l.verifiedBooking,
                    style: theme.textTheme.labelSmall,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../core/utils/fmt.dart';
import '../../data/models/enums.dart';
import '../../data/services/ranking_service.dart';
import '../../shared/ui/listing_cover.dart';
import '../../shared/ui/stars.dart';

/// Builds the one-line explanation required by FR-US-03, composed from
/// ranking facts: distance, price against the result set, rating history.
String reasonLine(RankedResult r, AppLocalizations l) {
  final parts = <String>[];
  for (final reason in r.reasonParts) {
    switch (reason.kind) {
      case RankReasonKind.distance:
        if (r.distanceKm <= 6) {
          parts.add(l.rankReasonClose);
        } else {
          parts.add(l.rankDistance(KmFormat.km(r.distanceKm)));
        }
      case RankReasonKind.price:
        parts.add(l.rankReasonCheap(reason.pct ?? '0'));
      case RankReasonKind.rating:
        parts.add(l.rankReasonRate((reason.rating ?? 0).toStringAsFixed(1)));
      case RankReasonKind.jobs:
        parts.add(l.rankReasonJobs(reason.jobs ?? 0));
      case RankReasonKind.suitability:
        break;
    }
  }
  // Prefer the PRD phrasing: distance first, then price, then rating.
  return parts.take(3).join(', ');
}

class KmFormat {
  static String km(double v) => v == v.roundToDouble()
      ? v.round().toString()
      : v.toStringAsFixed(1);
}

/// Compact and expanded result card.
class ResultCard extends StatelessWidget {
  const ResultCard({
    super.key,
    required this.result,
    required this.rank,
    this.onTap,
    this.showScoreBadge = true,
  });

  final RankedResult result;
  final int rank;
  final VoidCallback? onTap;
  final bool showScoreBadge;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final listing = result.listing;
    final distance = KmFormat.km(result.distanceKm);

    final rate = switch (listing.rateUnit) {
      RateUnit.acre => l.listingRatePerAcre(Fmt.inr(listing.rate)),
      RateUnit.day => l.listingRatePerDay(Fmt.inr(listing.rate)),
      RateUnit.hour => l.listingRatePerHour(Fmt.inr(listing.rate)),
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListingCover(
                background: listing.category.coverColor,
                icon: listing.category.icon,
                title: result.provider.displayName,
                height: 78,
                width: 78,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            listing.title,
                            style: theme.textTheme.titleSmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (rank == 1 && showScoreBadge)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 3),
                            decoration: ShapeDecoration(
                              color: theme.colorScheme.primaryContainer,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            child: Text(
                              l.recommended,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      result.provider.displayName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    StarRow(
                      value: result.provider.rating,
                      count: result.provider.ratingCount,
                      size: 12,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        PriceTag(text: rate),
                        DistanceTag(text: l.rankDistance(distance)),
                        if (result.badges.contains(RankBadge.newProvider))
                          const MetaTag(text: 'NEW', outlined: true),
                        if (result.badges.contains(RankBadge.higherThanUsual))
                          const MetaTag(text: 'HIGH', outlined: true),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      reasonLine(result, l),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PriceTag extends StatelessWidget {
  const PriceTag({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class DistanceTag extends StatelessWidget {
  const DistanceTag({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class MetaTag extends StatelessWidget {
  const MetaTag({
    super.key,
    required this.text,
    this.outlined = false,
  });

  final String text;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: BorderSide(color: theme.colorScheme.outline),
        ),
      ),
      child: Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

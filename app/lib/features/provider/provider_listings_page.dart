import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/utils/fmt.dart';
import '../../core/utils/labels.dart';
import '../../data/models/enums.dart';
import '../../data/models/listing.dart';
import '../../data/providers.dart';
import '../../shared/ui/common.dart';
import '../../shared/ui/listing_cover.dart';

/// Provider listings manager (PRD FR-L1): every listing the signed-in
/// provider owns, with an active/paused toggle and a link to the full form.
class ProviderListingsPage extends ConsumerWidget {
  const ProviderListingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);
    // myListings is unmodifiable, so sort a copy rather than the getter value.
    final listings = [...data.myListings]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      appBar: AppBar(
        title: Text(l.navListings),
        actions: [
          IconButton(
            tooltip: l.listingCreate,
            icon: const Icon(Icons.add_rounded),
            onPressed: () => context.push(P.listingForm),
          ),
        ],
      ),
      body: listings.isEmpty
          ? EmptyState(
              icon: Icons.inventory_2_outlined,
              title: l.navListings,
              message: l.providerNoListings,
              actionLabel: l.listingCreate,
              onAction: () => context.push(P.listingForm),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
              children: [
                for (var i = 0; i < listings.length; i++)
                  _ListingCard(
                    listing: listings[i],
                    onToggle: (active) =>
                        data.setListingActive(listings[i], active),
                  )
                      .animate(delay: 40.ms * i.clamp(0, 6))
                      .fadeIn(duration: 180.ms),
                const SizedBox(height: 8),
                Text(
                  l.availabilityNote,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
      );
  }
}

class _ListingCard extends ConsumerWidget {
  const _ListingCard({required this.listing, required this.onToggle});

  final Listing listing;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final rateLine = switch (listing.rateUnit) {
      RateUnit.hour => l.listingRatePerHour(Fmt.inr(listing.rate)),
      RateUnit.acre => l.listingRatePerAcre(Fmt.inr(listing.rate)),
      RateUnit.day => l.listingRatePerDay(Fmt.inr(listing.rate)),
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          children: [
            Row(
              children: [
                ListingCover(
                  background: listing.category.coverColor,
                  icon: listing.category.icon,
                  title: listing.title,
                  height: 48,
                  width: 48,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listing.title,
                        style: theme.textTheme.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$rateLine  -  ${categoryName(l, listing.category)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Switch(
                  value: listing.isActive,
                  activeTrackColor: theme.colorScheme.primary,
                  onChanged: (v) => onToggle(v),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                StatusChip(
                  label: listing.isActive ? l.listingActive : l.listingPaused,
                  tone:
                      listing.isActive ? StatusTone.positive : StatusTone.neutral,
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => context.push(
                    '${P.listingForm}?id=${Uri.encodeComponent(listing.id)}',
                  ),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: Text(l.listingEdit),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

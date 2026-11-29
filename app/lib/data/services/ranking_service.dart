import '../models/enums.dart';
import '../models/entities.dart';
import '../models/listing.dart';

/// A ranked search result with the reason line required by FR-US-03: each
/// result carries a short, explainable justification for its position.
class RankedResult {
  const RankedResult({
    required this.listing,
    required this.provider,
    required this.distanceKm,
    required this.score,
    required this.reasonParts,
    required this.badges,
  });

  final Listing listing;
  final ProviderInfo provider;
  final double distanceKm;
  final double score; // 0 to 100

  /// Keys consumed by the UI to compose the explanation sentence(s):
  /// distance, price, reliability, suitability facts, plus applicable badges.
  final List<RankReason> reasonParts;
  final List<RankBadge> badges;
}

enum RankReasonKind { distance, price, rating, jobs, suitability }

class RankReason {
  const RankReason(this.kind, {this.km, this.pct, this.rating, this.jobs});
  final RankReasonKind kind;
  final double? km;
  final String? pct;
  final double? rating;
  final int? jobs;
}

enum RankBadge { newProvider, higherThanUsual, verified }

/// Weighted ranking with configurable weights (PRD 6.5A):
/// distance 30, price 25, reliability 25, suitability 20.
class RankingService {
  const RankingService({
    this.distanceWeight = 0.30,
    this.priceWeight = 0.25,
    this.reliabilityWeight = 0.25,
    this.suitabilityWeight = 0.20,
  });

  final double distanceWeight;
  final double priceWeight;
  final double reliabilityWeight;
  final double suitabilityWeight;

  /// Scores one candidate in the context of all candidates.
  RankedResult rank({
    required Listing listing,
    required ProviderInfo provider,
    required double distanceKm,
    required int searchRadiusKm,
    required double estimatedTotal,
    required double bestTotal,
    required double worstTotal,
    required ServiceCategory operation,
    required double quantity,
  }) {
    final maxRadius = searchRadiusKm.clamp(1, 100);
    // Distance: closer is better, normalised 0 km to the search radius.
    final distanceScore = (1 - (distanceKm / maxRadius).clamp(0.0, 1.0)) * 100;

    // Price: lower estimated total is better, normalised against other
    // results in this result set.
    final span = (worstTotal - bestTotal).clamp(1.0, double.infinity);
    final priceScore =
        (1 - ((estimatedTotal - bestTotal) / span).clamp(0.0, 1.0)) * 100;

    // Reliability: rating history, neutral 60 for new providers.
    final reliabilityScore = provider.reliabilityScore * 100;

    // Suitability: primary category match is full; extra supported
    // categories count as usable but not ideal.
    final suitabilityScore = switch (listing.category) {
      _ when listing.category == operation => 100.0,
      _ when listing.supports(operation) => 70.0,
      _ => 40.0,
    };

    final total = distanceScore * distanceWeight +
        priceScore * priceWeight +
        reliabilityScore * reliabilityWeight +
        suitabilityScore * suitabilityWeight;

    final reasons = <RankReason>[];
    if (distanceKm <= 6) {
      reasons.add(RankReason(RankReasonKind.distance, km: distanceKm));
    }
    // Below average price by more than 5 percent, comparing to the set span.
    final avgTotal = (bestTotal + worstTotal) / 2;
    if (estimatedTotal < avgTotal * 0.95) {
      final pct = (((avgTotal - estimatedTotal) / avgTotal) * 100).round();
      reasons.add(
        RankReason(RankReasonKind.price, pct: '$pct'),
      );
    }
    if (provider.rating >= 4.5) {
      reasons.add(RankReason(RankReasonKind.rating, rating: provider.rating));
    }
    if (provider.jobsCompleted >= 10) {
      reasons.add(RankReason(RankReasonKind.jobs, jobs: provider.jobsCompleted));
    }
    if (distanceScore >= 80) {
      // Close ones always mention distance even above 6 km.
      reasons.add(RankReason(RankReasonKind.distance, km: distanceKm));
    }

    final badges = <RankBadge>[
      if (provider.isNew) RankBadge.newProvider,
      if (provider.rating >= 4.5 && provider.ratingCount >= 8) RankBadge.verified,
    ];

    return RankedResult(
      listing: listing,
      provider: provider,
      distanceKm: distanceKm,
      score: total.clamp(0, 100),
      reasonParts: reasons,
      badges: badges,
    );
  }
}

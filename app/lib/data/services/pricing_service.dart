import '../models/entities.dart';
import '../models/enums.dart';
import '../models/listing.dart';
import '../seed_data.dart';

/// Result of the fair-price estimator (PRD section 6.5B). A range is shown,
/// never a single number, with the breakdown spelled out line by line.
class EstimateLine {
  const EstimateLine({required this.label, required this.amount});
  final String label;
  final double amount;
}

class Estimate {
  const Estimate({
    required this.lines,
    required this.min,
    required this.max,
    required this.typicalMin,
    required this.typicalMax,
  });

  final List<EstimateLine> lines;
  final double min;
  final double max;
  final double typicalMin;
  final double typicalMax;
}

/// Computes cost as: base rate x quantity, plus travel, plus operator and
/// fuel charges when excluded, plus platform fee. Range is estimate plus or
/// minus 10 percent for field conditions.
class PricingService {
  const PricingService();

  double platformFee(double subtotal) {
    final fee = subtotal * platformFeeRate;
    return fee < platformFeeFlat ? platformFeeFlat : fee.roundToDouble();
  }

  /// Quantity in the listing's native unit for the entered values.
  double quantityFor({
    required RateUnit unit,
    double? acres,
    int? hours,
    int? days,
  }) => switch (unit) {
        RateUnit.acre => acres ?? 0,
        RateUnit.hour => (hours ?? 0).toDouble(),
        RateUnit.day => (days ?? 0).toDouble(),
      };

  Estimate estimate({
    required Listing listing,
    required double distanceKm,
    required double quantity,
  }) {
    final subtotal = (listing.rate * quantity).roundToDouble();
    final travel = distanceKm <= 0
        ? 0.0
        : (distanceKm * listing.travelRatePerKm).roundToDouble();
    final operator =
        listing.operatorIncluded || listing.type == ListingType.labour
            ? 0.0
            : operatorChargePerDay;
    final fuel = listing.fuelIncluded || listing.type == ListingType.labour
        ? 0.0
        : fuelChargePerHour * quantity;
    final fee = platformFee(subtotal + travel);

    final total = subtotal + travel + operator + fuel + fee;
    final ref = priceReferences.firstWhere(
      (r) => r.category == listing.category,
      orElse: () => PriceReference(
          category: listing.category,
          typicalMin: 0,
          typicalMax: 0,
          unit: listing.rateUnit),
    );

    return Estimate(
      lines: [
        EstimateLine(label: 'base', amount: subtotal),
        if (travel > 0) EstimateLine(label: 'travel', amount: travel),
        if (operator > 0) EstimateLine(label: 'operator', amount: operator),
        if (fuel > 0) EstimateLine(label: 'fuel', amount: fuel),
        EstimateLine(label: 'platform', amount: fee),
      ],
      min: (total * 0.9).roundToDouble(),
      max: (total * 1.1).roundToDouble(),
      typicalMin: ref.typicalMin,
      typicalMax: ref.typicalMax,
    );
  }

  /// Cancellation refund share by how far ahead of the job the booking was
  /// cancelled and whether the provider had accepted (PRD 6.4 rules).
  double refundShare({
    required bool accepted,
    required Duration beforeJobStart,
  }) {
    if (!accepted) return 1.0;
    if (beforeJobStart > const Duration(hours: 24)) return 0.8;
    return 0.5;
  }
}

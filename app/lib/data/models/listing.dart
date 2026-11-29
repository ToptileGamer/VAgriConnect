import 'enums.dart';

/// Provider listing: machinery item or labour team (PRD FR-L1).
class Listing {
  const Listing({
    required this.id,
    required this.providerId,
    required this.type,
    required this.category,
    required this.title,
    required this.rate,
    required this.rateUnit,
    required this.travelRatePerKm,
    required this.serviceRadiusKm,
    required this.isActive,
    required this.createdAt,
    this.model,
    this.skills,
    this.operatorIncluded = true,
    this.fuelIncluded = true,
    this.workerCount = 0,
    this.categories,
  });

  final String id;
  final String providerId;
  final ListingType type;
  final ServiceCategory category;

  final String title;
  final double rate;
  final RateUnit rateUnit;

  /// Extra cost per kilometre from the provider's base location to the farm.
  final double travelRatePerKm;
  final int serviceRadiusKm;
  final bool isActive;

  final String? model;
  final String? skills;
  final bool operatorIncluded;
  final bool fuelIncluded;
  final int workerCount;

  /// Additional operations this machinery handles apart from [category],
  /// used by suitability scoring. Null means only the primary category.
  final List<ServiceCategory>? categories;

  final DateTime createdAt;

  bool supports(ServiceCategory operation) =>
      category == operation || categories?.contains(operation) == true;

  String? get modelOrSkills => type == ListingType.machinery ? model : skills;

  Listing copyWith({
    String? id,
    String? providerId,
    ListingType? type,
    ServiceCategory? category,
    String? title,
    double? rate,
    RateUnit? rateUnit,
    double? travelRatePerKm,
    int? serviceRadiusKm,
    bool? isActive,
    String? model,
    String? skills,
    bool? operatorIncluded,
    bool? fuelIncluded,
    int? workerCount,
    List<ServiceCategory>? categories,
    bool clearModel = false,
    bool clearSkills = false,
    bool clearCategories = false,
  }) => Listing(
        id: id ?? this.id,
        providerId: providerId ?? this.providerId,
        type: type ?? this.type,
        category: category ?? this.category,
        title: title ?? this.title,
        rate: rate ?? this.rate,
        rateUnit: rateUnit ?? this.rateUnit,
        travelRatePerKm: travelRatePerKm ?? this.travelRatePerKm,
        serviceRadiusKm: serviceRadiusKm ?? this.serviceRadiusKm,
        isActive: isActive ?? this.isActive,
        model: clearModel ? null : (model ?? this.model),
        skills: clearSkills ? null : (skills ?? this.skills),
        operatorIncluded: operatorIncluded ?? this.operatorIncluded,
        fuelIncluded: fuelIncluded ?? this.fuelIncluded,
        workerCount: workerCount ?? this.workerCount,
        categories:
            clearCategories ? null : (categories ?? this.categories),
        createdAt: createdAt,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'providerId': providerId,
        'type': type.name,
        'category': category.name,
        'title': title,
        'rate': rate,
        'rateUnit': rateUnit.name,
        'travelRatePerKm': travelRatePerKm,
        'serviceRadiusKm': serviceRadiusKm,
        'isActive': isActive,
        if (model != null) 'model': model,
        if (skills != null) 'skills': skills,
        'operatorIncluded': operatorIncluded,
        'fuelIncluded': fuelIncluded,
        'workerCount': workerCount,
        if (categories != null)
          'categories': categories!.map((c) => c.name).toList(),
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  static Listing fromMap(Map<String, Object?> m) => Listing(
        id: m['id']! as String,
        providerId: m['providerId']! as String,
        type: ListingType.values.byName(m['type']! as String),
        category: ServiceCategory.values.byName(m['category']! as String),
        title: m['title']! as String,
        rate: (m['rate']! as num).toDouble(),
        rateUnit: RateUnit.values.byName(m['rateUnit']! as String),
        travelRatePerKm: (m['travelRatePerKm']! as num).toDouble(),
        serviceRadiusKm: (m['serviceRadiusKm']! as num).toInt(),
        isActive: (m['isActive']! as bool?) ?? true,
        model: m['model'] as String?,
        skills: m['skills'] as String?,
        operatorIncluded: (m['operatorIncluded'] as bool?) ?? true,
        fuelIncluded: (m['fuelIncluded'] as bool?) ?? true,
        workerCount: (m['workerCount'] as num?)?.toInt() ?? 0,
        categories: (m['categories'] as List<Object?>?)
            ?.whereType<String>()
            .map(ServiceCategory.values.byName)
            .toList(),
        createdAt:
            DateTime.fromMillisecondsSinceEpoch(m['createdAt']! as int),
      );
}

/// One blocked or booked date on a listing's calendar (PRD FR-L2).
class AvailabilityBlock {
  const AvailabilityBlock({
    required this.listingId,
    required this.date,
    required this.reason,
  });

  final String listingId;
  final DateTime date;

  /// 'blocked' dates are set by the provider, 'booked' by the system.
  final String reason;

  Map<String, Object?> toMap() => {
        'listingId': listingId,
        'date': '${date.year}-${date.month}-${date.day}',
        'reason': reason,
      };

  static AvailabilityBlock fromMap(Map<String, Object?> m) => AvailabilityBlock(
        listingId: m['listingId']! as String,
        date: DateTime.parse('${m['date']}'),
        reason: m['reason'] as String? ?? 'blocked',
      );
}

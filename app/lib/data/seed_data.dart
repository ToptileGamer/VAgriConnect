/// Pilot-district seed data for the Tumakuru district demo. Villages,
/// providers, rates and reference prices stand in for the backend seed the
/// PRD describes in section 3. Rates are realistic per-acre and per-day
/// values for Karnataka.
library;

import 'dart:math';

import 'models/enums.dart';
import 'models/entities.dart';
import 'models/listing.dart';

class PilotVillage {
  const PilotVillage(this.name, this.lat, this.lng);
  final String name;
  final double lat;
  final double lng;
}

/// Approximate village-centre coordinates across Tumakuru district.
const pilotVillages = <PilotVillage>[
  PilotVillage('Tumakuru', 13.3392, 77.1008),
  PilotVillage('Kunigal', 13.0245, 77.0269),
  PilotVillage('Gubbi', 13.3942, 76.9556),
  PilotVillage('Turuvekere', 13.2646, 76.9568),
  PilotVillage('Koratagere', 13.3065, 77.2935),
  PilotVillage('Sira', 13.7470, 77.1050),
  PilotVillage('Madhugiri', 13.6606, 77.2126),
  PilotVillage('Pavagada', 14.0812, 77.2826),
  PilotVillage('Tiptur', 13.2618, 76.4790),
  PilotVillage('Chikkanayakanahalli', 13.4006, 76.8815),
];

PilotVillage villageByName(String name) => pilotVillages.firstWhere(
      (v) => v.name == name,
      orElse: () => pilotVillages.first,
    );

/// Distance in kilometres between two coordinates (haversine).
double distanceKm(double lat1, double lng1, double lat2, double lng2) {
  const r = 6371.0;
  final dLat = _rad(lat2 - lat1);
  final dLng = _rad(lng2 - lng1);
  final a = sin(dLat / 2) * sin(dLat / 2) +
      cos(_rad(lat1)) * cos(_rad(lat2)) * sin(dLng / 2) * sin(dLng / 2);
  return 2 * r * atan2(sqrt(a), sqrt(1 - a));
}

double _rad(double deg) => deg * pi / 180;

/// Typical local rates used by the fair-price estimator. These are the
/// 'typical local rate' reference rows of PRD section 6.5B for the pilot
/// district.
const priceReferences = <PriceReference>[
  PriceReference(
      category: ServiceCategory.ploughing,
      typicalMin: 700,
      typicalMax: 1200,
      unit: RateUnit.acre),
  PriceReference(
      category: ServiceCategory.tillage,
      typicalMin: 600,
      typicalMax: 1000,
      unit: RateUnit.acre),
  PriceReference(
      category: ServiceCategory.harvesting,
      typicalMin: 1800,
      typicalMax: 2800,
      unit: RateUnit.acre),
  PriceReference(
      category: ServiceCategory.spraying,
      typicalMin: 350,
      typicalMax: 600,
      unit: RateUnit.acre),
  PriceReference(
      category: ServiceCategory.transport,
      typicalMin: 900,
      typicalMax: 1600,
      unit: RateUnit.day),
  PriceReference(
      category: ServiceCategory.sowing,
      typicalMin: 600,
      typicalMax: 1000,
      unit: RateUnit.acre),
  PriceReference(
      category: ServiceCategory.irrigation,
      typicalMin: 500,
      typicalMax: 900,
      unit: RateUnit.acre),
  PriceReference(
      category: ServiceCategory.labour,
      typicalMin: 400,
      typicalMax: 550,
      unit: RateUnit.day),
];

const platformFeeFlat = 20.0; // rupees, minimum per booking
const platformFeeRate = 0.02; // 2 percent on top of the minimum
const operatorChargePerDay = 500.0; // charged when operator excluded
const fuelChargePerHour = 120.0; // charged when fuel excluded

DateTime _day(int offset) =>
    DateTime.now().add(Duration(days: offset)).copyWith(
      hour: 0,
      minute: 0,
      second: 0,
      millisecond: 0,
      microsecond: 0,
    );

class SeedProvider {
  const SeedProvider(
    this.id,
    this.displayName,
    this.village,
    this.radius,
    this.rating,
    this.ratingCount,
    this.jobs,
  );
  final String id;
  final String displayName;
  final String village;
  final int radius;
  final double rating;
  final int ratingCount;
  final int jobs;
}

const _seedProviders = <SeedProvider>[
  SeedProvider('p1', 'Ravi Tractor Works', 'Tumakuru', 15, 4.6, 24, 31),
  SeedProvider('p2', 'Basavaraj Agri Services', 'Gubbi', 12, 4.2, 14, 18),
  SeedProvider('p3', 'Sahana Agro Services', 'Kunigal', 10, 4.7, 9, 12),
  SeedProvider('p4', 'Prakash Transport Trolley', 'Turuvekere', 18, 4.4, 31, 44),
  SeedProvider('p5', 'Nagaraj Combine Harvester', 'Sira', 25, 4.8, 11, 14),
  SeedProvider('p6', 'Chandrashekar Labour Team', 'Madhugiri', 12, 4.5, 19, 37),
  SeedProvider('p7', 'Rahman Tractor and Rotavator', 'Koratagere', 14, 4.1, 8, 9),
  SeedProvider('p8', 'Manik Power Sprayers', 'Tiptur', 12, 4.3, 6, 8),
  SeedProvider('p9', 'Siri Farm Labour Group', 'Chikkanayakanahalli', 10, 4.9, 3, 2),
  SeedProvider('p10', 'Dinesh Seed Drill Works', 'Pavagada', 20, 0, 0, 1),
];

class SeedListing {
  const SeedListing(
    this.id,
    this.providerId,
    this.category,
    this.title,
    this.rate,
    this.rateUnit,
    this.travelPerKm,
    this.radius, {
    this.model,
    this.skills,
    this.operatorIncluded = true,
    this.fuelIncluded = true,
    this.workerCount = 0,
    this.extraCategories = const [],
  });
  final String id;
  final String providerId;
  final ServiceCategory category;
  final String title;
  final double rate;
  final RateUnit rateUnit;
  final double travelPerKm;
  final int radius;
  final String? model;
  final String? skills;
  final bool operatorIncluded;
  final bool fuelIncluded;
  final int workerCount;
  final List<ServiceCategory> extraCategories;
}

const _seedListings = <SeedListing>[
  SeedListing('l1', 'p1', ServiceCategory.ploughing,
      'Mahindra 475 DI with plough', 950, RateUnit.acre, 90, 15,
      model: 'Mahindra 475 DI',
      extraCategories: [ServiceCategory.tillage]),
  SeedListing('l2', 'p1', ServiceCategory.tillage, 'Rotavator 5 feet', 820,
      RateUnit.acre, 90, 15, model: '5 ft rotavator attachment'),
  SeedListing('l3', 'p2', ServiceCategory.ploughing,
      'John Deere 5310 mouldboard plough', 1100, RateUnit.acre, 100, 12,
      model: 'John Deere 5310'),
  SeedListing('l4', 'p3', ServiceCategory.spraying,
      'Boom sprayer 400 L, tractor mounted', 480, RateUnit.acre, 100, 10,
      model: 'Aspee AS-400', fuelIncluded: false),
  SeedListing('l5', 'p3', ServiceCategory.labour,
      'Weeding and sowing team', 500, RateUnit.day, 0, 10,
      skills: 'weeding, sowing, mulching', workerCount: 6),
  SeedListing('l6', 'p4', ServiceCategory.transport,
      'Tractor trolley, up to 5 ton load', 1200, RateUnit.day, 60, 18,
      model: '5 ton tipping trolley'),
  SeedListing('l7', 'p5', ServiceCategory.harvesting,
      'Paddy combine harvester', 2400, RateUnit.acre, 150, 25,
      model: 'Kartar 4000', fuelIncluded: false),
  SeedListing('l8', 'p6', ServiceCategory.labour, 'Harvest and loading team',
      480, RateUnit.day, 0, 12,
      skills: 'harvesting, loading, threshing', workerCount: 8),
  SeedListing('l9', 'p7', ServiceCategory.tillage,
      'Sonalika 745 rotavator service', 880, RateUnit.acre, 85, 14,
      model: 'Sonalika Worldtrac 745'),
  SeedListing('l10', 'p8', ServiceCategory.spraying,
      'Power sprayer with operator', 380, RateUnit.acre, 70, 12,
      model: 'Honda power sprayer'),
  SeedListing('l11', 'p9', ServiceCategory.labour,
      'Transplanting and weeding group', 520, RateUnit.day, 0, 10,
      skills: 'transplanting, weeding', workerCount: 12),
  SeedListing('l12', 'p10', ServiceCategory.sowing,
      'Seed drill for groundnut and ragi', 780, RateUnit.acre, 110, 20,
      model: 'VST seed drill'),
  SeedListing('l13', 'p10', ServiceCategory.ploughing,
      'Cultivator ploughing', 900, RateUnit.acre, 110, 20,
      model: '9 tine cultivator'),
];

const _seedReviews = <Map<String, Object?>>[
  {
    'id': 'sr1',
    'listingId': 'l1',
    'farmerName': 'Ramesh N',
    'rating': 5,
    'comment': 'Came on the agreed morning with the full plough set. Clean work.',
    'daysAgo': 9,
  },
  {
    'id': 'sr2',
    'listingId': 'l1',
    'farmerName': 'Geetha S',
    'rating': 4,
    'comment': 'Good rate for 4 acres. Arrived an hour late on the second day.',
    'daysAgo': 21,
  },
  {
    'id': 'sr3',
    'listingId': 'l2',
    'farmerName': 'Madhusudan R',
    'rating': 5,
    'comment': 'Rotavator finish was even across the plot.',
    'daysAgo': 16,
  },
  {
    'id': 'sr4',
    'listingId': 'l4',
    'farmerName': 'Shivanna K',
    'rating': 5,
    'comment': 'Covered 6 acres of cotton the same day.',
    'daysAgo': 6,
  },
  {
    'id': 'sr5',
    'listingId': 'l7',
    'farmerName': 'Fathima B',
    'rating': 5,
    'comment': 'Threshing losses were low. Operator knew the machine well.',
    'daysAgo': 12,
  },
  {
    'id': 'sr6',
    'listingId': 'l8',
    'farmerName': 'Nagesh P',
    'rating': 4,
    'comment': 'Team of 8, finished loading neatly. Bring drinking water for them.',
    'daysAgo': 25,
  },
  {
    'id': 'sr7',
    'listingId': 'l10',
    'farmerName': 'Rajendran M',
    'rating': 4,
    'comment': 'Sprayer fine. Fuel was extra as listed.',
    'daysAgo': 18,
  },
];

/// Sample review rows for a listing, dated backwards from today. These are
/// stand-ins for the backend seed used in the demo. New reviews are created
/// by actual completed bookings in the app and carry the Verified tag.
List<Review> seedReviewsByListing(String listingId) {
  return _seedReviews
      .where((r) => r['listingId'] == listingId)
      .map((r) => Review(
            id: r['id']! as String,
            // Synthetic seeded booking ids; never collide with app ids.
            bookingId: 'seed-${r['id']}',
            farmerName: r['farmerName']! as String,
            rating: r['rating']! as int,
            comment: r['comment'] as String,
            createdAt: _day(-(r['daysAgo']! as int)),
          ))
      .toList();
}

/// Build the demo listing dataset, keyed as a flat list.
List<Listing> seedListings() {
  final now = DateTime.now();
  return _seedListings.map((l) {
    return Listing(
      id: l.id,
      providerId: l.providerId,
      type: l.category.isLabour ? ListingType.labour : ListingType.machinery,
      category: l.category,
      title: l.title,
      rate: l.rate,
      rateUnit: l.rateUnit,
      travelRatePerKm: l.travelPerKm,
      serviceRadiusKm: l.radius,
      isActive: true,
      model: l.model,
      skills: l.skills,
      operatorIncluded: l.operatorIncluded,
      fuelIncluded: l.fuelIncluded,
      workerCount: l.workerCount,
      categories: l.extraCategories.isEmpty ? null : l.extraCategories,
      createdAt: now,
    );
  }).toList();
}

/// Build the demo provider profiles.
List<ProviderInfo> seedProviders() => _seedProviders.map((p) {
      final village = villageByName(p.village);
      return ProviderInfo(
        id: p.id,
        displayName: p.displayName,
        baseVillage: p.village,
        baseLat: village.lat,
        baseLng: village.lng,
        serviceRadiusKm: p.radius,
        rating: p.rating,
        ratingCount: p.ratingCount,
        jobsCompleted: p.jobs,
      );
    }).toList();

/// Availability blocks: a handful of practical out-of-service dates spread
/// over the coming weeks, so date validation and calendars are demonstrable.
List<AvailabilityBlock> seedAvailability() {
  final blocks = <AvailabilityBlock>[];
  final pattern = <String, List<int>>{
    'l1': [2, 3, 11],
    'l2': [1, 2, 3],
    'l4': [0], // out for nozzle repair today
    'l6': [5, 6],
    'l7': [1, 4, 8],
    'l12': [2],
  };
  pattern.forEach((listingId, offsets) {
    for (final o in offsets) {
      blocks.add(
        AvailabilityBlock(listingId: listingId, date: _day(o), reason: 'blocked'),
      );
    }
  });
  return blocks;
}

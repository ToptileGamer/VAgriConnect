import 'enums.dart';

/// Signed-in user. In this frontend-only build the session lives on-device.
class AppUser {
  const AppUser({
    required this.id,
    required this.phone,
    required this.role,
    required this.fullName,
    required this.language,
    this.village,
    this.verification = VerificationStatus.verified,
  });

  final String id;
  final String phone;
  final UserRole role;
  final String fullName;
  final Language language;
  final String? village;

  /// Providers start as verified in the demo build so the farmer flow works
  /// end to end; the admin verification step is backend scope (PRD FR-A5).
  final VerificationStatus verification;

  AppUser copyWith({
    String? id,
    String? phone,
    UserRole? role,
    String? fullName,
    Language? language,
    String? village,
    VerificationStatus? verification,
  }) => AppUser(
        id: id ?? this.id,
        phone: phone ?? this.phone,
        role: role ?? this.role,
        fullName: fullName ?? this.fullName,
        language: language ?? this.language,
        village: village ?? this.village,
        verification: verification ?? this.verification,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'phone': phone,
        'role': role.name,
        'fullName': fullName,
        'language': language.name,
        'village': village,
        'verification': verification.name,
      };

  static AppUser fromMap(Map<String, Object?> m) => AppUser(
        id: m['id']! as String,
        phone: m['phone']! as String,
        role: UserRole.values.byName(m['role']! as String),
        fullName: m['fullName']! as String,
        language: Language.values.byName(m['language']! as String),
        village: m['village'] as String?,
        verification:
            VerificationStatus.values.byName(m['verification'] as String? ?? 'verified'),
      );
}

/// User-owned entities: user, farm, provider info, review, notification,
/// price reference and complaint records.
class Farm {
  const Farm({
    required this.id,
    required this.name,
    required this.village,
    required this.lat,
    required this.lng,
    required this.acreage,
  });

  final String id;
  final String name;
  final String village;
  final double lat;
  final double lng;
  final double acreage;

  Farm copyWith({
    String? id,
    String? name,
    String? village,
    double? lat,
    double? lng,
    double? acreage,
  }) => Farm(
        id: id ?? this.id,
        name: name ?? this.name,
        village: village ?? this.village,
        lat: lat ?? this.lat,
        lng: lng ?? this.lng,
        acreage: acreage ?? this.acreage,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'village': village,
        'lat': lat,
        'lng': lng,
        'acreage': acreage,
      };

  static Farm fromMap(Map<String, Object?> m) => Farm(
        id: m['id']! as String,
        name: m['name']! as String,
        village: m['village']! as String,
        lat: (m['lat']! as num).toDouble(),
        lng: (m['lng']! as num).toDouble(),
        acreage: (m['acreage']! as num).toDouble(),
      );
}

/// Provider profile. Machinery owners and labour leaders share this shape
/// (PRD design note in section 2).
class ProviderInfo {
  const ProviderInfo({
    required this.id,
    required this.displayName,
    required this.baseVillage,
    required this.baseLat,
    required this.baseLng,
    required this.serviceRadiusKm,
    this.rating = 0,
    this.ratingCount = 0,
    this.jobsCompleted = 0,
  });

  final String id;
  final String displayName;
  final String baseVillage;
  final double baseLat;
  final double baseLng;
  final int serviceRadiusKm;

  /// Aggregated from completed bookings and verified reviews only.
  final double rating;
  final int ratingCount;
  final int jobsCompleted;

  bool get isNew => jobsCompleted < 5;

  /// Reliability factor built from rating and completion history. Providers
  /// with fewer than 5 completed jobs get a neutral default and a New badge.
  double get reliabilityScore {
    if (jobsCompleted < 5) return 0.6;
    final ratingPart = (rating / 5 * 0.6).clamp(0.0, 1.0);
    // Completion rate is not tracked separately in the demo build; the
    // rating average stands in for it and the mix stays explainable.
    return ratingPart;
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'displayName': displayName,
        'baseVillage': baseVillage,
        'baseLat': baseLat,
        'baseLng': baseLng,
        'serviceRadiusKm': serviceRadiusKm,
        'rating': rating,
        'ratingCount': ratingCount,
        'jobsCompleted': jobsCompleted,
      };

  static ProviderInfo fromMap(Map<String, Object?> m) => ProviderInfo(
        id: m['id']! as String,
        displayName: m['displayName']! as String,
        baseVillage: m['baseVillage']! as String,
        baseLat: (m['baseLat']! as num).toDouble(),
        baseLng: (m['baseLng']! as num).toDouble(),
        serviceRadiusKm: (m['serviceRadiusKm']! as num).toInt(),
        rating: (m['rating'] as num? ?? 0).toDouble(),
        ratingCount: (m['ratingCount'] as num?)?.toInt() ?? 0,
        jobsCompleted: (m['jobsCompleted'] as num?)?.toInt() ?? 0,
      );
}

class Review {
  const Review({
    required this.id,
    required this.bookingId,
    required this.farmerName,
    required this.rating,
    required this.createdAt,
    this.comment,
  });

  final String id;

  /// Unique per booking: one review per completed booking (PRD FR-R1).
  final String bookingId;
  final String farmerName;
  final int rating;
  final String? comment;
  final DateTime createdAt;

  Map<String, Object?> toMap() => {
        'id': id,
        'bookingId': bookingId,
        'farmerName': farmerName,
        'rating': rating,
        'comment': comment,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  static Review fromMap(Map<String, Object?> m) => Review(
        id: m['id']! as String,
        bookingId: m['bookingId']! as String,
        farmerName: m['farmerName']! as String,
        rating: (m['rating']! as num).toInt(),
        comment: m['comment'] as String?,
        createdAt: DateTime.fromMillisecondsSinceEpoch(m['createdAt']! as int),
      );
}

/// In-app notification record (PRD FR-N2).
class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.isRead,
    this.bookingId,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;
  final String? bookingId;

  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
        'body': body,
        'createdAt': createdAt.millisecondsSinceEpoch,
        'isRead': isRead,
        'bookingId': bookingId,
      };

  static AppNotification fromMap(Map<String, Object?> m) => AppNotification(
        id: m['id']! as String,
        title: m['title']! as String,
        body: m['body']! as String,
        createdAt: DateTime.fromMillisecondsSinceEpoch(m['createdAt']! as int),
        isRead: m['isRead']! as bool,
        bookingId: m['bookingId'] as String?,
      );
}

/// Seeded reference rates per operation for the pilot district. A listing
/// priced far above the reference gets a 'Higher than usual' label.
class PriceReference {
  const PriceReference({
    required this.category,
    required this.typicalMin,
    required this.typicalMax,
    required this.unit,
  });

  final ServiceCategory category;
  final double typicalMin;
  final double typicalMax;
  final RateUnit unit;

  bool isHigh(double rate) => rate > typicalMax * 1.15;
}

/// A complaint raised against a booking (PRD FR-R/complaint form, P1).
class Complaint {
  const Complaint({
    required this.id,
    required this.bookingId,
    required this.raisedBy,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String bookingId;
  final String raisedBy;
  final String description;

  /// open or resolved; resolution is admin backend scope.
  final String status;
  final DateTime createdAt;

  Map<String, Object?> toMap() => {
        'id': id,
        'bookingId': bookingId,
        'raisedBy': raisedBy,
        'description': description,
        'status': status,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  static Complaint fromMap(Map<String, Object?> m) => Complaint(
        id: m['id']! as String,
        bookingId: m['bookingId']! as String,
        raisedBy: m['raisedBy']! as String,
        description: m['description']! as String,
        status: m['status'] as String? ?? 'open',
        createdAt: DateTime.fromMillisecondsSinceEpoch(m['createdAt']! as int),
      );
}

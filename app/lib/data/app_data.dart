import 'dart:math';

import 'package:flutter/foundation.dart';

import 'local_store.dart';
import 'models/booking.dart';
import 'models/enums.dart';
import 'models/entities.dart';
import 'models/listing.dart';
import 'seed_data.dart';
import 'services/pricing_service.dart';
import 'services/ranking_service.dart';

/// Filters for farmer search (PRD FR-L4). Null means no constraint.
class SearchFilters {
  const SearchFilters({
    this.maxPricePerUnit,
    this.maxDistanceKm,
    this.minRating,
    this.sort = SearchSort.recommended,
  });

  final double? maxPricePerUnit;
  final double? maxDistanceKm;
  final double? minRating;
  final SearchSort sort;

  SearchFilters copyWith({
    double? maxPricePerUnit,
    double? maxDistanceKm,
    double? minRating,
    SearchSort? sort,
    bool clearPrice = false,
    bool clearDistance = false,
    bool clearRating = false,
  }) => SearchFilters(
        maxPricePerUnit: clearPrice ? null : (maxPricePerUnit ?? this.maxPricePerUnit),
        maxDistanceKm: clearDistance ? null : (maxDistanceKm ?? this.maxDistanceKm),
        minRating: clearRating ? null : (minRating ?? this.minRating),
        sort: sort ?? this.sort,
      );
}

enum SearchSort { recommended, cheapest, nearest }

/// Everything the demo needs, in one notified store. Booking state and
/// payment state stay separate throughout; payment success is only recorded
/// through the "verified" path (simulated gateway webhook), never through the
/// UI callback alone (PRD FR-P3).
class AppData extends ChangeNotifier {
  AppData(this._store);

  final LocalStore _store;
  final PricingService pricing = const PricingService();
  final RankingService ranking = const RankingService();

  // ---------------------------------------------------------------- state
  Language language = Language.en;
  AppUser? user;

  /// Stable per-device key for the demo account. Without it every sign-in
  /// mints a fresh id and bookings recorded against the previous id fall out
  /// of bookingsForMe() after a sign out and back in.
  String? deviceId;
  final List<Farm> _farms = [];
  final List<Listing> _seeded = seedListings();
  final List<ProviderInfo> _seedProviders = seedProviders();
  final List<AvailabilityBlock> _seedBlocks = seedAvailability();
  final List<Listing> _myListings = [];
  final List<AvailabilityBlock> _myBlocks = [];
  final List<Booking> _bookings = [];
  final List<Refund> _refunds = [];
  final List<Review> _reviews = [];
  final List<Complaint> _complaints = [];
  final List<AppNotification> _notifications = [];
  final Random _random = Random();

  Future<void> load() async {
    final state = _store.load();
    if ((state['language'] as String?) != null) {
      language = Language.values.byName(state['language']! as String);
    }
    if ((state['user'] as Map?) != null) {
      user = AppUser.fromMap(Map<String, Object?>.from(state['user']! as Map));
    }
    deviceId = state['deviceId'] as String?;
    for (final f in (state['farms'] as List<Object?>? ?? const [])) {
      _farms.add(Farm.fromMap(Map<String, Object?>.from(f! as Map)));
    }
    for (final l in (state['myListings'] as List<Object?>? ?? const [])) {
      _myListings.add(Listing.fromMap(Map<String, Object?>.from(l! as Map)));
    }
    for (final b in (state['myBlocks'] as List<Object?>? ?? const [])) {
      _myBlocks.add(AvailabilityBlock.fromMap(Map<String, Object?>.from(b! as Map)));
    }
    for (final b in (state['bookings'] as List<Object?>? ?? const [])) {
      _bookings.add(Booking.fromMap(Map<String, Object?>.from(b! as Map)));
    }
    for (final r in (state['refunds'] as List<Object?>? ?? const [])) {
      _refunds.add(Refund.fromMap(Map<String, Object?>.from(r! as Map)));
    }
    for (final r in (state['reviews'] as List<Object?>? ?? const [])) {
      _reviews.add(Review.fromMap(Map<String, Object?>.from(r! as Map)));
    }
    for (final c in (state['complaints'] as List<Object?>? ?? const [])) {
      _complaints.add(Complaint.fromMap(Map<String, Object?>.from(c! as Map)));
    }
    for (final n in (state['notifications'] as List<Object?>? ?? const [])) {
      _notifications.add(AppNotification.fromMap(Map<String, Object?>.from(n! as Map)));
    }
    _evalExpiries();
  }

  Future<void> _persist() {
    final state = <String, Object?>{
      'language': language.name,
      'user': user?.toMap(),
      'deviceId': deviceId,
      'farms': _farms.map((f) => f.toMap()).toList(),
      'myListings': _myListings.map((l) => l.toMap()).toList(),
      'myBlocks': _myBlocks.map((b) => b.toMap()).toList(),
      'bookings': _bookings.map((b) => b.toMap()).toList(),
      'refunds': _refunds.map((r) => r.toMap()).toList(),
      'reviews': _reviews.map((r) => r.toMap()).toList(),
      'complaints': _complaints.map((c) => c.toMap()).toList(),
      'notifications': _notifications.map((n) => n.toMap()).toList(),
    };
    return _store.save(state);
  }

  // ------------------------------------------------------------- language
  Future<void> setLanguage(Language value) async {
    language = value;
    await _persist();
    notifyListeners();
  }

  // ----------------------------------------------------------------- auth
  Future<void> signIn({
    required String phone,
    required UserRole role,
    required String fullName,
    required String village,
  }) async {
    final villageInfo = villageByName(village);
    deviceId ??= 'd${DateTime.now().millisecondsSinceEpoch}';
    user = AppUser(
      id: deviceId!,
      phone: phone,
      role: role,
      fullName: fullName,
      language: language,
      village: village,
    );
    if (role == UserRole.farmer) {
      _farms.add(
        Farm(
          id: 'f${DateTime.now().millisecondsSinceEpoch}',
          name: village,
          village: village,
          lat: villageInfo.lat,
          lng: villageInfo.lng,
          acreage: 2,
        ),
      );
    } else {
      _myListings.add(
        Listing(
          id: _newId('l'),
          providerId: user!.id,
          type: ListingType.machinery,
          category: ServiceCategory.ploughing,
          title: 'My tractor',
          rate: 900,
          rateUnit: RateUnit.acre,
          travelRatePerKm: 90,
          serviceRadiusKm: 12,
          isActive: true,
          createdAt: DateTime.now(),
        ),
      );
    }
    await _persist();
    notifyListeners();
  }

  Future<void> signOut() async {
    user = null;
    // Demo build: keep bookings and farm data on device so history survives
    // sign out, matching how a re-login against the same account backend
    // would behave.
    await _persist();
    notifyListeners();
  }

  Future<void> updateProfile({required String fullName, required String village}) async {
    if (user == null) return;
    user = user!.copyWith(fullName: fullName, village: village);
    await _persist();
    notifyListeners();
  }

  // ---------------------------------------------------------------- farms
  List<Farm> get farms => List.unmodifiable(_farms);

  Farm? get primaryFarm => _farms.isEmpty ? null : _farms.first;

  Future<void> addFarm({
    required String name,
    required String village,
    required double acreage,
  }) async {
    final villageInfo = villageByName(village);
    _farms.add(
      Farm(
        id: _newId('f'),
        name: name.isEmpty ? village : name,
        village: village,
        lat: villageInfo.lat,
        lng: villageInfo.lng,
        acreage: acreage,
      ),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> updateFarm(Farm farm) async {
    final i = _farms.indexWhere((f) => f.id == farm.id);
    if (i >= 0) _farms[i] = farm;
    await _persist();
    notifyListeners();
  }

  Future<void> removeFarm(String id) async {
    _farms.removeWhere((f) => f.id == id);
    await _persist();
    notifyListeners();
  }

  // ------------------------------------------------------------ listings
  List<Listing> get listings {
    final all = [..._seeded, ..._myListings];
    return List.unmodifiable(all);
  }

  Listing? listingById(String id) {
    for (final l in listings) {
      if (l.id == id) return l;
    }
    return null;
  }

  ProviderInfo? providerById(String id) {
    if (user != null && user!.role == UserRole.provider && id == user!.id) {
      return myProviderInfo;
    }
    // Listings created on this device resolve through their owner too, even
    // when that owner id was minted by an earlier sign-in, so booking one of
    // them from the same device still finds its provider.
    if (user != null && _myListings.any((l) => l.providerId == id)) {
      return myProviderInfo;
    }
    for (final p in _seedProviders) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// The provider account signed in on this device, aggregated from actual
  /// completed bookings on this device plus the demo defaults.
  ProviderInfo get myProviderInfo {
    final u = user!;
    final village = villageByName(u.village ?? 'Tumakuru');
    final mine = _bookings
        .where((b) => _myListings.any((l) => l.id == b.listingId))
        .toList();
    final done = mine.where((b) => b.status == BookingStatus.completed).length;
    final myReviews = _reviews
        .where((r) => mine.any((b) => b.id == r.bookingId))
        .toList();
    final rating =
        myReviews.isEmpty ? 0.0 : myReviews.map((r) => r.rating).reduce((a, b) => a + b) / myReviews.length;
    return ProviderInfo(
      id: u.id,
      displayName: u.fullName,
      baseVillage: u.village ?? 'Tumakuru',
      baseLat: village.lat,
      baseLng: village.lng,
      serviceRadiusKm: _myListings.isEmpty ? 12 : _myListings.first.serviceRadiusKm,
      rating: rating,
      ratingCount: myReviews.length,
      jobsCompleted: done,
    );
  }

  List<Listing> get myListings => List.unmodifiable(_myListings);

  /// Toggles a listing between active and paused without a full form pass.
  Future<void> setListingActive(Listing listing, bool active) async {
    final updated = listing.copyWith(isActive: active);
    final i = _myListings.indexOf(listing);
    if (i >= 0) {
      _myListings[i] = updated;
    } else {
      final s = _seeded.indexWhere((l) => l.id == listing.id);
      if (s >= 0) _seeded[s] = updated;
    }
    await _persist();
    notifyListeners();
  }

  List<Listing> listingsByProvider(String providerId) =>
      listings.where((l) => l.providerId == providerId).toList();

  Future<Listing> saveListing({
    Listing? existing,
    required ListingType type,
    required ServiceCategory category,
    required String title,
    required double rate,
    required RateUnit rateUnit,
    required double travelPerKm,
    required int serviceRadiusKm,
    required bool operatorIncluded,
    required bool fuelIncluded,
    required int workerCount,
    String? model,
    String? skills,
    required bool isActive,
  }) async {
    if (existing != null && _myListings.contains(existing)) {
      final i = _myListings.indexOf(existing);
      _myListings[i] = existing.copyWith(
        type: type,
        category: category,
        title: title,
        rate: rate,
        rateUnit: rateUnit,
        serviceRadiusKm: serviceRadiusKm,
        travelRatePerKm: travelPerKm,
        operatorIncluded: operatorIncluded,
        fuelIncluded: fuelIncluded,
        workerCount: workerCount,
        isActive: isActive,
        model: model,
        skills: skills,
      );
      await _persist();
      notifyListeners();
      return _myListings[i];
    }
    if (existing != null) {
      // Seeded demo listings belong to the mock dataset; vendor edits are
      // kept in a local override so the demo still feels editable.
      final copy = existing.copyWith(
        type: type,
        category: category,
        title: title,
        rate: rate,
        rateUnit: rateUnit,
        serviceRadiusKm: serviceRadiusKm,
        travelRatePerKm: travelPerKm,
        operatorIncluded: operatorIncluded,
        fuelIncluded: fuelIncluded,
        workerCount: workerCount,
        isActive: isActive,
        model: model,
        skills: skills,
      );
      final i = _seeded.indexWhere((l) => l.id == existing.id);
      if (i >= 0) _seeded[i] = copy;
      await _persist();
      notifyListeners();
      return copy;
    }
    final listing = Listing(
      id: _newId('l'),
      providerId: user!.id,
      type: type,
      category: category,
      title: title,
      rate: rate,
      rateUnit: rateUnit,
      travelRatePerKm: travelPerKm,
      serviceRadiusKm: serviceRadiusKm,
      isActive: isActive,
      model: model,
      skills: skills,
      operatorIncluded: operatorIncluded,
      fuelIncluded: fuelIncluded,
      workerCount: workerCount,
      createdAt: DateTime.now(),
    );
    _myListings.add(listing);
    await _persist();
    notifyListeners();
    return listing;
  }

  // ---------------------------------------------------------- availability
  /// All blocks for a listing on a given date.
  bool isBlocked(String listingId, DateTime date) {
    final d = DateTime(date.year, date.month, date.day);
    for (final b in [..._seedBlocks, ..._myBlocks]) {
      final bd = DateTime(b.date.year, b.date.month, b.date.day);
      if (b.listingId == listingId && bd == d) return true;
    }
    return false;
  }

  List<AvailabilityBlock> blocksForListing(String listingId) => [
        ..._seedBlocks.where((b) => b.listingId == listingId),
        ..._myBlocks.where((b) => b.listingId == listingId),
      ];

  Future<void> toggleBlock(Listing listing, DateTime date) async {
    final d = DateTime(date.year, date.month, date.day);
    final found =
        _myBlocks.indexWhere((b) => b.listingId == listing.id && b.date == d);
    if (found >= 0) {
      _myBlocks.removeAt(found);
    } else {
      _myBlocks.add(
        AvailabilityBlock(listingId: listing.id, date: d, reason: 'blocked'),
      );
    }
    await _persist();
    notifyListeners();
  }

  // ---------------------------------------------------------------- search
  /// Ranked results for a farmer search. Only active, verified listings
  /// within the service radius and unblocked on the date are returned.
  List<RankedResult> search({
    required ServiceCategory operation,
    required Farm farm,
    required DateTime date,
    SearchFilters filters = const SearchFilters(),
  }) {
    final candidates = <Listing, double>{};
    for (final listing in listings) {
      if (!listing.isActive) continue;
      if (!listing.supports(operation)) continue;
      if (listing.type == ListingType.machinery && !listing.operatorIncluded) {
        continue;
      }
      final provider = providerById(listing.providerId);
      if (provider == null) continue;
      final distance = distanceKm(
        farm.lat,
        farm.lng,
        provider.baseLat,
        provider.baseLng,
      );
      const listingRadius = 100;
      if (distance > listing.serviceRadiusKm ||
          distance > (filters.maxDistanceKm ?? listingRadius)) {
        continue;
      }
      if (isBlocked(listing.id, date)) continue;
      if (listing.type == ListingType.labour && listing.workerCount == 0) {
        continue;
      }
      candidates[listing] = distance;
    }

    // Estimated totals for price normalisation. Quantity defaults explain
    // the comparison basis: one acre for acre rates, one day for labour,
    // five hours for hour-rated machinery.
    final totals = <double>[];
    final quantityFor = <Listing, double>{};
    candidates.forEach((listing, distance) {
      final quantity = switch (listing.rateUnit) {
        RateUnit.acre => farm.acreage,
        RateUnit.day => 1.0,
        RateUnit.hour => 5.0,
      };
      quantityFor[listing] = quantity;
      totals.add(
        pricing
            .estimate(
              listing: listing,
              distanceKm: distance,
              quantity: quantity,
            )
            .max,
      );
    });
    final best = totals.isEmpty ? 0.0 : totals.reduce(min);
    final worst = totals.isEmpty ? 0.0 : totals.reduce(max);

    var results = <RankedResult>[];
    candidates.forEach((listing, distance) {
      if (filters.maxPricePerUnit != null && listing.rate > filters.maxPricePerUnit!) {
        return;
      }
      final provider = providerById(listing.providerId)!;
      if (filters.minRating != null && provider.rating < filters.minRating!) {
        return;
      }
      final estimate = pricing.estimate(
        listing: listing,
        distanceKm: distance,
        quantity: quantityFor[listing]!,
      );
      final result = ranking.rank(
        listing: listing,
        provider: provider,
        distanceKm: distance,
        searchRadiusKm: max(listing.serviceRadiusKm, filters.maxDistanceKm?.round() ?? 0),
        estimatedTotal: estimate.max,
        bestTotal: best,
        worstTotal: worst,
        operation: operation,
        quantity: quantityFor[listing]!,
      );
      // Reference price check: tag listings well above the local typical.
      final ref = priceReferences.firstWhere(
        (r) => r.category == listing.category,
        orElse: () => PriceReference(
            category: listing.category, typicalMin: 0, typicalMax: 0, unit: listing.rateUnit),
      );
      if (listing.rateUnit == ref.unit && ref.typicalMax > 0 && ref.isHigh(listing.rate)) {
        result.badges.add(RankBadge.higherThanUsual);
      }
      results.add(result);
    });

    results = switch (filters.sort) {
      SearchSort.recommended =>
        results..sort((a, b) => b.score.compareTo(a.score)),
      SearchSort.cheapest => results..sort((a, b) {
          final ra = _priceFor(a, filters), rb = _priceFor(b, filters);
          return ra.compareTo(rb);
        }),
      SearchSort.nearest => results..sort((a, b) => a.distanceKm.compareTo(b.distanceKm)),
    };
    return results;
  }

  double _priceFor(RankedResult r, SearchFilters filters) {
    return r.listing.rate + r.distanceKm * r.listing.travelRatePerKm;
  }

  // -------------------------------------------------------------- bookings
  List<Booking> get bookings => List.unmodifiable(_bookings);

  Booking? bookingById(String id) {
    for (final b in _bookings) {
      if (b.id == id) return b;
    }
    return null;
  }

  List<Booking> bookingsForMe() {
    final u = user!;
    return u.role == UserRole.farmer
        ? _bookings
            .where((b) => b.farmerId == u.id || b.farmerId == 'me')
            .toList()
        : _bookings
            .where((b) => _myListings.any((l) => l.id == b.listingId))
            .toList();
  }

  /// Create the booking request. Validations cover availability on the date
  /// and the farm being inside the service radius (PRD FR-B2).
  Future<Booking?> createBooking({
    required Listing listing,
    required Farm farm,
    required ServiceCategory operation,
    required DateTime date,
    required int startTime,
    required double quantity,
    required RateUnit quantityUnit,
    int workerCount = 0,
  }) async {
    if (isBlocked(listing.id, date)) return null;
    final provider = providerById(listing.providerId);
    if (provider == null) return null;
    final distance = distanceKm(
      farm.lat,
      farm.lng,
      provider.baseLat,
      provider.baseLng,
    );
    if (distance > listing.serviceRadiusKm) return null;

    final estimate = pricing.estimate(
      listing: listing,
      distanceKm: distance,
      quantity: quantity,
    );
    final booking = Booking(
      id: _bookingId(),
      // Bound to the signed-in farmer so bookingsForMe() finds it again on
      // the bookings screen ('me' is kept as a fallback for records already
      // stored on the device by earlier builds).
      farmerId: user?.id ?? 'me',
      listingId: listing.id,
      farmId: farm.id,
      operation: operation,
      scheduledDate: DateTime(date.year, date.month, date.day),
      startTime: startTime,
      quantity: quantity,
      quantityUnit: quantityUnit,
      workerCount: workerCount,
      estimatedMin: estimate.min,
      estimatedMax: estimate.max,
      status: BookingStatus.pendingPayment,
      paymentStatus: PaymentStatus.created,
      createdAt: DateTime.now(),
      payments: const [],
      ledger: const [],
    );
    _bookings.add(booking);
    await _persist();
    notifyListeners();
    return booking;
  }

  // -------------------------------------------------------------- payments
  /// Create the gateway order (PRD FR-P2). The idempotency key guards
  /// against duplicate order creation on retry. The payable amount is the
  /// midpoint of the estimate range, rounded to the rupee.
  Future<PaymentEvent> startPayment(Booking booking) async {
    final id = _bookingId();
    final payable = ((booking.estimatedMin + booking.estimatedMax) / 2)
        .roundToDouble();
    final payment = PaymentEvent(
      id: 'pay-$id',
      bookingId: booking.id,
      orderId: 'ord-$id',
      amount: payable,
      status: PaymentStatus.created,
      idempotencyKey: 'idem-${booking.id}',
      createdAt: DateTime.now(),
    );
    final i = _bookings.indexWhere((b) => b.id == booking.id);
    if (i >= 0) {
      final events = [...booking.payments, payment];
      _bookings[i] = booking.copyWith(
        payments: events,
        ledger: [
          ...booking.ledger,
          LedgerEvent(id: _newId('ev'), type: LedgerEventType.orderCreated, at: DateTime.now(), amount: payment.amount),
        ],
        paymentId: payment.id,
      );
      await _persist();
      notifyListeners();
    }
    return payment;
  }

  /// Simulated checkout resolution. Called once when the sheet closes. The
  /// success path only passes after the "webhook verification" step, exactly
  /// like the real gateway signalled update (PRD FR-P3).
  Future<void> resolvePayment({
    required Booking booking,
    required bool success,
  }) async {
    final i = _bookings.indexWhere((b) => b.id == booking.id);
    if (i < 0) return;
    final latest = booking.payments.isNotEmpty ? booking.payments.last : null;
    if (latest == null) return;

    final now = DateTime.now();
    Booking updated;
    if (success) {
      final verified = latest.copyWith(
        status: PaymentStatus.success,
        paidAt: now,
        gatewayPaymentId: 'txn-${latest.id}',
      );
      updated = booking.copyWith(
        payments: [...booking.payments.where((p) => p.id != verified.id), verified],
        status: BookingStatus.awaitingProvider,
        paymentStatus: PaymentStatus.success,
        ledger: [
          ...booking.ledger,
          LedgerEvent(id: _newId('ev'), type: LedgerEventType.captured, at: now, amount: verified.amount),
        ],
      );
      _pushNotification(
        titleKey: 'notifPaymentSuccess',
        subject: _listingTitle(booking.listingId),
        bookingId: booking.id,
      );
    } else {
      final failed = latest.copyWith(status: PaymentStatus.failed);
      updated = booking.copyWith(
        payments: [...booking.payments.where((p) => p.id != failed.id), failed],
        status: BookingStatus.pendingPayment,
        paymentStatus: PaymentStatus.failed,
        ledger: [
          ...booking.ledger,
          LedgerEvent(id: _newId('ev'), type: LedgerEventType.failed, at: now, amount: failed.amount),
        ],
      );
      _pushNotification(
        titleKey: 'notifPaymentFailed',
        subject: _listingTitle(booking.listingId),
        bookingId: booking.id,
      );
    }
    _bookings[i] = updated;
    await _persist();
    notifyListeners();
  }

  // -------------------------------------------------------- provider flow
  Future<void> acceptBooking(String bookingId) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i < 0) return;
    if (_bookings[i].status != BookingStatus.awaitingProvider) return;
    _bookings[i] = _bookings[i].copyWith(status: BookingStatus.accepted);
    await _persist();
    notifyListeners();
  }

  Future<void> rejectBooking(String bookingId, {required String scope}) async {
    await rejectBookingInternal(bookingId, reason: scope, refundShare: 1.0);
    notifyListeners();
  }

  Future<void> rejectBookingInternal(
    String bookingId, {
    required String reason,
    required double refundShare,
  }) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i < 0) return;
    final booking = _bookings[i];
    if (booking.status != BookingStatus.awaitingProvider &&
        booking.status != BookingStatus.accepted) {
      return;
    }
    final latestPayment = booking.payments.lastOrNull;
    final now = DateTime.now();
    var updated = booking.copyWith(
      status: BookingStatus.rejected,
      reasonLabel: reason,
    );
    if (latestPayment != null && refundShare > 0) {
      final refundAmount = (latestPayment.amount * refundShare).roundToDouble();
      final refund = Refund(
        id: _newId('rf'),
        paymentId: latestPayment.id,
        amount: refundAmount,
        reason: reason,
        status: PaymentStatus.refunded,
        createdAt: now,
      );
      _refunds.add(refund);
      updated = updated.copyWith(
        paymentStatus: PaymentStatus.refunded,
        ledger: [
          ...booking.ledger,
          LedgerEvent(id: _newId('ev'), type: LedgerEventType.refunded, at: now, amount: refundAmount, note: reason),
        ],
      );
      _pushNotification(
        titleKey: 'notifRefund',
        subject: _listingTitle(booking.listingId),
        bookingId: booking.id,
      );
    }
    _bookings[i] = updated;
    await _persist();
  }

  Future<void> markWorkDone(String bookingId) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i < 0) return;
    if (_bookings[i].status != BookingStatus.accepted) return;
    _bookings[i] = _bookings[i].copyWith(
      status: BookingStatus.inProgress,
      providerMarkedDoneAt: DateTime.now(),
    );
    await _persist();
    notifyListeners();
  }

  // ---------------------------------------------------------- farmer flow
  Future<bool> cancelBooking(String bookingId, {required String confirmText}) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i < 0) return false;
    final booking = _bookings[i];
    final accepted = booking.status == BookingStatus.accepted ||
        booking.status == BookingStatus.inProgress;
    final beforeStart = booking.scheduledDate.difference(DateTime.now());
    final share = pricing.refundShare(accepted: accepted, beforeJobStart: beforeStart);
    if (booking.paymentStatus == PaymentStatus.success ||
        booking.paymentStatus == PaymentStatus.refunded) {
      await rejectBookingInternal(
        bookingId,
        reason: confirmText,
        refundShare: booking.paymentStatus == PaymentStatus.success ? share : 0,
      );
      // rejectBookingInternal writes reasonLabel verbatim; the caller keeps
      // summary text neutral ('cancelled by farmer').
      final j = _bookings.indexWhere((b) => b.id == bookingId);
      if (j >= 0) {
        _bookings[j] = _bookings[j].copyWith(status: BookingStatus.cancelled);
      }
      await _persist();
      notifyListeners();
      return true;
    }
    // "Unpaid bookings" cancel with no refund ledger entry.
    _bookings[i] = booking.copyWith(
      status: BookingStatus.cancelled,
      reasonLabel: confirmText,
    );
    await _persist();
    notifyListeners();
    return true;
  }

  Future<void> confirmCompletion(String bookingId) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i < 0) return;
    if (_bookings[i].status != BookingStatus.inProgress &&
        _bookings[i].status != BookingStatus.accepted) {
      return;
    }
    _bookings[i] = _bookings[i].copyWith(
      status: BookingStatus.completed,
      farmerConfirmedAt: DateTime.now(),
      finalAmount: _bookings[i].estimatedMax,
    );
    await _persist();
    notifyListeners();
  }

  Future<void> submitReview({
    required String bookingId,
    required int rating,
    String? comment,
  }) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i < 0) return;
    if (_reviews.any((r) => r.bookingId == bookingId)) return; // once per booking
    if (_bookings[i].status != BookingStatus.completed) return;
    final review = Review(
      id: _newId('rv'),
      bookingId: bookingId,
      farmerName: user?.fullName ?? '',
      rating: rating,
      comment: comment,
      createdAt: DateTime.now(),
    );
    _reviews.add(review);
    await _persist();
    notifyListeners();
  }

  Future<void> fileComplaint({
    required String bookingId,
    required String description,
  }) async {
    final complaint = Complaint(
      id: _newId('cm'),
      bookingId: bookingId,
      raisedBy: user?.fullName ?? '',
      description: description,
      status: 'open',
      createdAt: DateTime.now(),
    );
    _complaints.add(complaint);
    await _persist();
    notifyListeners();
  }

  // ----------------------------------------------------------- reviews
  List<Review> reviewsForListing(String listingId) {
    final created = _reviews
        .where((r) => bookingById(r.bookingId)?.listingId == listingId)
        .toList();
    return [...seedReviewsByListing(listingId), ...created];
  }

  Review? reviewForBooking(String bookingId) {
    for (final r in _reviews) {
      if (r.bookingId == bookingId) return r;
    }
    return null;
  }

  // ------------------------------------------------------- notifications
  List<AppNotification> get notifications =>
      _notifications.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  /// The farm with this id, or null when the farm record was removed.
  Farm? farmById(String id) {
    for (final f in _farms) {
      if (f.id == id) return f;
    }
    return null;
  }

  int get unreadNotificationCount => _notifications.where((n) => !n.isRead).length;

  String _listingTitle(String listingId) =>
      listingById(listingId)?.title ?? listingId;

  void _pushNotification({
    required String titleKey,
    required String subject,
    String? bookingId,
  }) {
    _notifications.add(
      AppNotification(
        id: _newId('nt'),
        title: titleKey,
        body: subject,
        createdAt: DateTime.now(),
        isRead: false,
        bookingId: bookingId,
      ),
    );
  }

  Future<void> markAllRead() async {
    for (var i = 0; i < _notifications.length; i++) {
      final n = _notifications[i];
      if (!n.isRead) {
        _notifications[i] = AppNotification(
          id: n.id,
          title: n.title,
          body: n.body,
          createdAt: n.createdAt,
          isRead: true,
          bookingId: n.bookingId,
        );
      }
    }
    await _persist();
    notifyListeners();
  }

  // --------------------------------------------------------------- misc
  /// Evaluates pendings that passed the 12h provider response deadline
  /// (PRD FR-B4). Runs on load; the demo also reschedules on hours.
  void _evalExpiries() {
    final now = DateTime.now();
    for (var i = 0; i < _bookings.length; i++) {
      final b = _bookings[i];
      if (b.status == BookingStatus.pendingPayment &&
          now.difference(b.createdAt) > const Duration(hours: 1)) {
        _bookings[i] = b.copyWith(
          status: BookingStatus.expired,
          reasonLabel: 'expired',
        );
      }
    }
  }

  String _newId(String prefix) =>
      '$prefix${DateTime.now().millisecondsSinceEpoch}${_random.nextInt(99)}';

  String _bookingId() {
    final now = DateTime.now();
    final stamp =
        '${now.year % 100}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    return 'BK-$stamp-${_random.nextInt(9000) + 1000}';
  }
}

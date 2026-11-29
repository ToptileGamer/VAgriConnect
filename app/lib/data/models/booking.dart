import 'enums.dart';

/// A booking. Booking status and payment status are separate fields and are
/// never collapsed into one value (PRD section 7).
class Booking {
  const Booking({
    required this.id,
    required this.farmerId,
    required this.listingId,
    required this.farmId,
    required this.operation,
    required this.scheduledDate,
    required this.startTime,
    required this.quantity,
    required this.quantityUnit,
    required this.status,
    required this.paymentStatus,
    required this.createdAt,
    required this.payments,
    required this.ledger,
    this.workerCount = 0,
    this.estimatedMin = 0,
    this.estimatedMax = 0,
    this.finalAmount,
    this.paymentId,
    this.reasonLabel,
    this.providerMarkedDoneAt,
    this.farmerConfirmedAt,
  });

  final String id;
  final String farmerId;
  final String listingId;
  final String farmId;
  final ServiceCategory operation;
  final DateTime scheduledDate;
  final int startTime; // minutes from midnight, e.g. 9*60
  final double quantity;
  final RateUnit quantityUnit;
  final int workerCount;

  final double estimatedMin;
  final double estimatedMax;
  final double? finalAmount;
  final String? paymentId;

  final BookingStatus status;
  final PaymentStatus paymentStatus;

  /// Short human reason shown on tracking screens: rejected by provider,
  /// expired without response, cancellation refund outcome.
  final String? reasonLabel;

  final DateTime createdAt;
  final DateTime? providerMarkedDoneAt;
  final DateTime? farmerConfirmedAt;

  /// Provider response deadline happens 12 hours after payment verification.
  DateTime get responseDeadline => createdAt.add(const Duration(hours: 12));

  /// Booking needs farmer attention: unpaid, waiting payment or job pending.
  bool get isUpcoming => status.isUpcoming;

  /// Payment ledger events, newest last: created, authorized, captured,
  /// failed, refunded (PRD FR-P6).
  final List<PaymentEvent> payments;
  final List<LedgerEvent> ledger;

  Booking copyWith({
    String? id,
    String? farmerId,
    String? listingId,
    String? farmId,
    ServiceCategory? operation,
    DateTime? scheduledDate,
    int? startTime,
    double? quantity,
    RateUnit? quantityUnit,
    int? workerCount,
    double? estimatedMin,
    double? estimatedMax,
    double? finalAmount,
    String? paymentId,
    BookingStatus? status,
    PaymentStatus? paymentStatus,
    String? reasonLabel,
    DateTime? createdAt,
    DateTime? providerMarkedDoneAt,
    DateTime? farmerConfirmedAt,
    List<PaymentEvent>? payments,
    List<LedgerEvent>? ledger,
    bool clearReason = false,
    bool clearFinalAmount = false,
    bool clearProviderDone = false,
    bool clearFarmerConfirmed = false,
  }) => Booking(
        id: id ?? this.id,
        farmerId: farmerId ?? this.farmerId,
        listingId: listingId ?? this.listingId,
        farmId: farmId ?? this.farmId,
        operation: operation ?? this.operation,
        scheduledDate: scheduledDate ?? this.scheduledDate,
        startTime: startTime ?? this.startTime,
        quantity: quantity ?? this.quantity,
        quantityUnit: quantityUnit ?? this.quantityUnit,
        workerCount: workerCount ?? this.workerCount,
        estimatedMin: estimatedMin ?? this.estimatedMin,
        estimatedMax: estimatedMax ?? this.estimatedMax,
        finalAmount: clearFinalAmount ? null : (finalAmount ?? this.finalAmount),
        paymentId: paymentId ?? this.paymentId,
        status: status ?? this.status,
        paymentStatus: paymentStatus ?? this.paymentStatus,
        reasonLabel: clearReason ? null : (reasonLabel ?? this.reasonLabel),
        createdAt: createdAt ?? this.createdAt,
        providerMarkedDoneAt:
            clearProviderDone ? null : (providerMarkedDoneAt ?? this.providerMarkedDoneAt),
        farmerConfirmedAt:
            clearFarmerConfirmed ? null : (farmerConfirmedAt ?? this.farmerConfirmedAt),
        payments: payments ?? this.payments,
        ledger: ledger ?? this.ledger,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'farmerId': farmerId,
        'listingId': listingId,
        'farmId': farmId,
        'operation': operation.name,
        'scheduledDate': scheduledDate.millisecondsSinceEpoch,
        'startTime': startTime,
        'quantity': quantity,
        'quantityUnit': quantityUnit.name,
        'workerCount': workerCount,
        'estimatedMin': estimatedMin,
        'estimatedMax': estimatedMax,
        'finalAmount': finalAmount,
        'paymentId': paymentId,
        'status': status.name,
        'paymentStatus': paymentStatus.name,
        'reasonLabel': reasonLabel,
        'createdAt': createdAt.millisecondsSinceEpoch,
        'providerMarkedDoneAt': providerMarkedDoneAt?.millisecondsSinceEpoch,
        'farmerConfirmedAt': farmerConfirmedAt?.millisecondsSinceEpoch,
        'payments': payments.map((r) => r.toMap()).toList(),
        'ledger': ledger.map((l) => l.toMap()).toList(),
      };

  static Booking fromMap(Map<String, Object?> m) => Booking(
        id: m['id']! as String,
        farmerId: m['farmerId']! as String,
        listingId: m['listingId']! as String,
        farmId: m['farmId']! as String,
        operation: ServiceCategory.values.byName(m['operation']! as String),
        scheduledDate:
            DateTime.fromMillisecondsSinceEpoch(m['scheduledDate']! as int),
        startTime: (m['startTime']! as num).toInt(),
        quantity: (m['quantity']! as num).toDouble(),
        quantityUnit: RateUnit.values.byName(m['quantityUnit']! as String),
        workerCount: (m['workerCount'] as num?)?.toInt() ?? 0,
        estimatedMin: (m['estimatedMin'] as num? ?? 0).toDouble(),
        estimatedMax: (m['estimatedMax'] as num? ?? 0).toDouble(),
        finalAmount: (m['finalAmount'] as num?)?.toDouble(),
        paymentId: m['paymentId'] as String?,
        status: BookingStatus.values.byName(m['status']! as String),
        paymentStatus: PaymentStatus.values.byName(m['paymentStatus']! as String),
        reasonLabel: m['reasonLabel'] as String?,
        createdAt: DateTime.fromMillisecondsSinceEpoch(m['createdAt']! as int),
        providerMarkedDoneAt: m['providerMarkedDoneAt'] == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(m['providerMarkedDoneAt']! as int),
        farmerConfirmedAt: m['farmerConfirmedAt'] == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(m['farmerConfirmedAt']! as int),
        payments: ((m['payments'] as List<Object?>?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map((r) => PaymentEvent.fromMap(Map<String, Object?>.from(r)))
            .toList(),
        ledger: ((m['ledger'] as List<Object?>?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map((l) => LedgerEvent.fromMap(Map<String, Object?>.from(l)))
            .toList(),
      );
}

/// A single payment attempt against a booking, with an idempotency key
/// (PRD FR-P4/P10). Only server-verified (simulated webhook) success counts.
class PaymentEvent {
  const PaymentEvent({
    required this.id,
    required this.bookingId,
    required this.orderId,
    this.gatewayPaymentId,
    required this.amount,
    required this.status,
    required this.idempotencyKey,
    required this.createdAt,
    this.paidAt,
  });

  final String id;
  final String bookingId;
  final String orderId;
  final String? gatewayPaymentId;
  final double amount;
  final PaymentStatus status;
  final String idempotencyKey;
  final DateTime createdAt;
  final DateTime? paidAt;

  DateTime get effectiveTime => paidAt ?? createdAt;

  PaymentEvent copyWith({
    PaymentStatus? status,
    DateTime? paidAt,
    String? gatewayPaymentId,
  }) =>
      PaymentEvent(
        id: id,
        bookingId: bookingId,
        orderId: orderId,
        gatewayPaymentId: gatewayPaymentId ?? this.gatewayPaymentId,
        amount: amount,
        status: status ?? this.status,
        idempotencyKey: idempotencyKey,
        createdAt: createdAt,
        paidAt: paidAt ?? this.paidAt,
      );

  Map<String, Object?> toMap() => {
        'id': id,
        'bookingId': bookingId,
        'orderId': orderId,
        'gatewayPaymentId': gatewayPaymentId,
        'amount': amount,
        'status': status.name,
        'idempotencyKey': idempotencyKey,
        'createdAt': createdAt.millisecondsSinceEpoch,
        'paidAt': paidAt?.millisecondsSinceEpoch,
      };

  static PaymentEvent fromMap(Map<String, Object?> m) => PaymentEvent(
        id: m['id']! as String,
        bookingId: m['bookingId']! as String,
        orderId: m['orderId']! as String,
        gatewayPaymentId: m['gatewayPaymentId'] as String?,
        amount: (m['amount']! as num).toDouble(),
        status: PaymentStatus.values.byName(m['status']! as String),
        idempotencyKey: m['idempotencyKey']! as String,
        createdAt:
            DateTime.fromMillisecondsSinceEpoch(m['createdAt']! as int),
        paidAt: m['paidAt'] == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(m['paidAt']! as int),
      );
}

/// Ledger entry: every payment state transition is recorded with a timestamp
/// (PRD FR-P6). Idempotent reproduction of the same event never duplicates
/// entries because event types are only appended inside guarded transitions.
class LedgerEvent {
  const LedgerEvent({
    required this.id,
    required this.type,
    required this.at,
    this.amount,
    this.note,
  });

  final String id;
  final LedgerEventType type;
  final DateTime at;
  final double? amount;
  final String? note;

  Map<String, Object?> toMap() => {
        'id': id,
        'type': type.name,
        'at': at.millisecondsSinceEpoch,
        'amount': amount,
        'note': note,
      };

  static LedgerEvent fromMap(Map<String, Object?> m) => LedgerEvent(
        id: m['id']! as String,
        type: LedgerEventType.values.byName(m['type']! as String),
        at: DateTime.fromMillisecondsSinceEpoch(m['at']! as int),
        amount: (m['amount'] as num?)?.toDouble(),
        note: m['note'] as String?,
      );
}

/// Refund record (PRD FR-P8).
class Refund {
  const Refund({
    required this.id,
    required this.paymentId,
    required this.amount,
    required this.reason,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String paymentId;
  final double amount;
  final String reason;
  final PaymentStatus status; // refundPending or refunded
  final DateTime createdAt;

  Map<String, Object?> toMap() => {
        'id': id,
        'paymentId': paymentId,
        'amount': amount,
        'reason': reason,
        'status': status.name,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  static Refund fromMap(Map<String, Object?> m) => Refund(
        id: m['id']! as String,
        paymentId: m['paymentId']! as String,
        amount: (m['amount']! as num).toDouble(),
        reason: m['reason'] as String? ?? '',
        status: PaymentStatus.values.byName(m['status']! as String),
        createdAt: DateTime.fromMillisecondsSinceEpoch(m['createdAt']! as int),
      );
}

library;

import 'package:intl/intl.dart';

/// Number, date and money formatting helpers. Indian digit grouping is used
/// throughout (lakh/crore style: 1,45,000).
class Fmt {
  Fmt._();

  static final NumberFormat _inr = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static final NumberFormat _inr1 = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 1,
  );

  static final NumberFormat _num = NumberFormat('#,##,##0', 'en_IN');

  /// Rupee amount, no paise, e.g. ₹1,45,000
  static String inr(double amount) => _inr.format(amount);

  /// Rupee amount with one decimal, e.g. ₹1,450.50 rounded to 0.1
  static String inr1(double amount) => _inr1.format(amount);

  /// Plain number with Indian grouping, e.g. 12,500
  static String num(int value) => _num.format(value);

  /// Tue, 12 Nov
  static String date(DateTime d) => DateFormat('EEE, d MMM').format(d);

  /// Tue, 12 Nov 2026
  static String dateFull(DateTime d) => DateFormat('EEE, d MMM yyyy').format(d);

  /// 09:30 AM
  static String time(DateTime d) => DateFormat('h:mm a').format(d);

  /// 09:30 AM from minutes since midnight (booking start times).
  static String timeOfDay(int minutes) {
    final t = DateTime(2020, 1, 1).add(Duration(minutes: minutes));
    return DateFormat('h:mm a').format(t);
  }

  /// 12 Nov 2026
  static String dateShort(DateTime d) => DateFormat('d MMM yyyy').format(d);

  /// Mon
  static String weekdayShort(DateTime d) => DateFormat('E').format(d);

  /// Nov
  static String monthShort(DateTime d) => DateFormat('MMM').format(d);

  /// x.y for kilometres: 4, 4.5
  static String km(double value) {
    if (value == value.roundToDouble()) {
      return value.round().toString();
    }
    return value.toStringAsFixed(1);
  }

  /// Same one-decimal style as [km] for values that are not distances,
  /// e.g. ratings (4.5) and acreage (2.0).
  static String dec(double value) => km(value);
}

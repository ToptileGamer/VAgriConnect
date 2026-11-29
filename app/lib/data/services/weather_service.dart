import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/enums.dart';

/// One day of forecast facts, whatever their source.
class DailyForecast {
  const DailyForecast({
    required this.date,
    required this.rainProbability,
    required this.precipitationMm,
    required this.windKmh,
    required this.isSample,
  });

  final DateTime date;
  final int rainProbability; // percent
  final double precipitationMm;
  final double windKmh; // km/h
  final bool isSample;
}

/// Latest 7 available days, earliest first, all sampled when live data is
/// unreachable.
class WeatherReport {
  const WeatherReport({required this.days, required this.isLive});
  final List<DailyForecast> days;
  final bool isLive;

  DailyForecast? forDate(DateTime date) {
    final d = DateTime(date.year, date.month, date.day);
    for (final day in days) {
      final fd = DateTime(day.date.year, day.date.month, day.date.day);
      if (fd == d) return day;
    }
    return null;
  }
}

/// Weather-based scheduling advice (PRD 6.5C). Rules are the pilot defaults:
/// spraying: warn when rain probability above 40 percent or wind above 15 km/h
/// harvesting: warn when rain probability above 50 percent
/// ploughing, tillage, sowing: warn when rainfall above 10 mm
/// transport, irrigation, labour: no rule; report basic rain data only.
class WeatherService {
  WeatherService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const _apiBase =
      'https://api.open-meteo.com/v1/forecast';

  Future<WeatherReport> forecast(double lat, double lng) async {
    try {
      final uri = Uri.parse(
        '$_apiBase?latitude=$lat&longitude=$lng'
        '&daily=precipitation_probability_max,precipitation_sum,wind_speed_10m_max'
        '&timezone=auto&forecast_days=7',
      );
      final res = await _client
          .get(uri)
          .timeout(const Duration(seconds: 6));
      if (res.statusCode != 200) return _sample();
      final data = jsonDecode(res.body) as Map<String, Object?>;
      final daily = (data['daily'] ?? {}) as Map<String, Object?>;
      final times = (daily['time'] as List<Object?>?) ?? const [];
      if (times.isEmpty) return _sample();
      final rainProb =
          (asDoubleList(daily['precipitation_probability_max']) ?? const <double>[]);
      final rainMm = (asDoubleList(daily['precipitation_sum']) ?? const <double>[]);
      final wind = (asDoubleList(daily['wind_speed_10m_max']) ?? const <double>[]);
      final days = <DailyForecast>[];
      for (var i = 0; i < times.length; i++) {
        days.add(
          DailyForecast(
            date: DateTime.parse(times[i]! as String),
            rainProbability: (rainProb.length > i ? rainProb[i] : 0).round(),
            precipitationMm: rainMm.length > i ? rainMm[i] : 0,
            windKmh: wind.length > i ? wind[i] : 0,
            isSample: false,
          ),
        );
      }
      return WeatherReport(days: days, isLive: true);
    } on Object {
      // Network down, timeout or decode error: deterministic sample data,
      // clearly flagged as such in the UI.
      return _sample();
    }
  }

  static WeatherReport _sample() =>
      WeatherReport(days: sampleForecast(), isLive: false);

  /// Deterministic sample forecast looked up from the calendar date, so the
  /// demo behaves the same way everywhere and reproducible in tests.
  static List<DailyForecast> sampleForecast() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    return List.generate(7, (i) {
      final dayIndex = start.add(Duration(days: i)).day;
      final rainP = 25 + (17 * (dayIndex % 3)).clamp(0, 40);
      final rainMm = dayIndex % 3 == 0 ? 0.0 : (2.0 + ((dayIndex % 7) * 2.3));
      final wind = 6.0 + ((dayIndex % 5) * 3.1);
      return DailyForecast(
        date: start.add(Duration(days: i)),
        rainProbability: rainP.clamp(0, 100).toInt(),
        precipitationMm: double.parse(rainMm.toStringAsFixed(1)),
        windKmh: double.parse(wind.toStringAsFixed(1)),
        isSample: true,
      );
    });
  }

  static List<double>? asDoubleList(Object? raw) {
    if (raw is! List) return null;
    return raw.map((e) => switch (e) {
          num n => n.toDouble(),
          _ => 0.0,
        }).toList();
  }

  /// Does this date pass the rule set for the operation?
  /// Returns warnings; empty list means conditions are acceptable.
  List<String> warningsFor(ServiceCategory operation, DailyForecast f) {
    return switch (operation) {
      ServiceCategory.spraying => [
          if (f.rainProbability > 40) 'rainp:${f.rainProbability}',
          if (f.windKmh > 15) 'wind:${f.windKmh}',
        ],
      ServiceCategory.harvesting => [
          if (f.rainProbability > 50) 'rainp:${f.rainProbability}',
        ],
      ServiceCategory.ploughing ||
      ServiceCategory.tillage ||
      ServiceCategory.sowing => [
          if (f.precipitationMm > 10) 'rainmm:${f.precipitationMm}',
        ],
      _ => const [],
    };
  }

  /// Suggested alternative dates in the next 7 days with fewer warnings.
  List<DateTime> suggestAlternatives(
    ServiceCategory operation,
    WeatherReport report,
    DateTime preferred,
  ) {
    final alternatives = <DateTime>[];
    final preferredDay = DateTime(preferred.year, preferred.month, preferred.day);
    for (final day in report.days) {
      final d = DateTime(day.date.year, day.date.month, day.date.day);
      if (d == preferredDay) continue;
      if (d.isBefore(DateTime.now())) continue;
      if (warningsFor(operation, day).isEmpty) {
        alternatives.add(d);
      }
    }
    return alternatives;
  }
}

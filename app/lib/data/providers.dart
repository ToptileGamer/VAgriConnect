import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_data.dart';
import 'services/weather_service.dart';

/// Shared preferences instance, overridden in main before runApp.
final sharedPreferencesProvider = FutureProvider<SharedPreferences>(
  (ref) => SharedPreferences.getInstance(),
);

/// The app-wide store. Overridden in main once preferences are loaded, so
/// state is hydrated before the first frame.
///
/// This is a ChangeNotifierProvider on purpose: AppData mutates in place and
/// calls notifyListeners(), so every screen watching it rebuilds when the
/// language, bookings or listings change.
final appDataProvider = ChangeNotifierProvider<AppData>((ref) {
  throw UnimplementedError('appDataProvider must be overridden in main');
});

/// Weather service with a test injection point.
final weatherServiceProvider = Provider<WeatherService>((ref) => WeatherService());

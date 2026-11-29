import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import 'app/router.dart';
import 'core/theme/app_theme.dart';
import 'data/app_data.dart';
import 'data/local_store.dart';
import 'data/models/enums.dart';
import 'data/providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final data = AppData(LocalStore(prefs));
  await data.load();

  runApp(
    ProviderScope(
      overrides: [appDataProvider.overrideWith((ref) => data)],
      child: const VAgriConnectApp(),
    ),
  );
}

class VAgriConnectApp extends ConsumerWidget {
  const VAgriConnectApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(appDataProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'VAgriConnect',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      locale: switch (data.language) {
        Language.en => const Locale('en'),
        Language.kn => const Locale('kn'),
      },
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('kn')],
      routerConfig: ref.watch(routerProvider),
    );
  }
}

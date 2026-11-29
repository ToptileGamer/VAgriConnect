import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';

/// Bottom navigation shell shared by the farmer and provider roles. Tabs
/// adapt to the role: the provider shell has dashboard, listings and profile
/// branches; the farmer shell has home, search, bookings and profile.
class ShellPage extends StatelessWidget {
  const ShellPage({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final current = GoRouter.of(context).routerDelegate.currentConfiguration.uri.path;
    final isProviderShell = current.startsWith(P.provider);

    final items =
        isProviderShell
        ? [
            _item(l.navHome, Icons.dashboard_outlined, Icons.dashboard_rounded),
            _item(l.navListings, Icons.list_alt_outlined, Icons.list_alt_rounded),
            _item(l.navProfile, Icons.person_outline_rounded, Icons.person_rounded),
          ]
        : [
            _item(l.navHome, Icons.home_outlined, Icons.home_rounded),
            _item(l.navSearch, Icons.search_rounded, Icons.search),
            _item(l.navBookings, Icons.receipt_long_outlined, Icons.receipt_long_rounded),
            _item(l.navProfile, Icons.person_outline_rounded, Icons.person_rounded),
          ];

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        height: 68,
        selectedIndex: shell.currentIndex,
        destinations: items,
        onDestinationSelected: (i) => shell.goBranch(
          i,
          initialLocation: i == shell.currentIndex,
        ),
      ),
    );
  }

  NavigationDestination _item(String label, IconData icon, IconData selected) =>
      NavigationDestination(
        icon: Icon(icon),
        selectedIcon: Icon(selected),
        label: label,
      );
}

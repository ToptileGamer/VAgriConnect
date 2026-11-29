import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../data/models/enums.dart';
import '../../data/providers.dart';
import '../../data/seed_data.dart';
import 'otp_session.dart';

/// Provider profile setup (PRD FR-A4). Detailed listing rates are entered on
/// the Listings tab after sign-in, so this screen stays short.
class ProviderSetupPage extends ConsumerStatefulWidget {
  const ProviderSetupPage({super.key});

  @override
  ConsumerState<ProviderSetupPage> createState() => _ProviderSetupPageState();
}

class _ProviderSetupPageState extends ConsumerState<ProviderSetupPage> {
  final _name = TextEditingController();
  String _village = pilotVillages.first.name;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (_name.text.trim().isEmpty || ref.read(otpSessionProvider) == null) {
      return;
    }
    setState(() => _busy = true);
    final data = ref.read(appDataProvider);
    await data.signIn(
      phone: '+91${ref.read(otpSessionProvider)!.phone}',
      role: UserRole.provider,
      fullName: _name.text.trim(),
      village: _village,
    );
    if (!mounted) return;
    GoRouter.of(context).go(P.provider);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.provideNameTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _name,
              autofocus: true,
              decoration: InputDecoration(
                labelText: l.fullName,
                prefixIcon: const Icon(Icons.badge_rounded),
              ),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _village,
              items: [
                for (final v in pilotVillages)
                  DropdownMenuItem(value: v.name, child: Text(v.name)),
              ],
              onChanged: (v) => setState(() => _village = v ?? _village),
              decoration: InputDecoration(
                labelText: l.village,
                prefixIcon: const Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _busy ? null : _finish,
                child: Text(l.setupFinish),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

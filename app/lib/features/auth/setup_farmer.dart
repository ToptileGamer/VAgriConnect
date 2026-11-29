import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../data/models/enums.dart';
import '../../data/providers.dart';
import '../../data/seed_data.dart';
import 'otp_session.dart';

/// Farmer profile setup (PRD FR-A3): name, village, and the first farm with
/// its acreage. Additional farms can be added later from Home.
class FarmerSetupPage extends ConsumerStatefulWidget {
  const FarmerSetupPage({super.key});

  @override
  ConsumerState<FarmerSetupPage> createState() => _FarmerSetupPageState();
}

class _FarmerSetupPageState extends ConsumerState<FarmerSetupPage> {
  final _name = TextEditingController();
  final _farmName = TextEditingController();
  final _acreage = TextEditingController(text: '2.0');
  String _village = pilotVillages.first.name;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _farmName.dispose();
    _acreage.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (_name.text.trim().isEmpty ||
        ref.read(otpSessionProvider) == null ||
        double.tryParse(_acreage.text.trim()) == null) {
      return;
    }
    setState(() => _busy = true);
    final data = ref.read(appDataProvider);
    await data.signIn(
      phone: '+91${ref.read(otpSessionProvider)!.phone}',
      role: UserRole.farmer,
      fullName: _name.text.trim(),
      village: _village,
    );
    await data.addFarm(
      name: _farmName.text.trim(),
      village: _village,
      acreage: double.parse(_acreage.text.trim()),
    );
    if (!mounted) return;
    GoRouter.of(context).go(P.home);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.farmerNameTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                labelText: l.farmerVillageHint,
                prefixIcon: const Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _farmName,
              decoration: InputDecoration(
                labelText: l.farmName,
                prefixIcon: const Icon(Icons.map_rounded),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _acreage,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: l.farmAcreage,
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Center(
                    widthFactor: 1,
                    child: Text(
                      l.farmAcreageSuffix,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.info_outline_rounded, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.farmPinNote,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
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

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../core/utils/fmt.dart';
import '../../data/models/enums.dart';
import '../../data/models/entities.dart';
import '../../data/seed_data.dart';
import '../../data/providers.dart';
import '../../shared/ui/common.dart';

/// Profile and local settings (PRD FR-U1): account facts from what the user
/// actually entered, farm management for the pilot farmer, language toggle,
/// legal pages and sign out.
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final data = ref.watch(appDataProvider);
    final user = data.user;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l.profileTitle)),
        body: EmptyState(
          icon: Icons.person_outline_rounded,
          title: l.profileLogout,
          message: l.homePilotNote,
          actionLabel: l.continueLabel,
          onAction: () => context.go(P.login),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.profileTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // ------------------------------------------------- account card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    child: Text(
                      user.fullName.isEmpty
                          ? '-'
                          : user.fullName[0].toUpperCase(),
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: theme.textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${user.phone}  -  ${_roleName(l, user.role)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ------------------------------------------------------- farmer
          if (user.role == UserRole.farmer) ...[
            SectionHeader(title: l.farmSection),
            for (final farm in data.farms) _FarmRow(farm: farm),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: OutlinedButton.icon(
                onPressed: () => showFarmDialog(context, ref, null),
                icon: const Icon(Icons.add_rounded),
                label: Text(l.farmAdd),
              ),
            ),
          ],

          // ----------------------------------------------------- provider
          if (user.role == UserRole.provider) ...[
            SectionHeader(title: l.providerListingSection),
            Text(
              l.providerNoListings,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => context.go(P.providerListings),
              child: Text(l.navListings),
            ),
          ],

          // ----------------------------------------------------- language
          SectionHeader(title: l.profileLanguage),
          SegmentedButton<Language>(
            segments: [
              ButtonSegment(value: Language.en, label: Text(l.languageEn)),
              ButtonSegment(value: Language.kn, label: Text(l.languageKn)),
            ],
            selected: {data.language},
            onSelectionChanged: (s) {
              final next = s.first;
              if (next != data.language) {
                ref.read(appDataProvider).setLanguage(next);
              }
            },
          ),

          // -------------------------------------------------------- legal
          SectionHeader(title: l.profileLegal),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.shield_outlined),
                  title: Text(l.profilePrivacy),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(P.privacy),
                ),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(l.profileTerms),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(P.terms),
                ),
              ],
            ),
          ),

          // ----------------------------------------------------- sign out
          const SizedBox(height: 22),
          OutlinedButton.icon(
            onPressed: () => _signOutFlow(context, ref, l),
            icon: const Icon(Icons.logout_rounded),
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
              side: BorderSide(color: theme.colorScheme.error),
            ),
            label: Text(l.profileLogout),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              l.profileVersion,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _roleName(AppLocalizations l, UserRole role) => switch (role) {
        UserRole.farmer => l.roleFarmer,
        UserRole.provider => l.roleProvider,
      };

  /// Profile audit trail stays local: sign out clears the session but keeps
  /// farms, bookings and listings on the device (they come back on sign in).
  Future<void> _signOutFlow(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l,
  ) async {
    final theme = Theme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.profileLogout),
        content: Text(l.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.confirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await ref.read(appDataProvider).signOut();
    if (!context.mounted) return;
    context.go(P.login);
  }
}

/// Acreage text: rounded when a whole number, otherwise one decimal.
String acreageText(double acres, AppLocalizations l) =>
    '${Fmt.dec(acres)} ${l.farmAcreageSuffix}';

/// Add or edit a farm: name, pilot village (map pin comes in a later
/// update, per the PRD), acreage.
Future<void> showFarmDialog(
  BuildContext context,
  WidgetRef ref,
  Farm? farm,
) async {
  final data = ref.read(appDataProvider);
  final l = AppLocalizations.of(context)!;
  final name = TextEditingController(text: farm?.name ?? '');
  final acreage = TextEditingController(
    text: farm == null ? '' : farm.acreage.toStringAsFixed(0),
  );
  String village = farm?.village ?? data.user?.village ?? 'Tumakuru';

  final saved = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (dialogContext, setDialogState) => AlertDialog(
        title: Text(farm == null ? l.farmAdd : l.farmEdit),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: InputDecoration(labelText: l.farmName),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: village,
              items: [
                for (final v in pilotVillages)
                  DropdownMenuItem(value: v.name, child: Text(v.name)),
              ],
              onChanged: (v) => setDialogState(() => village = v ?? village),
              decoration: InputDecoration(labelText: l.village),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: acreage,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: l.farmAcreage,
                suffixText: l.farmAcreageSuffix,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.farmSave),
          ),
        ],
      ),
    ),
  );

  if (saved != true) return;
  final acres = double.tryParse(acreage.text.trim()) ?? 0;
  final title = name.text.trim();
  if (acres <= 0) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.errGeneric),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
    return;
  }
  final existing = farm;
  if (existing != null) {
    await data.updateFarm(
      Farm(
        id: existing.id,
        name: title.isEmpty ? village : title,
        village: village,
        lat: existing.lat,
        lng: existing.lng,
        acreage: acres,
      ),
    );
  } else {
    await data.addFarm(name: title, village: village, acreage: acres);
  }
}

class _FarmRow extends ConsumerWidget {
  const _FarmRow({required this.farm});

  final Farm farm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.map_rounded),
        title: Text(
          farm.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${farm.village}  -  ${acreageText(farm.acreage, l)}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: l.farmEdit,
              icon: const Icon(Icons.edit_outlined, size: 20),
              onPressed: () => showFarmDialog(context, ref, farm),
            ),
            IconButton(
              tooltip: l.deleteLabel,
              icon: const Icon(Icons.delete_outline_rounded, size: 20),
              onPressed: () => _removeFlow(context, ref, l),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _removeFlow(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l,
  ) async {
    final theme = Theme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.deleteLabel),
        content: Text(l.farmRemoveConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.deleteLabel),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await ref.read(appDataProvider).removeFarm(farm.id);
  }
}

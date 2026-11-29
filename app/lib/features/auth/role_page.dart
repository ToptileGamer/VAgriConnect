import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../data/models/enums.dart';

/// First login: pick the account role (PRD FR-A2). Admin accounts are
/// provisioned on the backend in the real deployment and are out of scope.
class RolePage extends ConsumerWidget {
  const RolePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.appName), automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.rolePrompt, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 20),
            _RoleCard(
              icon: Icons.agriculture_rounded,
              title: l.roleFarmerTitle,
              desc: l.roleFarmerDesc,
              onTap: () {
                ref.read(roleDraftProvider.notifier).state = UserRole.farmer;
                GoRouter.of(context).push(P.farmerSetup);
              },
            ),
            const SizedBox(height: 12),
            _RoleCard(
              icon: Icons.engineering_rounded,
              title: l.roleProviderTitle,
              desc: l.roleProviderDesc,
              onTap: () {
                ref.read(roleDraftProvider.notifier).state = UserRole.provider;
                GoRouter.of(context).push(P.providerSetup);
              },
            ),
          ],
        ),
      ),
    );
  }
}

final roleDraftProvider = StateProvider<UserRole?>((ref) => null);

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String desc;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: ShapeDecoration(
                  color: theme.colorScheme.primaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Icon(
                  icon,
                  size: 26,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 3),
                    Text(
                      desc,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

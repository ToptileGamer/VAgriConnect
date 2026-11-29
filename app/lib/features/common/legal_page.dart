import 'package:flutter/material.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

/// Privacy policy page for the pilot (PRD FR-U2). States plainly what this
/// demo stores on the device and which permissions a release build would
/// ask for. Every string is localized.
class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l.privacyTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Text(l.privacyTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            l.profileVersion,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          _Section(title: l.privacyCollectTitle, body: l.privacyCollectBody),
          _Section(title: l.privacyPaymentsTitle, body: l.privacyPaymentsBody),
          _Section(title: l.privacyWeatherTitle, body: l.privacyWeatherBody),
          _Section(
            title: l.privacyPermissionsTitle,
            body: l.privacyPermissionsBody,
          ),
          _Section(title: l.privacyDeleteTitle, body: l.privacyDeleteBody),
          _Section(title: l.privacyContactTitle, body: l.privacyContactBody),
        ],
      ),
    );
  }
}

/// Simple titled paragraph block, shared shape with the terms page.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(
            body,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
          ),
        ],
      ),
    );
  }
}

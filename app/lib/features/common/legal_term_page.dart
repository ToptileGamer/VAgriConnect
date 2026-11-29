import 'package:flutter/material.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

/// Terms and conditions page (PRD FR-U2). Plain, factual copy for the
/// pilot: what the app does, what it does not promise, and the fair-use
/// rules for both sides. Every string is localized.
class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l.termsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Text(l.termsTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            l.profileVersion,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          _Section(
            title: l.termsScopeTitle,
            body: l.termsScopeBody,
          ),
          _Section(
            title: l.termsRatesTitle,
            body: l.termsRatesBody,
          ),
          _Section(
            title: l.termsPaymentTitle,
            body: l.termsPaymentBody,
          ),
          _Section(
            title: l.termsCancelTitle,
            body: l.termsCancelBody,
          ),
          _Section(
            title: l.termsJobsTitle,
            body: l.termsJobsBody,
          ),
          _Section(
            title: l.termsRatingsTitle,
            body: l.termsRatingsBody,
          ),
          _Section(
            title: l.termsConductTitle,
            body: l.termsConductBody,
          ),
        ],
      ),
    );
  }
}

/// Simple titled paragraph block used by both legal pages.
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

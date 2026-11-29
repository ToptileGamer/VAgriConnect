import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import 'otp_session.dart';

/// Step 1 of sign-in: phone entry, then a six digit OTP by SMS.
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _phone = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _send() {
    final l = AppLocalizations.of(context)!;
    final digits = _phone.text.trim();
    if (digits.length != 10 || !RegExp(r'^\d{10}$').hasMatch(digits)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.loginInvalidPhone),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() => _sending = true);
    ref.read(otpActionsProvider).send(digits);
    GoRouter.of(context).push(P.otp);
    setState(() => _sending = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.appName), automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.loginTitle, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text(
              l.loginSubtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              autofocus: true,
              decoration: InputDecoration(
                labelText: l.loginPhoneHint,
                prefixIcon: const Icon(Icons.phone_rounded),
                counterText: '',
              ),
              onSubmitted: (_) => _send(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _sending ? null : _send,
                child: Text(l.loginVerify),
              ),
            ),
            const Spacer(),
            Center(
              child: Text(
                l.homePilotNote,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

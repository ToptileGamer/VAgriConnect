import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaagriconnect/l10n/app_localizations.dart';

import '../../app/router.dart';
import '../../data/models/enums.dart';
import '../../data/providers.dart';
import '../../shared/ui/common.dart';
import 'otp_session.dart';

/// Step 2 of sign-in: verify the six digit OTP. The demo note shows the code
/// because no real SMS gateway is wired to the frontend build.
class OtpPage extends ConsumerStatefulWidget {
  const OtpPage({super.key});

  @override
  ConsumerState<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends ConsumerState<OtpPage> {
  final _code = TextEditingController();
  int _resendIn = 30;
  Timer? _timer;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _resendIn = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_resendIn <= 1) {
        t.cancel();
      }
      setState(() => _resendIn = (_resendIn - 1).clamp(0, 30));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final l = AppLocalizations.of(context)!;
    final session = ref.read(otpSessionProvider);
    if (session == null) {
      GoRouter.of(context).go(P.login);
      return;
    }
    if (_code.text.trim().length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.otpInvalid),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() => _busy = true);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    if (_code.text.trim() != session.code) {
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.otpWrong),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    final existing = ref.read(appDataProvider).user;
    if (!mounted) return;
    if (existing == null) {
      await GoRouter.of(context).pushReplacement(P.role);
    } else {
      // Returning user with a linked account: straight into the app shell.
      GoRouter.of(context).go(
        existing.role == UserRole.provider ? P.provider : P.home,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final session = ref.watch(otpSessionProvider);
    final phone = session?.phone ?? '';

    return Scaffold(
      appBar: AppBar(title: Text(l.otpTitle)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.otpTitle, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text(
              l.otpSubtitle('+91 $phone'),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 22),
            TextField(
              controller: _code,
              keyboardType: TextInputType.number,
              maxLength: 6,
              autofocus: true,
              style: theme.textTheme.headlineMedium?.copyWith(
                letterSpacing: 8,
                fontWeight: FontWeight.w600,
              ),
              decoration: const InputDecoration(counterText: ''),
              onSubmitted: (_) => _verify(),
            ),
            const SizedBox(height: 14),
            InfoBanner(
              icon: Icons.info_outline_rounded,
              text: l.otpDemoNote(session?.code ?? ''),
              tone: InfoTone.info,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _busy ? null : _verify,
                child: _busy
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l.otpVerify),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: _resendIn > 0
                  ? Text(
                      l.otpResendIn('$_resendIn'),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    )
                  : TextButton(
                      onPressed: () {
                        ref.read(otpActionsProvider).resend(session);
                        _startTimer();
                      },
                      child: Text(l.otpResend),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

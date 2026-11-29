import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pending OTP between the phone entry and verification screens. In the demo
/// build the gateway is simulated and the code is shown on the OTP screen.
class OtpSession {
  const OtpSession({
    required this.phone,
    required this.code,
    required this.sentAt,
  });

  final String phone;
  final String code;
  final DateTime sentAt;

  OtpSession resend() => OtpSession(
        phone: phone,
        code: _freshCode(),
        sentAt: DateTime.now(),
      );
}

String _freshCode() =>
    '${DateTime.now().millisecondsSinceEpoch % 1000000}'.padLeft(6, '0');

final otpSessionProvider = StateProvider<OtpSession?>((ref) => null);

class OtpActions {
  OtpActions(this._ref);
  final Ref _ref;

  void send(String phone) {
    _ref.read(otpSessionProvider.notifier).state = OtpSession(
      phone: phone,
      code: _freshCode(),
      sentAt: DateTime.now(),
    );
  }

  OtpSession? resend(OtpSession? current) {
    if (current == null) return null;
    final next = current.resend();
    _ref.read(otpSessionProvider.notifier).state = next;
    return next;
  }
}

final otpActionsProvider = Provider<OtpActions>((ref) => OtpActions(ref));

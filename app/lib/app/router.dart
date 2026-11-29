import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/models/enums.dart';
import '../data/providers.dart';
import '../features/auth/login_page.dart';
import '../features/auth/otp_page.dart';
import '../features/auth/role_page.dart';
import '../features/auth/setup_farmer.dart';
import '../features/auth/setup_provider.dart';
import '../features/booking/booking_detail_page.dart';
import '../features/booking/bookings_page.dart';
import '../features/booking/payment_page.dart';
import '../features/booking/receipt_page.dart';
import '../features/common/legal_page.dart';
import '../features/common/legal_term_page.dart';
import '../features/common/notifications_page.dart';
import '../features/common/profile_page.dart';
import '../features/farmer/create_booking_page.dart';
import '../features/farmer/home_page.dart';
import '../features/farmer/listing_detail_page.dart';
import '../features/farmer/search_page.dart';
import '../features/provider/listing_form_page.dart';
import '../features/provider/provider_booking_page.dart';
import '../features/provider/provider_dashboard_page.dart';
import '../features/provider/provider_listings_page.dart';
import '../features/shell/shell_page.dart';

/// Route paths, kept as constants to avoid string scatter across screens.
final class P {
  P._();
  static const login = '/login';
  static const otp = '/otp';
  static const role = '/role';
  static const farmerSetup = '/setup-farmer';
  static const providerSetup = '/setup-provider';

  static const home = '/home';
  static const search = '/search';
  static const listingDetail = '/listing/:id';
  static const createBooking = '/book/:id';

  static const bookings = '/bookings';
  static const bookingDetail = '/bookings/:id';
  static const payment = '/pay/:id';
  static const receipt = '/receipt/:id';

  static const provider = '/prov';
  static const providerListings = '/prov/listings';
  static const listingForm = '/prov/listing-form';
  static const providerBooking = '/prov/booking/:id';

  static const profile = '/profile';

  /// The provider shell needs its own profile path: two shells registering
  /// the same '/profile' path makes go_router resolve the farmer (customer)
  /// shell first, which drops a provider straight into the customer tabs.
  static const providerProfile = '/prov/profile';
  static const notifications = '/notifications';
  static const privacy = '/privacy';
  static const terms = '/terms';

  static final authPaths = <String>{
    login,
    otp,
    role,
    farmerSetup,
    providerSetup,
  };

  /// Concrete path for a parametrized route, e.g. bookingDetail + id.
  static String withId(String pattern, String id) =>
      pattern.replaceAll(':id', id);
}

final routerProvider = Provider<GoRouter>((ref) {
  final data = ref.read(appDataProvider);
  return GoRouter(
    initialLocation: data.user == null ? P.login : (data.user!.role == UserRole.provider ? P.provider : P.home),
    routes: [
      // ------------------------------------------------------------- auth
      GoRoute(path: P.login, builder: (_, s) => const LoginPage()),
      GoRoute(path: P.otp, builder: (_, s) => const OtpPage()),
      GoRoute(path: P.role, builder: (_, s) => const RolePage()),
      GoRoute(
        path: P.farmerSetup,
        builder: (_, s) => const FarmerSetupPage(),
      ),
      GoRoute(
        path: P.providerSetup,
        builder: (_, s) => const ProviderSetupPage(),
      ),

      // ------------------------------------------------- farmer shell
      StatefulShellRoute.indexedStack(
        builder: (_, st, shell) => ShellPage(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: P.home, builder: (_, s) => const HomePage()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: P.search, builder: (_, s) => const SearchPage()),
            GoRoute(
              path: P.listingDetail,
              builder: (_, s) => ListingDetailPage(
                listingId: s.pathParameters['id']!,
              ),
            ),
            GoRoute(
              path: P.createBooking,
              builder: (_, s) =>
                  CreateBookingPage(listingId: s.pathParameters['id']!),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: P.bookings, builder: (_, s) => const BookingsPage()),
            GoRoute(
              path: P.bookingDetail,
              builder: (_, s) =>
                  BookingDetailPage(bookingId: s.pathParameters['id']!),
            ),
            GoRoute(
              path: P.payment,
              builder: (_, s) => PaymentPage(bookingId: s.pathParameters['id']!),
            ),
            GoRoute(
              path: P.receipt,
              builder: (_, s) => ReceiptPage(bookingId: s.pathParameters['id']!),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: P.profile, builder: (_, s) => const ProfilePage()),
          ]),
        ],
      ),

      // ------------------------------------------------ provider shell
      StatefulShellRoute.indexedStack(
        builder: (_, st, shell) => ShellPage(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: P.provider,
              builder: (_, s) => const ProviderDashboardPage(),
            ),
            GoRoute(
              path: P.providerBooking,
              builder: (_, s) =>
                  ProviderBookingPage(bookingId: s.pathParameters['id']!),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: P.providerListings,
              builder: (_, s) => const ProviderListingsPage(),
            ),
            GoRoute(
              path: P.listingForm,
              builder: (_, s) => ListingFormPage(
                listingId: s.uri.queryParameters['id'],
              ),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: P.providerProfile,
              builder: (_, s) => const ProfilePage(),
            ),
          ]),
        ],
      ),

      // ------------------------------------------------------- shared
      GoRoute(
        path: P.notifications,
        builder: (_, s) => const NotificationsPage(),
      ),
      GoRoute(path: P.privacy, builder: (_, s) => const PrivacyPage()),
      GoRoute(path: P.terms, builder: (_, s) => const TermsPage()),
    ],
    errorBuilder: (_, s) => const ShellFallback(),
  );
});

/// Shown when a route cannot be matched.
class ShellFallback extends StatelessWidget {
  const ShellFallback({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Screen not found'),
      ),
    );
  }
}

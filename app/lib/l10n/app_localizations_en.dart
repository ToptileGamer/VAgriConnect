// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'VAgriConnect';

  @override
  String get appTagline =>
      'Tractors, machinery and farm labour, booked in a few taps';

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navBookings => 'Bookings';

  @override
  String get navJobs => 'Jobs';

  @override
  String get navListings => 'Listings';

  @override
  String get navProfile => 'Profile';

  @override
  String get navNotifications => 'Notifications';

  @override
  String get language => 'Language';

  @override
  String get languageEn => 'English';

  @override
  String get languageKn => 'Kannada';

  @override
  String get cancel => 'Cancel';

  @override
  String get back => 'Back';

  @override
  String get done => 'Done';

  @override
  String get retry => 'Retry';

  @override
  String get confirm => 'Confirm';

  @override
  String get close => 'Close';

  @override
  String get reject => 'Reject';

  @override
  String get accept => 'Accept';

  @override
  String get view => 'View';

  @override
  String get share => 'Share';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get fullName => 'Full name';

  @override
  String get phone => 'Phone number';

  @override
  String get village => 'Village';

  @override
  String get distance => 'Distance';

  @override
  String get ratingLabel => 'Rating';

  @override
  String get optional => 'optional';

  @override
  String get loginTitle => 'Sign in with your phone number';

  @override
  String get loginSubtitle =>
      'We send a 6 digit code by SMS. No password needed.';

  @override
  String get loginPhoneHint => '10 digit mobile number';

  @override
  String get loginVerify => 'Send code';

  @override
  String get loginInvalidPhone => 'Enter a valid 10 digit mobile number.';

  @override
  String get otpTitle => 'Enter the 6 digit code';

  @override
  String otpSubtitle(String phone) {
    return 'Sent by SMS to $phone.';
  }

  @override
  String get otpVerify => 'Verify and continue';

  @override
  String get otpInvalid => 'Enter the 6 digit code from the SMS.';

  @override
  String get otpWrong => 'The code is not correct. Check it and try again.';

  @override
  String otpDemoNote(String code) {
    return 'Demo build: the code is $code.';
  }

  @override
  String otpResendIn(String seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get otpResend => 'Resend code';

  @override
  String get rolePrompt => 'You are new here. What do you do?';

  @override
  String get roleFarmerTitle => 'I need work done';

  @override
  String get roleFarmerDesc =>
      'Book tractors, machinery or labour for my farm.';

  @override
  String get roleProviderTitle => 'I provide work';

  @override
  String get roleProviderDesc =>
      'List my machinery or labour team and get jobs.';

  @override
  String get roleFarmer => 'Farmer';

  @override
  String get roleProvider => 'Provider';

  @override
  String get farmerNameTitle => 'Set up your profile';

  @override
  String get farmerVillageHint => 'Village or taluk';

  @override
  String get farmSection => 'Your farms';

  @override
  String get farmAdd => 'Add farm';

  @override
  String get farmName => 'Farm name';

  @override
  String get farmAcreage => 'Acreage';

  @override
  String get farmAcreageSuffix => 'acres';

  @override
  String get farmPinNote =>
      'Pin your farm on the map in a later update. For now set the village and acreage.';

  @override
  String get farmEdit => 'Edit farm';

  @override
  String get farmSave => 'Save farm';

  @override
  String get farmRemoveConfirm =>
      'Remove this farm? Bookings that use it stay in your history.';

  @override
  String get provideNameTitle => 'Set up your provider profile';

  @override
  String get setupFinish => 'Start using VAgriConnect';

  @override
  String homeGreeting(String name) {
    return 'Hello $name';
  }

  @override
  String get homeSearchHint =>
      'What work do you need? Tractor, sprayer, labour...';

  @override
  String get homeCategories => 'Services';

  @override
  String get homeActiveBookings => 'Active bookings';

  @override
  String get homeNoActiveBookings => 'No active bookings right now.';

  @override
  String get homeViewAll => 'View all';

  @override
  String get homePilotNote => 'Pilot: Tumakuru district, Karnataka.';

  @override
  String get catPloughing => 'Ploughing';

  @override
  String get catTillage => 'Tillage';

  @override
  String get catHarvesting => 'Harvesting';

  @override
  String get catSpraying => 'Spraying';

  @override
  String get catTransport => 'Transport';

  @override
  String get catLabour => 'Labour';

  @override
  String get catSowing => 'Sowing';

  @override
  String get catIrrigation => 'Irrigation';

  @override
  String get filterTitle => 'Filters';

  @override
  String get filterType => 'Type';

  @override
  String get typeMachinery => 'Machinery';

  @override
  String get typeLabour => 'Labour';

  @override
  String get filterMaxPrice => 'Max price';

  @override
  String get filterMaxDistance => 'Within';

  @override
  String get filterMinRating => 'Min rating';

  @override
  String get filterAny => 'Any';

  @override
  String get filterApply => 'Apply filters';

  @override
  String get filterReset => 'Reset';

  @override
  String get searchDate => 'On date';

  @override
  String get searchResultsFor => 'Results';

  @override
  String get searchNoResults =>
      'No providers match. Try widening the filters or the date.';

  @override
  String resultsCount(int count, String operation, String village) {
    return '$count providers for $operation near $village';
  }

  @override
  String get sortRecommended => 'Recommended';

  @override
  String get sortCheapest => 'Lowest price';

  @override
  String get sortNearest => 'Nearest';

  @override
  String rankDistance(String km) {
    return '$km km away';
  }

  @override
  String rankReasonCheap(String pct) {
    return 'price $pct below average';
  }

  @override
  String rankReasonRate(String rating) {
    return '$rating rating';
  }

  @override
  String get rankReasonClose => 'very close to your farm';

  @override
  String rankReasonJobs(int count) {
    return '$count jobs completed';
  }

  @override
  String get badgeNew => 'New';

  @override
  String get badgeVerified => 'Verified';

  @override
  String get badgeHigherThanUsual => 'Higher than usual';

  @override
  String get recommended => 'Recommended';

  @override
  String listingRatePerHour(String rate) {
    return '$rate per hour';
  }

  @override
  String listingRatePerAcre(String rate) {
    return '$rate per acre';
  }

  @override
  String listingRatePerDay(String rate) {
    return '$rate per day';
  }

  @override
  String get listingOperatorIncluded => 'Operator included';

  @override
  String get listingOperatorExcluded => 'Operator not included';

  @override
  String get listingFuelIncluded => 'Fuel included';

  @override
  String get listingFuelExcluded => 'Fuel excluded';

  @override
  String listingWorkers(int count) {
    return '$count workers';
  }

  @override
  String get listingUnavailableDate => 'Not available on this date';

  @override
  String listingOutOfRadius(String km, int radius) {
    return 'Your farm is $km km away. This provider covers only $radius km.';
  }

  @override
  String get listingAbout => 'Details';

  @override
  String get listingProvider => 'Provider';

  @override
  String get listingReviews => 'Reviews';

  @override
  String get listingNoReviews =>
      'No reviews yet. Jobs completed by this provider appear here after farmers confirm completion.';

  @override
  String get listingEstimate => 'Estimated cost';

  @override
  String get listingBook => 'Book now';

  @override
  String get jobDetails => 'Job details';

  @override
  String get detailModel => 'Model';

  @override
  String get detailSkills => 'Skills';

  @override
  String detailServiceArea(int radius) {
    return 'Service radius: $radius km';
  }

  @override
  String detailBase(String village) {
    return 'Based in $village';
  }

  @override
  String get verifiedBooking => 'Verified booking';

  @override
  String get estimateTitle => 'Cost estimate';

  @override
  String estimateBase(String qty, String rate) {
    return 'Base charge ($qty x $rate)';
  }

  @override
  String estimateTravel(String km, String rate) {
    return 'Travel charge ($km km x $rate)';
  }

  @override
  String get estimateOperator => 'Operator charge';

  @override
  String get estimateFuel => 'Fuel charge';

  @override
  String get estimatePlatform => 'Platform fee';

  @override
  String estimateRange(String min, String max) {
    return '$min to $max';
  }

  @override
  String get estimateRangeNote =>
      'Final amount depends on field conditions. The range covers 10 percent on either side.';

  @override
  String estimateTypical(String operation, String min, String max) {
    return 'Typical local rate for $operation: $min to $max';
  }

  @override
  String get bookingDate => 'Job date';

  @override
  String get bookingStartTime => 'Start time';

  @override
  String get bookingAcreage => 'Area to cover';

  @override
  String get bookingDuration => 'Duration';

  @override
  String get bookingDays => 'Days';

  @override
  String get bookingHours => 'Hours';

  @override
  String get bookingWorkersNeeded => 'Workers needed';

  @override
  String get bookingOperation => 'Operation';

  @override
  String get bookingSelectFarm => 'Select farm';

  @override
  String get bookingNoFarm => 'Add a farm first to book a service.';

  @override
  String get bookingAddFarm => 'Add farm';

  @override
  String get bookingContinue => 'Continue to payment';

  @override
  String weatherTitle(String date) {
    return 'Weather on $date';
  }

  @override
  String weatherOk(String operation) {
    return 'Conditions look suitable for $operation. You can book this date.';
  }

  @override
  String weatherWarn(String operation) {
    return 'Weather may not suit $operation on this date.';
  }

  @override
  String weatherRain(int pct) {
    return 'Rain chance $pct percent';
  }

  @override
  String weatherWind(String kmh) {
    return 'Wind $kmh km/h';
  }

  @override
  String weatherRainMm(String mm) {
    return 'Rainfall $mm mm';
  }

  @override
  String get weatherAltDates => 'Better dates nearby';

  @override
  String get weatherAdviceNote =>
      'Advice only. This uses rules set for this pilot. The final decision is yours.';

  @override
  String get weatherSource =>
      'Forecast data: Open-Meteo. Rules: pilot defaults.';

  @override
  String get weatherUnavailable =>
      'Forecast unavailable right now. Choose the date you prefer; you can still cancel later as per rules.';

  @override
  String get paymentTitle => 'Pay with UPI';

  @override
  String get paymentAmount => 'Amount to pay';

  @override
  String get paymentUpiSheet => 'Choose a UPI app (test mode)';

  @override
  String get paymentGPay => 'Google Pay';

  @override
  String get paymentPhonePe => 'PhonePe';

  @override
  String get paymentAnyUpi => 'Any UPI app';

  @override
  String get paymentTestNote =>
      'Test mode. No real money moves. A failed payment leaves the booking unpaid, and you can retry.';

  @override
  String paymentPayNow(String amount) {
    return 'Pay $amount';
  }

  @override
  String get waitingPayment => 'Waiting for payment result...';

  @override
  String get simulateFailure => 'Mark payment failed (for demo)';

  @override
  String get paymentSuccess => 'Payment received';

  @override
  String get paymentFailed => 'Payment failed or cancelled';

  @override
  String get paymentFailedDesc =>
      'Your booking is still unpaid and not confirmed. You can retry the payment now.';

  @override
  String get paymentSuccessDesc =>
      'Verified against the test gateway record. Your request is now with the provider.';

  @override
  String get receiptTitle => 'Receipt';

  @override
  String get receiptBookingId => 'Booking';

  @override
  String get receiptTxnId => 'Transaction';

  @override
  String get receiptStatus => 'Status';

  @override
  String get receiptPaymentTime => 'Paid at';

  @override
  String get bookingsTitle => 'My bookings';

  @override
  String get bookingsEmpty =>
      'No bookings yet. Search for a service and make your first booking.';

  @override
  String get bookingsUpcoming => 'Upcoming';

  @override
  String get bookingsHistory => 'History';

  @override
  String get statePendingPayment => 'Payment pending';

  @override
  String get stateAwaitingProvider => 'Waiting for provider';

  @override
  String get stateAccepted => 'Accepted';

  @override
  String get stateInProgress => 'Work in progress';

  @override
  String get stateCompleted => 'Completed';

  @override
  String get stateRejected => 'Rejected';

  @override
  String get stateCancelled => 'Cancelled';

  @override
  String get stateExpired => 'Expired';

  @override
  String get stateDisputed => 'Disputed';

  @override
  String get stateCreated => 'Order created';

  @override
  String get statePaymentSuccess => 'Payment verified';

  @override
  String get statePaymentFailed => 'Payment failed';

  @override
  String get stateRefunded => 'Refunded';

  @override
  String get stateRefundPending => 'Refund processing';

  @override
  String get bookingDetailTitle => 'Booking details';

  @override
  String get bookingSchedule => 'Schedule';

  @override
  String get bookingFarm => 'Farm';

  @override
  String get bookingProvider => 'Provider';

  @override
  String get bookingTotal => 'Total paid';

  @override
  String get bookingPayPending => 'Complete payment';

  @override
  String get bookingCancel => 'Cancel booking';

  @override
  String get bookingCancelConfirm =>
      'Cancel this booking? Refund depends on timing: full before acceptance, 80 percent more than a day ahead, 50 percent within a day.';

  @override
  String bookingCancelledRefund(String amount) {
    return 'Refund of $amount will be recorded.';
  }

  @override
  String get timelineTitle => 'Progress';

  @override
  String get confirmCompletion => 'Confirm completion';

  @override
  String get rateTitle => 'Rate this service';

  @override
  String rateQuestion(String provider) {
    return 'How was $provider?';
  }

  @override
  String get rateCommentHint => 'Say how the work went (optional)';

  @override
  String get rateSubmit => 'Submit rating';

  @override
  String get rateOnceNote => 'You can rate each completed booking once.';

  @override
  String get providerResponseTime =>
      'Responds within 12 hours. Request auto expires after that.';

  @override
  String get providerDashboard => 'Provider home';

  @override
  String get providerRequests => 'Requests';

  @override
  String get providerScheduleEmpty =>
      'No upcoming jobs. Listing availability stays under your control.';

  @override
  String get providerSchedule => 'Schedule';

  @override
  String get providerEarnings => 'Earnings';

  @override
  String get providerEarningsSettled => 'Settled (simulated)';

  @override
  String get providerEarningsPending => 'Pending settlement';

  @override
  String get providerJobsDone => 'Jobs completed';

  @override
  String get providerAvgRating => 'Average rating';

  @override
  String get providerListingSection => 'Your listings';

  @override
  String get providerNoListings =>
      'No listings yet. Add machinery or labour to start receiving requests.';

  @override
  String get listingCreate => 'Add listing';

  @override
  String get listingEdit => 'Edit listing';

  @override
  String get listingType => 'Listing type';

  @override
  String get listingCategory => 'Category';

  @override
  String get listingTitle => 'Title';

  @override
  String get listingTitleHint => 'For example: John Deere 5310 with rotavator';

  @override
  String get listingRate => 'Rate';

  @override
  String get listingRateUnit => 'Rate unit';

  @override
  String get unitHour => 'per hour';

  @override
  String get unitAcre => 'per acre';

  @override
  String get unitDay => 'per day';

  @override
  String get listingOperator => 'Operator included?';

  @override
  String get listingFuel => 'Fuel included?';

  @override
  String get listingWorkersCount => 'Number of workers';

  @override
  String get listingSkill => 'Skills';

  @override
  String get listingSkillHint =>
      'For example: weeding, harvesting, transplanting';

  @override
  String get listingTravelPerKm => 'Travel charge per km';

  @override
  String get listingServiceRadius => 'Service radius in km';

  @override
  String get listingActive => 'Active';

  @override
  String get listingPaused => 'Paused';

  @override
  String get listingAvailability => 'Availability';

  @override
  String get availabilityNote =>
      'Tap a date to block it. Booked dates are marked by the system.';

  @override
  String get listingSave => 'Save listing';

  @override
  String requestFrom(String name) {
    return 'Request from $name';
  }

  @override
  String get requestAccept => 'Accept job';

  @override
  String get requestReject => 'Decline';

  @override
  String get markDone => 'Mark work done';

  @override
  String requestDeadline(String time) {
    return 'Farmer expects a response by $time. Requests auto expire after 12 hours.';
  }

  @override
  String get providerWaitingConfirm =>
      'Waiting for the farmer to confirm completion. Earnings settle after that.';

  @override
  String get requestRejectConfirm =>
      'Decline this request? The farmer\'s payment is refunded in full.';

  @override
  String get requestDeclinedByProvider => 'Declined by provider';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifEmpty =>
      'Nothing yet. Booking and payment events appear here.';

  @override
  String notifNewRequest(String title) {
    return 'New request: $title';
  }

  @override
  String notifAccepted(String title) {
    return 'Booking accepted: $title';
  }

  @override
  String notifRejected(String title) {
    return 'Booking declined: $title';
  }

  @override
  String notifPaymentSuccess(String title) {
    return 'Payment verified for $title';
  }

  @override
  String notifPaymentFailed(String title) {
    return 'Payment failed for $title';
  }

  @override
  String notifRefund(String title) {
    return 'Refund recorded for $title';
  }

  @override
  String notifCompleted(String title) {
    return 'Marked done: $title';
  }

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileLogout => 'Sign out';

  @override
  String get logoutConfirm => 'Sign out of VAgriConnect on this device?';

  @override
  String get profileLanguage => 'App language';

  @override
  String get profileLegal => 'Legal';

  @override
  String get profilePrivacy => 'Privacy policy';

  @override
  String get profileTerms => 'Terms and conditions';

  @override
  String get profileVersion => 'Version 0.1.0';

  @override
  String get privacyTitle => 'Privacy policy';

  @override
  String get termsTitle => 'Terms and conditions';

  @override
  String get errGeneric => 'Something went wrong. Please try again.';

  @override
  String get errNetwork => 'Network error. Check your connection and retry.';

  @override
  String get errOfflineWeather =>
      'Showing pilot sample forecast instead of live data.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get nextLabel => 'Next';

  @override
  String get deleteLabel => 'Delete';

  @override
  String get saveLabel => 'Save';

  @override
  String get notifMarkAllRead => 'Mark all read';

  @override
  String get privacyCollectTitle => 'What this app stores';

  @override
  String get privacyCollectBody =>
      'VAgriConnect is a pilot app for Tumakuru district, Karnataka. In this build your name, phone number, role, language preference, farm details, bookings, payment records and listings are stored only on this device. Nothing is uploaded to a server.';

  @override
  String get privacyPaymentsTitle => 'Bookings and payments';

  @override
  String get privacyPaymentsBody =>
      'Bookings you create stay in the app. The UPI payment step is a simulated test gateway: no real money moves, no bank or UPI account is read, and no payment credentials are collected.';

  @override
  String get privacyWeatherTitle => 'Weather data';

  @override
  String get privacyWeatherBody =>
      'The work-day advice card fetches a public weather forecast from Open-Meteo for the farm location set in your profile. The request contains approximate village coordinates only. When the network is unavailable the app shows a clearly labelled sample forecast instead.';

  @override
  String get privacyPermissionsTitle => 'Permissions';

  @override
  String get privacyPermissionsBody =>
      'The pilot does not need device permissions. A later version may ask for coarse location to place your farm near your village, and for notification permission about booking updates. You will be asked consent before either permission is used.';

  @override
  String get privacyDeleteTitle => 'Deletion and sign out';

  @override
  String get privacyDeleteBody =>
      'Sign out keeps your data on the device so you can return without retyping details. Deleting the app storage removes every record locally. You can also remove farms and listings from the profile and listings screens at any time.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String get privacyContactBody =>
      'Questions about privacy in the pilot can be sent to the VAgriConnect team. The contact details of the pilot facilitator are shared on the pilot notice board in your village.';

  @override
  String get termsScopeTitle => 'What this app is';

  @override
  String get termsScopeBody =>
      'VAgriConnect helps farmers find provider machinery and labour services, compare a fair estimate and book a work day. It is not the party that performs the work; that responsibility stays with the provider you book.';

  @override
  String get termsRatesTitle => 'Estimates and rates';

  @override
  String get termsRatesBody =>
      'Every booking shows an estimate range built from the listed rate, the travel charge and typical local reference rates for the district, shown in a band roughly 10 percent lower or higher than the central figure. Field conditions can move the final amount within that band.';

  @override
  String get termsPaymentTitle => 'Payment before work starts';

  @override
  String get termsPaymentBody =>
      'The day is confirmed by paying first. After a successful payment the request goes to the provider. If the provider declines, the paid amount is refunded in full. In this build payments run on a test gateway and no real money is taken.';

  @override
  String get termsCancelTitle => 'Cancellations and refunds';

  @override
  String get termsCancelBody =>
      'Cancelling before the provider accepts refunds the full amount. After acceptance, cancelling more than 24 hours before work starts refunds 80 percent; cancelling within 24 hours refunds 50 percent. The platform fee, Flat 20 rupees or 2 percent whichever is higher, is not refunded.';

  @override
  String get termsJobsTitle => 'Completion of work';

  @override
  String get termsJobsBody =>
      'The provider marks the work done, then the farmer confirms completion. Earnings for the provider settle only after that confirmation. Booking records keep the timestamps for each of these steps.';

  @override
  String get termsRatingsTitle => 'Ratings and reviews';

  @override
  String get termsRatingsBody =>
      'Each completed booking can be rated once, with an optional comment. Reviews should describe the work that actually happened. Reviews advertising unrelated services are removed, and providers cannot write reviews for their own listings.';

  @override
  String get termsConductTitle => 'Fair use';

  @override
  String get termsConductBody =>
      'Do not book with false details, reject paid bookings without cause or misuse the test payment sheet. The pilot team can suspend accounts that break these terms.';
}

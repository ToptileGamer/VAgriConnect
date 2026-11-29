// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appName => 'VAgriConnect';

  @override
  String get appTagline =>
      'ಟ್ರಾಕ್ಟರ್, ಯಂತ್ರಗಳು ಮತ್ತು ಬೇಸಾಯ ಕೆಲಸಗಾರರು, ಕೆಲವೇ ಹಂತಗಳಲ್ಲಿ ಬುಕ್ ಮಾಡಿ';

  @override
  String get navHome => 'ಮುಖಪುಟ';

  @override
  String get navSearch => 'ಹುಡುಕು';

  @override
  String get navBookings => 'ಬುಕಿಂಗ್ಗಳು';

  @override
  String get navJobs => 'ಕೆಲಸಗಳು';

  @override
  String get navListings => 'ಪಟ್ಟಿಗಳು';

  @override
  String get navProfile => 'ಪ್ರೊಫೈಲ್';

  @override
  String get navNotifications => 'ಸೂಚನೆಗಳು';

  @override
  String get language => 'ಭಾಷೆ';

  @override
  String get languageEn => 'English';

  @override
  String get languageKn => 'ಕನ್ನಡ';

  @override
  String get cancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get back => 'ಹಿಂದೆ';

  @override
  String get done => 'ಆಗಿದೆ';

  @override
  String get retry => 'ಪುನಃ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get confirm => 'ದೃಢೀಕರಿಸಿ';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get reject => 'ನಿರಾಕರಿಸಿ';

  @override
  String get accept => 'ಒಪ್ಪಿಗೆ';

  @override
  String get view => 'ನೋಡಿ';

  @override
  String get share => 'ಹಂಚಿ';

  @override
  String get edit => 'ಬದಲಿಸಿ';

  @override
  String get add => 'ಸೇರಿಸಿ';

  @override
  String get fullName => 'ಪೂರ್ಣ ಹೆಸರು';

  @override
  String get phone => 'ದೂರವಾಣಿ ಸಂಖ್ಯೆ';

  @override
  String get village => 'ಗ್ರಾಮ';

  @override
  String get distance => 'ದೂರ';

  @override
  String get ratingLabel => 'ರೇಟಿಂಗ್';

  @override
  String get optional => 'ಐಚ್ಛಿಕ';

  @override
  String get loginTitle => 'ದೂರವಾಣಿ ಸಂಖ್ಯೆಯಿಂದ ಪ್ರವೇಶಿಸಿ';

  @override
  String get loginSubtitle =>
      'ಎಸ್ಎಂಎಸ್ ಮೂಲಕ 6 ಅಂಕಿಯ ಸಂಕೇತ ಕಳುಹಿಸುತ್ತೇವೆ. ಗುಪ್ತಪದ ಅಗತ್ಯವಿಲ್ಲ.';

  @override
  String get loginPhoneHint => '10 ಅಂಕಿಯ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ';

  @override
  String get loginVerify => 'ಸಂಕೇತ ಕಳುಹಿಸಿ';

  @override
  String get loginInvalidPhone => 'ಸರಿಯಾದ 10 ಅಂಕಿಯ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ನಮೂದಿಸಿ.';

  @override
  String get otpTitle => '6 ಅಂಕಿಯ ಸಂಕೇತ ನಮೂದಿಸಿ';

  @override
  String otpSubtitle(String phone) {
    return '$phone ಗೆ ಎಸ್ಎಂಎಸ್ ಮೂಲಕ ಕಳುಹಿಸಲಾಗಿದೆ.';
  }

  @override
  String get otpVerify => 'ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಮುಂದುವರಿಸಿ';

  @override
  String get otpInvalid => 'ಎಸ್ಎಂಎಸ್ ನಿಂದ 6 ಅಂಕಿಯ ಸಂಕೇತ ನಮೂದಿಸಿ.';

  @override
  String get otpWrong => 'ಸಂಕೇತ ಸರಿಯಾಗಿಲ್ಲ. ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಪುನಃ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String otpDemoNote(String code) {
    return 'ಡೆಮೊ ಆವೃತ್ತಿ: ಸಂಕೇತ $code.';
  }

  @override
  String otpResendIn(String seconds) {
    return '$seconds ಸೆಕೆಂಡುಗಳಲ್ಲಿ ಮರು ಕಳುಹಿಸಿ';
  }

  @override
  String get otpResend => 'ಮರು ಕಳುಹಿಸಿ';

  @override
  String get rolePrompt => 'ನೀವು ಹೊಸಬರು. ನಿಮ್ಮ ಕೆಲಸ ಏನು?';

  @override
  String get roleFarmerTitle => 'ನನಗೆ ಕೆಲಸ ಬೇಕು';

  @override
  String get roleFarmerDesc =>
      'ಟ್ರಾಕ್ಟರ್, ಯಂತ್ರಗಳು ಅಥವಾ ಬೇಸಾಯ ಕೆಲಸಗಾರರನ್ನು ಬುಕ್ ಮಾಡಿ.';

  @override
  String get roleProviderTitle => 'ನಾನು ಕೆಲಸ ನೀಡುತ್ತೇನೆ';

  @override
  String get roleProviderDesc =>
      'ನನ್ನ ಯಂತ್ರ ಅಥವಾ ಕೆಲಸಗಾರ ತಂಡವನ್ನು ಪಟ್ಟಿ ಮಾಡಿ ಕೆಲಸ ಪಡೆ.';

  @override
  String get roleFarmer => 'ರೈತ';

  @override
  String get roleProvider => 'ಒದಗಿಸುವವರು';

  @override
  String get farmerNameTitle => 'ಪ್ರೊಫೈಲ್ ತಯಾರಿಸಿ';

  @override
  String get farmerVillageHint => 'ಗ್ರಾಮ ಅಥವಾ ತಾಲೂಕು';

  @override
  String get farmSection => 'ನಿಮ್ಮ ಜಮೀನುಗಳು';

  @override
  String get farmAdd => 'ಜಮೀನು ಸೇರಿಸಿ';

  @override
  String get farmName => 'ಜಮೀನಿನ ಹೆಸರು';

  @override
  String get farmAcreage => 'ಪ್ರಮಾಣ';

  @override
  String get farmAcreageSuffix => 'ಎಕರೆ';

  @override
  String get farmPinNote =>
      'ನಕ್ಷೆಯಲ್ಲಿ ಜಮೀನಿನ ಪಿನ್ ಮುಂದಿನ ಹಂತದಲ್ಲಿ ಬರುತ್ತದೆ. ಈಗ ಗ್ರಾಮ ಮತ್ತು ಪ್ರಮಾಣ ನಮೂದಿಸಿ.';

  @override
  String get farmEdit => 'ಜಮೀನು ಬದಲಿಸಿ';

  @override
  String get farmSave => 'ಜಮೀನು ಉಳಿಸಿ';

  @override
  String get farmRemoveConfirm =>
      'ಈ ಜಮೀನನ್ನು ತೆಗೆದು ಹಾಕಬೇಕೆ? ಇದರ ಬುಕಿಂಗ್ಗಳು ಇತಿಹಾಸದಲ್ಲಿ ಉಳಿಯುತ್ತವೆ.';

  @override
  String get provideNameTitle => 'ಒದಗಿಸುವವರ ಪ್ರೊಫೈಲ್ ತಯಾರಿಸಿ';

  @override
  String get setupFinish => 'VAgriConnect ಬಳಸಲು ಆರಂಭಿಸಿ';

  @override
  String homeGreeting(String name) {
    return 'ನಮಸ್ಕಾರ $name';
  }

  @override
  String get homeSearchHint =>
      'ಯಾವ ಕೆಲಸ ಬೇಕು? ಟ್ರಾಕ್ಟರ್, ಸಿಂಪರಣೆ, ಕೆಲಸಗಾರರು...';

  @override
  String get homeCategories => 'ಸೇವೆಗಳು';

  @override
  String get homeActiveBookings => 'ಚಾಲ್ತಿಯಲ್ಲಿರುವ ಬುಕಿಂಗ್ಗಳು';

  @override
  String get homeNoActiveBookings => 'ಈಗ ಚಾಲ್ತಿಯಲ್ಲಿ ಬುಕಿಂಗ್ ಇಲ್ಲ.';

  @override
  String get homeViewAll => 'ಎಲ್ಲವನ್ನೂ ನೋಡಿ';

  @override
  String get homePilotNote => 'ಪ್ರಾಯೋಗಿಕ ಜಿಲ್ಲೆ: ತುಮಕೂರು, ಕರ್ನಾಟಕ.';

  @override
  String get catPloughing => 'ಉಳುಮೆ';

  @override
  String get catTillage => 'ಆಳ ಉಳುಮೆ';

  @override
  String get catHarvesting => 'ಕೊಯ್ಲು';

  @override
  String get catSpraying => 'ಸಿಂಪರಣೆ';

  @override
  String get catTransport => 'ಸಾಗಾಣಿಕೆ';

  @override
  String get catLabour => 'ಕೆಲಸಗಾರರು';

  @override
  String get catSowing => 'ಬಿತ್ತನೆ';

  @override
  String get catIrrigation => 'ನೀರಾವರಿ';

  @override
  String get filterTitle => 'ಫಿಲ್ಟರ್';

  @override
  String get filterType => 'ಬಗೆ';

  @override
  String get typeMachinery => 'ಯಂತ್ರ';

  @override
  String get typeLabour => 'ಕೆಲಸಗಾರರು';

  @override
  String get filterMaxPrice => 'ಗರಿಷ್ಠ ದರ';

  @override
  String get filterMaxDistance => 'ವ್ಯಾಪ್ತಿ';

  @override
  String get filterMinRating => 'ಕನಿಷ್ಠ ರೇಟಿಂಗ್';

  @override
  String get filterAny => 'ಯಾವುದೇ';

  @override
  String get filterApply => 'ಫಿಲ್ಟರ್ ಅನ್ವಯ';

  @override
  String get filterReset => 'ಮರುಹೊಂದಿಸಿ';

  @override
  String get searchDate => 'ದಿನಾಂಕ';

  @override
  String get searchResultsFor => 'ಫಲಿತಾಂಶಗಳು';

  @override
  String get searchNoResults => 'ಹೊಂದಾಣಿಕೆ ಇಲ್ಲ. ಫಿಲ್ಟರ್ ಅಥವಾ ದಿನಾಂಕ ಬದಲಿಸಿ.';

  @override
  String resultsCount(int count, String operation, String village) {
    return '$village ಹತ್ತಿರ $operation ಗೆ $count ಒದಗಿಸುವವರು';
  }

  @override
  String get sortRecommended => 'ಶಿಫಾರಸಿನ ಕ್ರಮ';

  @override
  String get sortCheapest => 'ಕಡಿಮೆ ದರ';

  @override
  String get sortNearest => 'ಹತ್ತಿರದವರು';

  @override
  String rankDistance(String km) {
    return '$km ಕಿ.ಮೀ ದೂರ';
  }

  @override
  String rankReasonCheap(String pct) {
    return 'ಸರಾಸರಿಗಿಂತ $pct ಕಡಿಮೆ ದರ';
  }

  @override
  String rankReasonRate(String rating) {
    return '$rating ರೇಟಿಂಗ್';
  }

  @override
  String get rankReasonClose => 'ನಿಮ್ಮ ಜಮೀನಿಗೆ ಬಹಳ ಹತ್ತಿರ';

  @override
  String rankReasonJobs(int count) {
    return '$count ಕೆಲಸಗಳು ಪೂರ್ಣ';
  }

  @override
  String get badgeNew => 'ಹೊಸದು';

  @override
  String get badgeVerified => 'ದೃಢೀಕೃತ';

  @override
  String get badgeHigherThanUsual => 'ಸಾಮಾನ್ಯಕ್ಕಿಂತ ಹೆಚ್ಚು';

  @override
  String get recommended => 'ಶಿಫಾರಸು';

  @override
  String listingRatePerHour(String rate) {
    return 'ಗಂಟೆಗೆ $rate';
  }

  @override
  String listingRatePerAcre(String rate) {
    return 'ಎಕರೆಗೆ $rate';
  }

  @override
  String listingRatePerDay(String rate) {
    return 'ದಿನಕ್ಕೆ $rate';
  }

  @override
  String get listingOperatorIncluded => 'ಚಾಲಕ ಸೇರಿದೆ';

  @override
  String get listingOperatorExcluded => 'ಚಾಲಕ ಸೇರಿಲ್ಲ';

  @override
  String get listingFuelIncluded => 'ಇಂಧನ ಸೇರಿದೆ';

  @override
  String get listingFuelExcluded => 'ಇಂಧನ ಸೇರಿಲ್ಲ';

  @override
  String listingWorkers(int count) {
    return '$count ಕೆಲಸಗಾರರು';
  }

  @override
  String get listingUnavailableDate => 'ಈ ದಿನ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String listingOutOfRadius(String km, int radius) {
    return 'ನಿಮ್ಮ ಜಮೀನು $km ಕಿ.ಮೀ ದೂರದಲ್ಲಿದೆ. ಈ ಒದಗಿಸುವವರ ವ್ಯಾಪ್ತಿ $radius ಕಿ.ಮೀ.';
  }

  @override
  String get listingAbout => 'ವಿವರಗಳು';

  @override
  String get listingProvider => 'ಒದಗಿಸುವವರು';

  @override
  String get listingReviews => 'ವಿಮರ್ಶೆಗಳು';

  @override
  String get listingNoReviews =>
      'ಇನ್ನೂ ವಿಮರ್ಶೆ ಇಲ್ಲ. ರೈತರು ಕೆಲಸ ದೃಢೀಕರಿಸಿದ ಮೇಲೆ ಇಲ್ಲಿ ಕಾಣುತ್ತದೆ.';

  @override
  String get listingEstimate => 'ಅಂದಾಜು ವೆಚ್ಚ';

  @override
  String get listingBook => 'ಬುಕ್ ಮಾಡಿ';

  @override
  String get jobDetails => 'ಕೆಲಸದ ವಿವರ';

  @override
  String get detailModel => 'ಮಾದರಿ';

  @override
  String get detailSkills => 'ಕೌಶಲಗಳು';

  @override
  String detailServiceArea(int radius) {
    return 'ಸೇವಾ ವ್ಯಾಪ್ತಿ: $radius ಕಿ.ಮೀ';
  }

  @override
  String detailBase(String village) {
    return 'ಮೂಲ ಸ್ಥಳ: $village';
  }

  @override
  String get verifiedBooking => 'ದೃಢೀಕೃತ ಬುಕಿಂಗ್';

  @override
  String get estimateTitle => 'ವೆಚ್ಚದ ಅಂದಾಜು';

  @override
  String estimateBase(String qty, String rate) {
    return 'ಮೂಲ ದರ ($qty x $rate)';
  }

  @override
  String estimateTravel(String km, String rate) {
    return 'ಪ್ರಯಾಣ ವೆಚ್ಚ ($km ಕಿ.ಮೀ x $rate)';
  }

  @override
  String get estimateOperator => 'ಚಾಲಕ ವೆಚ್ಚ';

  @override
  String get estimateFuel => 'ಇಂಧನ ವೆಚ್ಚ';

  @override
  String get estimatePlatform => 'ವೇದಿಕೆ ಶುಲ್ಕ';

  @override
  String estimateRange(String min, String max) {
    return '$min ರಿಂದ $max';
  }

  @override
  String get estimateRangeNote =>
      'ಅಂತಿಮ ಮೊತ್ತ ಬಯಲು ಪರಿಸ್ಥಿತಿ ಆಧರಿಸಿದೆ. ವ್ಯಾಪ್ತಿ ಇಬ್ಬದಿಯೂ 10 ಪ್ರತಿಶತ.';

  @override
  String estimateTypical(String operation, String min, String max) {
    return '$operation ಗೆ ಸಾಮಾನ್ಯ ಸ್ಥಳೀಯ ದರ: $min ರಿಂದ $max';
  }

  @override
  String get bookingDate => 'ಕೆಲಸದ ದಿನಾಂಕ';

  @override
  String get bookingStartTime => 'ಆರಂಭ ಸಮಯ';

  @override
  String get bookingAcreage => 'ಕೆಲಸದ ಪ್ರಮಾಣ';

  @override
  String get bookingDuration => 'ಅವಧಿ';

  @override
  String get bookingDays => 'ದಿನಗಳು';

  @override
  String get bookingHours => 'ಗಂಟೆಗಳು';

  @override
  String get bookingWorkersNeeded => 'ಬೇಕಾದ ಕೆಲಸಗಾರರು';

  @override
  String get bookingOperation => 'ಕೆಲಸದ ಬಗೆ';

  @override
  String get bookingSelectFarm => 'ಜಮೀನು ಆಯ್ಕೆ';

  @override
  String get bookingNoFarm => 'ಮೊದಲು ಜಮೀನು ಸೇರಿಸಿ, ನಂತರ ಸೇವೆ ಬುಕ್ ಮಾಡಿ.';

  @override
  String get bookingAddFarm => 'ಜಮೀನು ಸೇರಿಸಿ';

  @override
  String get bookingContinue => 'ಪಾವತಿಗೆ ಮುಂದುವರಿಸಿ';

  @override
  String weatherTitle(String date) {
    return '$date ರ ಹವಾಮಾನ';
  }

  @override
  String weatherOk(String operation) {
    return '$operation ಗೆ ಪರಿಸ್ಥಿತಿ ಸೂಕ್ತವಾಗಿ ಕಾಣುತ್ತದೆ. ಈ ದಿನ ಬುಕ್ ಮಾಡಬಹುದು.';
  }

  @override
  String weatherWarn(String operation) {
    return 'ಈ ದಿನ $operation ಗೆ ಹವಾಮಾನ ಸೂಕ್ತವಾಗಿರದಿರಬಹುದು.';
  }

  @override
  String weatherRain(int pct) {
    return 'ಮಳೆ ಸಂಭವ $pct ಪ್ರತಿಶತ';
  }

  @override
  String weatherWind(String kmh) {
    return 'ಗಾಳಿ $kmh ಕಿ.ಮೀ/ಗಂ';
  }

  @override
  String weatherRainMm(String mm) {
    return 'ಮಳೆ $mm ಮಿ.ಮೀ';
  }

  @override
  String get weatherAltDates => 'ಸೂಕ್ತ ಪರ್ಯಾಯ ದಿನಗಳು';

  @override
  String get weatherAdviceNote =>
      'ಸಲಹೆ ಮಾತ್ರ. ಇದು ಪ್ರಾಯೋಗಿಕ ನಿಯಮಗಳ ಆಧಾರ. ಅಂತಿಮ ನಿರ್ಧಾರ ನಿಮ್ಮದು.';

  @override
  String get weatherSource =>
      'ಮುನ್ಸೂಚನೆ: Open-Meteo. ನಿಯಮಗಳು: ಪ್ರಾಯೋಗಿಕ ಪೂರ್ವನಿಯೋಜಿತ.';

  @override
  String get weatherUnavailable =>
      'ಮುನ್ಸೂಚನೆ ಈಗ ಲಭ್ಯವಿಲ್ಲ. ನಿಮಗೆ ಇಷ್ಟವಾದ ದಿನ ಆರಿಸಿ; ನಿಯಮದಂತೆ ರದ್ದು ಮಾಡಲು ಆಗುತ್ತದ್ದೆ.';

  @override
  String get paymentTitle => 'UPI ಮೂಲಕ ಪಾವತಿ';

  @override
  String get paymentAmount => 'ಪಾವತಿಸಬೇಕಾದ ಮೊತ್ತ';

  @override
  String get paymentUpiSheet => 'UPI ಆ್ಯಪ್ ಆಯ್ಕೆ (ಪರೀಕ್ಷಾ ಮೋಡ)';

  @override
  String get paymentGPay => 'Google Pay';

  @override
  String get paymentPhonePe => 'PhonePe';

  @override
  String get paymentAnyUpi => 'ಯಾವುದೇ UPI ಆ್ಯಪ್';

  @override
  String get paymentTestNote =>
      'ಪರೀಕ್ಷಾ ಮೋಡ. ನಿಜವಾದ ಹಣ ವರ್ಗಾವಣೆ ಇಲ್ಲ. ವಿಫಲ ಪಾವತಿ ಬುಕಿಂಗ್ ಅನ್ನು ಅಪಾವತಿತವಾಗಿ ಬಿಡುತ್ತದೆ, ಪುನಃ ಪ್ರಯತ್ನಿಸಬಹುದು.';

  @override
  String paymentPayNow(String amount) {
    return '$amount ಪಾವತಿಸಿ';
  }

  @override
  String get waitingPayment => 'ಪಾವತಿ ಫಲಿತಾಂಶ ಕಾಯುತ್ತಿದೆ...';

  @override
  String get simulateFailure => 'ಪಾವತಿ ವಿಫಲ ಎಂದು ಗುರುತಿಸಿ (ಡೆಮೊ ಉದ್ದೇಶ)';

  @override
  String get paymentSuccess => 'ಪಾವತಿ ಆಗಿದೆ';

  @override
  String get paymentFailed => 'ಪಾವತಿ ವಿಫಲ ಅಥವಾ ರದ್ದು';

  @override
  String get paymentFailedDesc =>
      'ಬುಕಿಂಗ್ ಈಗಲೂ ಅಪಾವತಿತ ಮತ್ತು ದೃಢೀಕೃತವಲ್ಲ. ಈಗ ಪಾವತಿ ಮರು ಪ್ರಯತ್ನಿಸಬಹುದು.';

  @override
  String get paymentSuccessDesc =>
      'ಪರೀಕ್ಷಾ ಗೇಟ್‌ವೇ ದಾಖಲೆಯ ವಿರುದ್ಧ ದೃಢೀಕೃತ. ವಿನಂತಿ ಈಗ ಒದಗಿಸುವವರ ಬಳಿ ಇದೆ.';

  @override
  String get receiptTitle => 'ರಶೀದಿ';

  @override
  String get receiptBookingId => 'ಬುಕಿಂಗ್';

  @override
  String get receiptTxnId => 'ವಹಿವಾಟು';

  @override
  String get receiptStatus => 'ಸ್ಥಿತಿ';

  @override
  String get receiptPaymentTime => 'ಪಾವತಿ ಸಮಯ';

  @override
  String get bookingsTitle => 'ನನ್ನ ಬುಕಿಂಗ್ಗಳು';

  @override
  String get bookingsEmpty =>
      'ಇನ್ನೂ ಬುಕಿಂಗ್ ಇಲ್ಲ. ಸೇವೆ ಹುಡುಕಿ ಮತ್ತು ಮೊದಲ ಬುಕಿಂಗ್ ಮಾಡಿ.';

  @override
  String get bookingsUpcoming => 'ಮುಂಬರುವವು';

  @override
  String get bookingsHistory => 'ಇತಿಹಾಸ';

  @override
  String get statePendingPayment => 'ಪಾವತಿ ಬಾಕಿ';

  @override
  String get stateAwaitingProvider => 'ಒದಗಿಸುವವರ ಪ್ರತಿಕ್ರಿಯೆ ಬಾಕಿ';

  @override
  String get stateAccepted => 'ಒಪ್ಪಿಗೆ ನೀಡಿದ್ದಾರೆ';

  @override
  String get stateInProgress => 'ಕೆಲಸ ಚಾಲ್ತಿಯಲ್ಲಿದೆ';

  @override
  String get stateCompleted => 'ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String get stateRejected => 'ನಿರಾಕರಿಸಿದ್ದಾರೆ';

  @override
  String get stateCancelled => 'ರದ್ದಾಗಿದೆ';

  @override
  String get stateExpired => 'ಅವಧಿ ಮುಗಿದಿದೆ';

  @override
  String get stateDisputed => 'ವಿವಾದದಲ್ಲಿದೆ';

  @override
  String get stateCreated => 'ಆರ್ಡರ್ ರಚನೆಯಾಗಿದೆ';

  @override
  String get statePaymentSuccess => 'ಪಾವತಿ ದೃಢೀಕೃತ';

  @override
  String get statePaymentFailed => 'ಪಾವತಿ ವಿಫಲ';

  @override
  String get stateRefunded => 'ಮರುಪಾವತಿ ಆಗಿದೆ';

  @override
  String get stateRefundPending => 'ಮರುಪಾವತಿ ಪ್ರಕ್ರಿಯೆಯಲ್ಲಿದೆ';

  @override
  String get bookingDetailTitle => 'ಬುಕಿಂಗ್ ವಿವರ';

  @override
  String get bookingSchedule => 'ವೇಳಾಪಟ್ಟಿ';

  @override
  String get bookingFarm => 'ಜಮೀನು';

  @override
  String get bookingProvider => 'ಒದಗಿಸುವವರು';

  @override
  String get bookingTotal => 'ಒಟ್ಟು ಪಾವತಿ';

  @override
  String get bookingPayPending => 'ಪಾವತಿ ಪೂರ್ಣಗೊಳಿಸಿ';

  @override
  String get bookingCancel => 'ಬುಕಿಂಗ್ ರದ್ದು';

  @override
  String get bookingCancelConfirm =>
      'ಈ ಬುಕಿಂಗ್ ರದ್ದುಮಾಡಬೇಕೆ? ಮರುಪಾವತಿ ಸಮಯ ಆಧರಿಸಿದೆ: ಒಪ್ಪಿಗೆ ಮೊದಲು ಪೂರ್ಣ, ಒಂದು ದಿನ ಮೊದಲೇ ಆದರೆ 80 ಪ್ರತಿಶತ, ಒಳಗೆ ಒಂದು ದಿನ ಆದರೆ 50 ಪ್ರತಿಶತ.';

  @override
  String bookingCancelledRefund(String amount) {
    return '$amount ಮರುಪಾವತಿ ದಾಖಲಾಗುತ್ತದೆ.';
  }

  @override
  String get timelineTitle => 'ಪ್ರಗತಿ';

  @override
  String get confirmCompletion => 'ಕೆಲಸ ಪೂರ್ಣ ದೃಢೀಕರಿಸಿ';

  @override
  String get rateTitle => 'ಸೇವೆಗೆ ರೇಟಿಂಗ್ ನೀಡಿ';

  @override
  String rateQuestion(String provider) {
    return '$provider ರ ಕೆಲಸ ಹೇಗಿತ್ತು?';
  }

  @override
  String get rateCommentHint => 'ಕೆಲಸ ಹೇಗಿತ್ತು ಎಂದು ಬರೆಯಿರಿ (ಐಚ್ಛಿಕ)';

  @override
  String get rateSubmit => 'ರೇಟಿಂಗ್ ಸಲ್ಲಿಸಿ';

  @override
  String get rateOnceNote => 'ಪ್ರತಿ ಪೂರ್ಣ ಬುಕಿಂಗ್ ಗೆ ಒಮ್ಮೆ ಮಾತ್ರ ರೇಟಿಂಗ್.';

  @override
  String get providerResponseTime =>
      '12 ಗಂಟೆಗಳಲ್ಲಿ ಪ್ರತಿಕ್ರಿಯೆ. ಅವಧಿ ಮೀರಿದರೆ ವಿನಂತಿ ಸ್ವಯಂ ಮುಕ್ತಾಯ.';

  @override
  String get providerDashboard => 'ಒದಗಿಸುವವರ ಮುಖಪುಟ';

  @override
  String get providerRequests => 'ವಿನಂತಿಗಳು';

  @override
  String get providerScheduleEmpty =>
      'ಮುಂಬರುವ ಕೆಲಸ ಇಲ್ಲ. ಪಟ್ಟಿಯ ಲಭ್ಯತೆ ನಿಮ್ಮ ನಿಯಂತ್ರಣದಲ್ಲಿದೆ.';

  @override
  String get providerSchedule => 'ವೇಳಾಪಟ್ಟಿ';

  @override
  String get providerEarnings => 'ಗಳಿಕೆ';

  @override
  String get providerEarningsSettled => 'ವಸೂಲಿ ಆಗಿದೆ (ಅನುಕರಣೆ)';

  @override
  String get providerEarningsPending => 'ವಸೂಲಿ ಬಾಕಿ';

  @override
  String get providerJobsDone => 'ಪೂರ್ಣ ಕೆಲಸಗಳು';

  @override
  String get providerAvgRating => 'ಸರಾಸರಿ ರೇಟಿಂಗ್';

  @override
  String get providerListingSection => 'ನಿಮ್ಮ ಪಟ್ಟಿಗಳು';

  @override
  String get providerNoListings =>
      'ಇನ್ನೂ ಪಟ್ಟಿ ಇಲ್ಲ. ಯಂತ್ರ ಅಥವಾ ಕೆಲಸಗಾರರನ್ನು ಸೇರಿಸಿ, ವಿನಂತಿಗಳು ಬರಲು ಆರಂಭವಾಗುತ್ತದೆ.';

  @override
  String get listingCreate => 'ಪಟ್ಟಿ ಸೇರಿಸಿ';

  @override
  String get listingEdit => 'ಪಟ್ಟಿ ಬದಲಿಸಿ';

  @override
  String get listingType => 'ಪಟ್ಟಿಯ ಬಗೆ';

  @override
  String get listingCategory => 'ವರ್ಗ';

  @override
  String get listingTitle => 'ಶೀರ್ಷಿಕೆ';

  @override
  String get listingTitleHint => 'ಉದಾಹರಣೆ: ಜಾನ್ ಡಿಯರ್ 5310 ಮತ್ತು ರೊಟಾವೇಟರ್';

  @override
  String get listingRate => 'ದರ';

  @override
  String get listingRateUnit => 'ದರದ ಘಟಕ';

  @override
  String get unitHour => 'ಗಂಟೆಗೆ';

  @override
  String get unitAcre => 'ಎಕರೆಗೆ';

  @override
  String get unitDay => 'ದಿನಕ್ಕೆ';

  @override
  String get listingOperator => 'ಚಾಲಕ ಸೇರಿದೆಯಾ?';

  @override
  String get listingFuel => 'ಇಂಧನ ಸೇರಿದೆಯಾ?';

  @override
  String get listingWorkersCount => 'ಕೆಲಸಗಾರರ ಸಂಖ್ಯೆ';

  @override
  String get listingSkill => 'ಕೌಶಲಗಳು';

  @override
  String get listingSkillHint => 'ಉದಾ: ಕಳೆ ತೆಗೆಯುವುದು, ಕೊಯ್ಲು, ನಾಟಿ';

  @override
  String get listingTravelPerKm => 'ಕಿ.ಮೀ ಗೆ ಪ್ರಯಾಣ ವೆಚ್ಚ';

  @override
  String get listingServiceRadius => 'ಸೇವಾ ವ್ಯಾಪ್ತಿ ಕಿ.ಮೀ ನಲ್ಲಿ';

  @override
  String get listingActive => 'ಸಕ್ರಿಯ';

  @override
  String get listingPaused => 'ನಿಲ್ಲಿಸಿದ';

  @override
  String get listingAvailability => 'ಲಭ್ಯತೆ';

  @override
  String get availabilityNote =>
      'ದಿನಾಂಕ ಒತ್ತಿ ನಿರ್ಬಂಧಿಸಿ. ಬುಕ್ ಆದ ದಿನಗಳನ್ನು ವ್ಯವಸ್ಥೆ ಸೂಚಿಸುತ್ತದೆ.';

  @override
  String get listingSave => 'ಪಟ್ಟಿ ಉಳಿಸಿ';

  @override
  String requestFrom(String name) {
    return '$name ರ ವಿನಂತಿ';
  }

  @override
  String get requestAccept => 'ಕೆಲಸ ಒಪ್ಪಿ';

  @override
  String get requestReject => 'ನಿರಾಕರಿಸಿ';

  @override
  String get markDone => 'ಕೆಲಸ ಮುಗಿದು ಗುರುತಿಸಿ';

  @override
  String requestDeadline(String time) {
    return 'ಈ ಸಮಯದೊಳಗೆ ಪ್ರತಿಕ್ರಿಯೆ ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ: $time. 12 ಗಂಟೆಗಳ ನಂತರ ವಿನಂತಿ ಸ್ವಯಂ ಮುಕ್ತಾಯಗೊಳ್ಳುತ್ತದೆ.';
  }

  @override
  String get providerWaitingConfirm =>
      'ರೈತರು ಕೆಲಸದ ಪೂರ್ಣತೆಯನ್ನು ದೃಢೀಕರಿಸುವವರೆಗೆ ನಿರೀಕ್ಷಿಸಿ. ಆ ನಂತರ ಆದಾಯ ಖರಾರಾಗುತ್ತದೆ.';

  @override
  String get requestRejectConfirm =>
      'ಈ ವಿನಂತಿಯನ್ನು ನಿರಾಕರಿಸಬೇಕೇ? ರೈತರು ಪಾವತಿಸಿದ ಹಣ ಸಂಪೂರ್ಣವಾಗಿ ಹಿಂತಿರುಗಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get requestDeclinedByProvider => 'ಪೂರೈಕೆದಾರರಿಂದ ನಿರಾಕರಿಸಲಾಗಿದೆ';

  @override
  String get notifTitle => 'ಸೂಚನೆಗಳು';

  @override
  String get notifEmpty =>
      'ಇನ್ನೂ ಇಲ್ಲ. ಬುಕಿಂಗ್ ಮತ್ತು ಪಾವತಿ ಘಟನೆಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String notifNewRequest(String title) {
    return 'ಹೊಸ ವಿನಂತಿ: $title';
  }

  @override
  String notifAccepted(String title) {
    return 'ಬುಕಿಂಗ್ ಒಪ್ಪಿದ್ದಾರೆ: $title';
  }

  @override
  String notifRejected(String title) {
    return 'ಬುಕಿಂಗ್ ನಿರಾಕರಿಸಿದ್ದಾರೆ: $title';
  }

  @override
  String notifPaymentSuccess(String title) {
    return '$title ಗೆ ಪಾವತಿ ದೃಢೀಕೃತ';
  }

  @override
  String notifPaymentFailed(String title) {
    return '$title ಗೆ ಪಾವತಿ ವಿಫಲ';
  }

  @override
  String notifRefund(String title) {
    return '$title ಗೆ ಮರುಪಾವತಿ ದಾಖಲಾಗಿದೆ';
  }

  @override
  String notifCompleted(String title) {
    return 'ಮುಗಿದಿದೆ ಗುರುತಿಸಿದ್ದಾರೆ: $title';
  }

  @override
  String get profileTitle => 'ಪ್ರೊಫೈಲ್';

  @override
  String get profileLogout => 'ನಿರ್ಗಮಿಸಿ';

  @override
  String get logoutConfirm => 'ಈ ಸಾಧನದಿಂದ VAgriConnect ನಿರ್ಗಮಿಸಬೇಕೆ?';

  @override
  String get profileLanguage => 'ಆ್ಯಪ್ ಭಾಷೆ';

  @override
  String get profileLegal => 'ಕಾನೂನು';

  @override
  String get profilePrivacy => 'ಗೋಪ್ಯತಾ ನೀತಿ';

  @override
  String get profileTerms => 'ನಿಯಮಗಳು ಮತ್ತು ಷರತ್ತುಗಳು';

  @override
  String get profileVersion => 'ಆವೃತ್ತಿ 0.1.0, MVP ಫ್ರಂಟ್‌ಎಂಡ್';

  @override
  String get privacyTitle => 'ಗೋಪ್ಯತಾ ನೀತಿ';

  @override
  String get termsTitle => 'ನಿಯಮಗಳು ಮತ್ತು ಷರತ್ತುಗಳು';

  @override
  String get errGeneric => 'ಏನೋ ತೊಂದರೆ ಆಯಿತು. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get errNetwork => 'ಜಾಲ ದೋಷ. ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಮರು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get errOfflineWeather =>
      'ನೇರ ಮಾಹಿತಿ ಬದಲಿಗೆ ಪ್ರಾಯೋಗಿಕ ಮಾದರಿ ಮುನ್ಸೂಚನೆ ತೋರಿಸಲಾಗಿದೆ.';

  @override
  String get continueLabel => 'ಮುಂದುವರಿಸಿ';

  @override
  String get nextLabel => 'ಮುಂದೆ';

  @override
  String get deleteLabel => 'ಅಳಿಸಿ';

  @override
  String get saveLabel => 'ಉಳಿಸಿ';

  @override
  String get notifMarkAllRead => 'ಎಲ್ಲವನ್ನೂ ಓದಿದಂತೆ ಗುರುತಿಸಿ';

  @override
  String get privacyCollectTitle => 'ಈ ಅಪ್ಲಿಕೇಶನ್ ಏನನ್ನು ಸಂಗ್ರಹಿಸುತ್ತದೆ';

  @override
  String get privacyCollectBody =>
      'VAgriConnect ತುಮಕೂರು ಜಿಲ್ಲೆಯ ಪ್ರಾಜೆಕ್ಟ್ ಅಪ್ಲಿಕೇಶನ್. ಈ ಆವೃತ್ತಿಯಲ್ಲಿ ನಿಮ್ಮ ಹೆಸರು, ದೂರವಾಣಿ ಸಂಖ್ಯೆ, ಪಾತ್ರ, ಭಾಷಾ ಆದ್ಯತೆ, ಜಮೀನಿನ ವಿವರಗಳು, ಬುಕಿಂಗ್‌ಗಳು, ಪಾವತಿ ದಾಖಲೆಗಳು ಮತ್ತು ಸೇವಾ ಪಟ್ಟಿಗಳು ಈ ಸಾಧನದಲ್ಲಿ ಮಾತ್ರ ಸಂಗ್ರಹವಾಗುತ್ತವೆ. ಯಾವುದೇ ಮಾಹಿತಿ ಸರ್ವರ್‌ಗೆ ಕಳುಹಿಸಿದ ಅಗತ್ಯವಿಲ್ಲ, ಕಳುಹಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get privacyPaymentsTitle => 'ಬುಕಿಂಗ್ ಮತ್ತು ಪಾವತಿ';

  @override
  String get privacyPaymentsBody =>
      'ನೀವು ರಚಿಸಿದ ಬುಕಿಂಗ್‌ಗಳು ಅಪ್ಲಿಕೇಶನ್‌ನಲ್ಲೇ ಉಳಿಯುತ್ತವೆ. ಪಾವತಿ ಹಂತವು ಪರೀಕ್ಷಾ ಗೇಟ್‌ವೇಯ ಅನುಕರಣೆ: ನಿಜವಾದ ಹಣ ಚಲಿಸುವುದಿಲ್ಲ, ಬ್ಯಾಂಕ್ ಅಥವಾ UPI ಖಾತೆಯನ್ನು ಓದಲಾಗುವುದಿಲ್ಲ, ಪಾವತಿ ಮಾಹಿತಿ ಸಂಗ್ರಹಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get privacyWeatherTitle => 'ಹವಾಮಾನ ಮಾಹಿತಿ';

  @override
  String get privacyWeatherBody =>
      'ಕೆಲಸದ ದಿನದ ಸಲಹಾ ಕಾರ್ಡ್ ನಿಮ್ಮ ಜಮೀನಿನ ಸ್ಥಳಕ್ಕಾಗಿ Open-Meteo ಎಂಬ ಸಾರ್ವಜನಿಕ ಹವಾಮಾನ ಸೇವೆಯಿಂದ ಮುನ್ನೋಟ ಪಡೆಯುತ್ತದೆ. ವಿನಂತಿಯಲ್ಲಿ ಸುಮಾರು ಗ್ರಾಮದ ನಿರ್ದೇಶಾಂಕಗಳು ಮಾತ್ರ ಇರುತ್ತವೆ. ನೆಟ್‌ವರ್ಕ್ ಲಭಿಸದಿದ್ದಾಗ ಸ್ಪಷ್ಟವಾಗಿ ಗುರುತಿಸಿದ ಮಾದರಿ ಮುನ್ನೋಟವನ್ನು ತೋರಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get privacyPermissionsTitle => 'ಅನುಮತಿಗಳು';

  @override
  String get privacyPermissionsBody =>
      'ಪ್ರಾಜೆಕ್ಟ್ ಆವೃತ್ತಿಯಲ್ಲಿ ಸಾಧನದ ಅನುಮತಿಗಳ ಅಗತ್ಯವಿಲ್ಲ. ಮುಂದಿನ ಆವೃತ್ತಿಯಲ್ಲಿ ಜಮೀನನ್ನು ಗ್ರಾಮದ ಹತ್ತಿರ ನಕ್ಷೆಯಲ್ಲಿ ಅಳವಡಿಸಲು ಸ್ಥಳ ಅನುಮತಿ ಮತ್ತು ಬುಕಿಂಗ್ ನವೀಕರಣೆಗಳಿಗಾಗಿ ಅಧಿಸೂಚನೆ ಅನುಮತಿ ಕೇಳಬಹುದು. ಬಳಸುವ ಮೊದಲೇ ಒಪ್ಪಿಗೆ ಕೇಳಲಾಗುತ್ತದೆ.';

  @override
  String get privacyDeleteTitle => 'ಅಳಿಸುವಿಕೆ ಮತ್ತು ಸೈನ್ ಔಟ್';

  @override
  String get privacyDeleteBody =>
      'ಸೈನ್ ಔಟ್ ಮಾಡಿದರೂ ಮಾಹಿತಿ ಸಾಧನದಲ್ಲೇ ಉಳಿಯುತ್ತದೆ; ಹಿಂತಿರುಗಿ ಬಂದಾಗ ಪುನಃ ಟೈಪ್ ಮಾಡಬೇಕಾಗಿಲ್ಲ. ಅಪ್ಲಿಕೇಶನ್ ಸಂಗ್ರಹವನ್ನು ಅಳಿಸಿದರೆ ಎಲ್ಲ ದಾಖಲೆಗಳು ಸಾಧನದಿಂದ ಕಳೆದುಹೋಗುತ್ತವೆ. ಜಮೀನು ಮತ್ತು ಸೇವಾ ಪಟ್ಟಿಗಳನ್ನು ಪ್ರೊಫೈಲ್ ಮತ್ತು ಪಟ್ಟಿ ಪುಟಗಳಿಂದ ಯಾವಾಗ ಬೇಕಾದರೂ ತೆಗೆದುಹಾಕಬಹುದು.';

  @override
  String get privacyContactTitle => 'ಸಂಪರ್ಕ';

  @override
  String get privacyContactBody =>
      'ಪ್ರಾಜೆಕ್ಟ್ ಗೋಪ್ಯತೆಯ ಪ್ರಶ್ನೆಗಳನ್ನು VAgriConnect ತಂಡಕ್ಕೆ ಸಲ್ಲಿಸಬಹುದು. ಪ್ರಾಜೆಕ್ಟ್ ಸಹಾಯಕರ ಸಂಪರ್ಕ ಮಾಹಿತಿ ನಿಮ್ಮ ಗ್ರಾಮದ ಪ್ರಾಜೆಕ್ಟ್ ಫಲಕದಲ್ಲಿ ಪ್ರಕಟಿಸಲಾಗಿರುತ್ತದೆ.';

  @override
  String get termsScopeTitle => 'ಈ ಅಪ್ಲಿಕೇಶನ್ ಏನು';

  @override
  String get termsScopeBody =>
      'VAgriConnect ರೈತರಿಗೆ ಪೂರೈಕೆದಾರರ ಯಂತ್ರ ಮತ್ತು ಕೆಲಸಗಾರರ ಸೇವೆಯನ್ನು ಹುಡುಕಲು, ಸದ್ಯದ ಅಂದಾಜು ನೋಡಲು ಮತ್ತು ಕೆಲಸದ ದಿನ ಬುಕ್ ಮಾಡಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ. ಕಾರ್ಯ ನಡೆಸುವ ಜವಾಬ್ದಾರಿ ಅದನ್ನು ಒದಗಿಸುವ ಪೂರೈಕೆದಾರರದ್ದು.';

  @override
  String get termsRatesTitle => 'ಅಂದಾಜು ಮತ್ತು ದರಗಳು';

  @override
  String get termsRatesBody =>
      'ಪ್ರತಿ ಬುಕಿಂಗ್‌ನ ಅಂದಾಜು ಪಟ್ಟಿಯಲ್ಲಿನ ದರ, ಪ್ರಯಾಣ ವಿಧಿಸುವ ಶುಲ್ಕ ಮತ್ತು ಜಿಲ್ಲೆಯ ಸಾಮಾನ್ಯ ದರಗಳ ಆಧಾರದ ಮೇಲೆ, ಕೇಂದ್ರ ಮೊತ್ತದ ಸುಮಾರು 10 ಪ್ರತಿಶತ ಕಡಿಮೆ ಅಥವಾ ಹೆಚ್ಚಿನ ವ್ಯಾಪ್ತಿಯಲ್ಲಿ ತೋರಿಸಲಾಗುತ್ತದೆ. ಜಮೀನಿನ ಸ್ಥಳ ಪರಿಸ್ಥಿತಿಗೆ ತಕ್ಕಂತೆ ಕೊನೆ ಮೊತ್ತ ಈ ವ್ಯಾಪ್ತಿಯಲ್ಲಿಯೇ ಬರುತ್ತದೆ.';

  @override
  String get termsPaymentTitle => 'ಕೆಲಸ ಪ್ರಾರಂಭಕ್ಕೂ ಮೊದಲು ಪಾವತಿ';

  @override
  String get termsPaymentBody =>
      'ದಿನ ಸ್ಥಿರಗೊಳ್ಳಲು ಮೊದಲು ಪಾವತಿ ಬೇಕು. ಪಾವತಿ ಯಶಸ್ವಿಯಾದ ಮೇಲೆ ವಿನಂತಿ ಪೂರೈಕೆದಾರರಿಗೆ ಬರುತ್ತದೆ. ಪೂರೈಕೆದಾರ ನಿರಾಕರಿಸಿದರೆ ಪಾವತಿಸಿದ ಹಣ ಸಂಪೂರ್ಣವಾಗಿ ಹಿಂತಿರುಗಿಸಲಾಗುತ್ತದೆ. ಈ ಆವೃತ್ತಿಯಲ್ಲಿ ಪಾವತಿ ಪರೀಕ್ಷಾ ಗೇಟ್‌ವೇ ಮೇಲೆ ನಡೆಯುತ್ತದೆ; ನಿಜವಾದ ಹಣ ಆಹರಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get termsCancelTitle => 'ರದ್ದತಿ ಮತ್ತು ಹಣ ಹಿಂತಿರುಗಿಸುವಿಕೆ';

  @override
  String get termsCancelBody =>
      'ಪೂರೈಕೆದಾರ ಒಪ್ಪುವ ಮೊದಲೇ ರದ್ದು ಮಾಡಿದರೆ ಪೂರ್ಣ ಹಣ ಹಿಂತಿರುಗಿಸಲಾಗುತ್ತದೆ. ಒಪ್ಪಿದ ನಂತರ, ಕೆಲಸ ಪ್ರಾರಂಭಕ್ಕಿಂತ 24 ಗಂಟೆಗಳ ಮೊದಲು ರದ್ದು ಮಾಡಿದರೆ 80 ಪ್ರತಿಶತ, 24 ಗಂಟೆಗಳ ಒಳಗೆ ರದ್ದು ಮಾಡಿದರೆ 50 ಪ್ರತಿಶತ ಹಿಂತಿರುಗಿಸಲಾಗುತ್ತದೆ. ಪ್ಲಾಟ್‌ಫಾರ್ಮ್ ಶುಲ್ಕ (ಗರಿಷ್ಠ ರೂ 20 ಅಥವಾ 2 ಪ್ರತಿಶತ) ಹಿಂತಿರುಗಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get termsJobsTitle => 'ಕಾರ್ಯ ಪೂರ್ಣತೆ';

  @override
  String get termsJobsBody =>
      'ಪೂರೈಕೆದಾರ ಕೆಲಸ ಮುಗಿದಿದೆ ಎಂದು ಗುರುತಿಸಿದ ಮೇಲೆ ರೈತ ಪೂರ್ಣತೆಯನ್ನು ದೃಢೀಕರಿಸಬೇಕು. ಆ ದೃಢೀಕರಣದ ನಂತರವೇ ಪೂರೈಕೆದಾರರ ಆದಾಯ ಖರಾರಾಗುತ್ತದೆ. ಬುಕಿಂಗ್ ಪ್ರತಿಯೊಂದು ಹಂತದ ಸಮಯ ದಾಖಲಿಸಿ ಇಡಲಾಗುತ್ತದೆ.';

  @override
  String get termsRatingsTitle => 'ರೇಟಿಂಗ್ ಮತ್ತು ವಿಮರ್ಶೆ';

  @override
  String get termsRatingsBody =>
      'ಪೂರ್ಣಗೊಂಡ ಪ್ರತಿ ಬುಕಿಂಗ್‌ಗೆ ಒಂದು ಸಲ ಮಾತ್ರ ರೇಟಿಂಗ್ ಕೊಡಬಹುದು, ವಿಚಾರ ಹೇಳಬಹುದು. ವಿಮರ್ಶೆಗಳಲ್ಲಿ ನಡೆದ ಕಾರ್ಯದ ಅನುಭವವನ್ನೇ ಬರೆಯಿರಿ. ಸಂಬಂಧವಿಲ್ಲದ ಸೇವೆ ಜಾಹೀರಾತು ವಿಮರ್ಶೆಗಳನ್ನು ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ; ಪೂರೈಕೆದಾರ ತಮ್ಮ ಪಟ್ಟಿಗೆ ವಿಮರ್ಶೆ ಬರೆಯಲಾಗದು.';

  @override
  String get termsConductTitle => 'ಸರಿಯಾದ ಬಳಕೆ';

  @override
  String get termsConductBody =>
      'ಅಸತ್ಯ ಮಾಹಿತಿ ಕೊಟ್ಟು ಬುಕ್ ಮಾಡುವುದು, ಕಾರಣವಿಲ್ಲದೆ ಪಾವತಿ ಆದ ಬುಕಿಂಗ್ ನಿರಾಕರಿಸುವುದು, ಪರೀಕ್ಷಾ ಪಾವತಿ ಪುಟ ದುರ್ಬಳಕೆ ಸಾಕಷ್ಟು ಮಾಡಬಾರದು. ಈ ನಿಯಮ ಭಂಗ ಮಾಡಿದ ಖಾತೆಗಳನ್ನು ಪ್ರಾಜೆಕ್ಟ್ ತಂಡ ನಿಲ್ಲಿಸಬಹುದು.';
}

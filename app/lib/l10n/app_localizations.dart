import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kn.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('kn'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'VAgriConnect'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Tractors, machinery and farm labour, booked in a few taps'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get navBookings;

  /// No description provided for @navJobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get navJobs;

  /// No description provided for @navListings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get navListings;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get navNotifications;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @languageKn.
  ///
  /// In en, this message translates to:
  /// **'Kannada'**
  String get languageKn;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phone;

  /// No description provided for @village.
  ///
  /// In en, this message translates to:
  /// **'Village'**
  String get village;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @ratingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get ratingLabel;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get optional;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your phone number'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We send a 6 digit code by SMS. No password needed.'**
  String get loginSubtitle;

  /// No description provided for @loginPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'10 digit mobile number'**
  String get loginPhoneHint;

  /// No description provided for @loginVerify.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get loginVerify;

  /// No description provided for @loginInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10 digit mobile number.'**
  String get loginInvalidPhone;

  /// No description provided for @otpTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digit code'**
  String get otpTitle;

  /// No description provided for @otpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sent by SMS to {phone}.'**
  String otpSubtitle(String phone);

  /// No description provided for @otpVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify and continue'**
  String get otpVerify;

  /// No description provided for @otpInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digit code from the SMS.'**
  String get otpInvalid;

  /// No description provided for @otpWrong.
  ///
  /// In en, this message translates to:
  /// **'The code is not correct. Check it and try again.'**
  String get otpWrong;

  /// No description provided for @otpDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Demo build: the code is {code}.'**
  String otpDemoNote(String code);

  /// No description provided for @otpResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}s'**
  String otpResendIn(String seconds);

  /// No description provided for @otpResend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get otpResend;

  /// No description provided for @rolePrompt.
  ///
  /// In en, this message translates to:
  /// **'You are new here. What do you do?'**
  String get rolePrompt;

  /// No description provided for @roleFarmerTitle.
  ///
  /// In en, this message translates to:
  /// **'I need work done'**
  String get roleFarmerTitle;

  /// No description provided for @roleFarmerDesc.
  ///
  /// In en, this message translates to:
  /// **'Book tractors, machinery or labour for my farm.'**
  String get roleFarmerDesc;

  /// No description provided for @roleProviderTitle.
  ///
  /// In en, this message translates to:
  /// **'I provide work'**
  String get roleProviderTitle;

  /// No description provided for @roleProviderDesc.
  ///
  /// In en, this message translates to:
  /// **'List my machinery or labour team and get jobs.'**
  String get roleProviderDesc;

  /// No description provided for @roleFarmer.
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get roleFarmer;

  /// No description provided for @roleProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get roleProvider;

  /// No description provided for @farmerNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your profile'**
  String get farmerNameTitle;

  /// No description provided for @farmerVillageHint.
  ///
  /// In en, this message translates to:
  /// **'Village or taluk'**
  String get farmerVillageHint;

  /// No description provided for @farmSection.
  ///
  /// In en, this message translates to:
  /// **'Your farms'**
  String get farmSection;

  /// No description provided for @farmAdd.
  ///
  /// In en, this message translates to:
  /// **'Add farm'**
  String get farmAdd;

  /// No description provided for @farmName.
  ///
  /// In en, this message translates to:
  /// **'Farm name'**
  String get farmName;

  /// No description provided for @farmAcreage.
  ///
  /// In en, this message translates to:
  /// **'Acreage'**
  String get farmAcreage;

  /// No description provided for @farmAcreageSuffix.
  ///
  /// In en, this message translates to:
  /// **'acres'**
  String get farmAcreageSuffix;

  /// No description provided for @farmPinNote.
  ///
  /// In en, this message translates to:
  /// **'Pin your farm on the map in a later update. For now set the village and acreage.'**
  String get farmPinNote;

  /// No description provided for @farmEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit farm'**
  String get farmEdit;

  /// No description provided for @farmSave.
  ///
  /// In en, this message translates to:
  /// **'Save farm'**
  String get farmSave;

  /// No description provided for @farmRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this farm? Bookings that use it stay in your history.'**
  String get farmRemoveConfirm;

  /// No description provided for @provideNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your provider profile'**
  String get provideNameTitle;

  /// No description provided for @setupFinish.
  ///
  /// In en, this message translates to:
  /// **'Start using VAgriConnect'**
  String get setupFinish;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'What work do you need? Tractor, sprayer, labour...'**
  String get homeSearchHint;

  /// No description provided for @homeCategories.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get homeCategories;

  /// No description provided for @homeActiveBookings.
  ///
  /// In en, this message translates to:
  /// **'Active bookings'**
  String get homeActiveBookings;

  /// No description provided for @homeNoActiveBookings.
  ///
  /// In en, this message translates to:
  /// **'No active bookings right now.'**
  String get homeNoActiveBookings;

  /// No description provided for @homeViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get homeViewAll;

  /// No description provided for @homePilotNote.
  ///
  /// In en, this message translates to:
  /// **'Pilot: Tumakuru district, Karnataka.'**
  String get homePilotNote;

  /// No description provided for @catPloughing.
  ///
  /// In en, this message translates to:
  /// **'Ploughing'**
  String get catPloughing;

  /// No description provided for @catTillage.
  ///
  /// In en, this message translates to:
  /// **'Tillage'**
  String get catTillage;

  /// No description provided for @catHarvesting.
  ///
  /// In en, this message translates to:
  /// **'Harvesting'**
  String get catHarvesting;

  /// No description provided for @catSpraying.
  ///
  /// In en, this message translates to:
  /// **'Spraying'**
  String get catSpraying;

  /// No description provided for @catTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get catTransport;

  /// No description provided for @catLabour.
  ///
  /// In en, this message translates to:
  /// **'Labour'**
  String get catLabour;

  /// No description provided for @catSowing.
  ///
  /// In en, this message translates to:
  /// **'Sowing'**
  String get catSowing;

  /// No description provided for @catIrrigation.
  ///
  /// In en, this message translates to:
  /// **'Irrigation'**
  String get catIrrigation;

  /// No description provided for @filterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filterTitle;

  /// No description provided for @filterType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get filterType;

  /// No description provided for @typeMachinery.
  ///
  /// In en, this message translates to:
  /// **'Machinery'**
  String get typeMachinery;

  /// No description provided for @typeLabour.
  ///
  /// In en, this message translates to:
  /// **'Labour'**
  String get typeLabour;

  /// No description provided for @filterMaxPrice.
  ///
  /// In en, this message translates to:
  /// **'Max price'**
  String get filterMaxPrice;

  /// No description provided for @filterMaxDistance.
  ///
  /// In en, this message translates to:
  /// **'Within'**
  String get filterMaxDistance;

  /// No description provided for @filterMinRating.
  ///
  /// In en, this message translates to:
  /// **'Min rating'**
  String get filterMinRating;

  /// No description provided for @filterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get filterAny;

  /// No description provided for @filterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get filterApply;

  /// No description provided for @filterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filterReset;

  /// No description provided for @searchDate.
  ///
  /// In en, this message translates to:
  /// **'On date'**
  String get searchDate;

  /// No description provided for @searchResultsFor.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get searchResultsFor;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No providers match. Try widening the filters or the date.'**
  String get searchNoResults;

  /// No description provided for @resultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} providers for {operation} near {village}'**
  String resultsCount(int count, String operation, String village);

  /// No description provided for @sortRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get sortRecommended;

  /// No description provided for @sortCheapest.
  ///
  /// In en, this message translates to:
  /// **'Lowest price'**
  String get sortCheapest;

  /// No description provided for @sortNearest.
  ///
  /// In en, this message translates to:
  /// **'Nearest'**
  String get sortNearest;

  /// No description provided for @rankDistance.
  ///
  /// In en, this message translates to:
  /// **'{km} km away'**
  String rankDistance(String km);

  /// No description provided for @rankReasonCheap.
  ///
  /// In en, this message translates to:
  /// **'price {pct} below average'**
  String rankReasonCheap(String pct);

  /// No description provided for @rankReasonRate.
  ///
  /// In en, this message translates to:
  /// **'{rating} rating'**
  String rankReasonRate(String rating);

  /// No description provided for @rankReasonClose.
  ///
  /// In en, this message translates to:
  /// **'very close to your farm'**
  String get rankReasonClose;

  /// No description provided for @rankReasonJobs.
  ///
  /// In en, this message translates to:
  /// **'{count} jobs completed'**
  String rankReasonJobs(int count);

  /// No description provided for @badgeNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get badgeNew;

  /// No description provided for @badgeVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get badgeVerified;

  /// No description provided for @badgeHigherThanUsual.
  ///
  /// In en, this message translates to:
  /// **'Higher than usual'**
  String get badgeHigherThanUsual;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @listingRatePerHour.
  ///
  /// In en, this message translates to:
  /// **'{rate} per hour'**
  String listingRatePerHour(String rate);

  /// No description provided for @listingRatePerAcre.
  ///
  /// In en, this message translates to:
  /// **'{rate} per acre'**
  String listingRatePerAcre(String rate);

  /// No description provided for @listingRatePerDay.
  ///
  /// In en, this message translates to:
  /// **'{rate} per day'**
  String listingRatePerDay(String rate);

  /// No description provided for @listingOperatorIncluded.
  ///
  /// In en, this message translates to:
  /// **'Operator included'**
  String get listingOperatorIncluded;

  /// No description provided for @listingOperatorExcluded.
  ///
  /// In en, this message translates to:
  /// **'Operator not included'**
  String get listingOperatorExcluded;

  /// No description provided for @listingFuelIncluded.
  ///
  /// In en, this message translates to:
  /// **'Fuel included'**
  String get listingFuelIncluded;

  /// No description provided for @listingFuelExcluded.
  ///
  /// In en, this message translates to:
  /// **'Fuel excluded'**
  String get listingFuelExcluded;

  /// No description provided for @listingWorkers.
  ///
  /// In en, this message translates to:
  /// **'{count} workers'**
  String listingWorkers(int count);

  /// No description provided for @listingUnavailableDate.
  ///
  /// In en, this message translates to:
  /// **'Not available on this date'**
  String get listingUnavailableDate;

  /// No description provided for @listingOutOfRadius.
  ///
  /// In en, this message translates to:
  /// **'Your farm is {km} km away. This provider covers only {radius} km.'**
  String listingOutOfRadius(String km, int radius);

  /// No description provided for @listingAbout.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get listingAbout;

  /// No description provided for @listingProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get listingProvider;

  /// No description provided for @listingReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get listingReviews;

  /// No description provided for @listingNoReviews.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet. Jobs completed by this provider appear here after farmers confirm completion.'**
  String get listingNoReviews;

  /// No description provided for @listingEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated cost'**
  String get listingEstimate;

  /// No description provided for @listingBook.
  ///
  /// In en, this message translates to:
  /// **'Book now'**
  String get listingBook;

  /// No description provided for @jobDetails.
  ///
  /// In en, this message translates to:
  /// **'Job details'**
  String get jobDetails;

  /// No description provided for @detailModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get detailModel;

  /// No description provided for @detailSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get detailSkills;

  /// No description provided for @detailServiceArea.
  ///
  /// In en, this message translates to:
  /// **'Service radius: {radius} km'**
  String detailServiceArea(int radius);

  /// No description provided for @detailBase.
  ///
  /// In en, this message translates to:
  /// **'Based in {village}'**
  String detailBase(String village);

  /// No description provided for @verifiedBooking.
  ///
  /// In en, this message translates to:
  /// **'Verified booking'**
  String get verifiedBooking;

  /// No description provided for @estimateTitle.
  ///
  /// In en, this message translates to:
  /// **'Cost estimate'**
  String get estimateTitle;

  /// No description provided for @estimateBase.
  ///
  /// In en, this message translates to:
  /// **'Base charge ({qty} x {rate})'**
  String estimateBase(String qty, String rate);

  /// No description provided for @estimateTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel charge ({km} km x {rate})'**
  String estimateTravel(String km, String rate);

  /// No description provided for @estimateOperator.
  ///
  /// In en, this message translates to:
  /// **'Operator charge'**
  String get estimateOperator;

  /// No description provided for @estimateFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel charge'**
  String get estimateFuel;

  /// No description provided for @estimatePlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform fee'**
  String get estimatePlatform;

  /// No description provided for @estimateRange.
  ///
  /// In en, this message translates to:
  /// **'{min} to {max}'**
  String estimateRange(String min, String max);

  /// No description provided for @estimateRangeNote.
  ///
  /// In en, this message translates to:
  /// **'Final amount depends on field conditions. The range covers 10 percent on either side.'**
  String get estimateRangeNote;

  /// No description provided for @estimateTypical.
  ///
  /// In en, this message translates to:
  /// **'Typical local rate for {operation}: {min} to {max}'**
  String estimateTypical(String operation, String min, String max);

  /// No description provided for @bookingDate.
  ///
  /// In en, this message translates to:
  /// **'Job date'**
  String get bookingDate;

  /// No description provided for @bookingStartTime.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get bookingStartTime;

  /// No description provided for @bookingAcreage.
  ///
  /// In en, this message translates to:
  /// **'Area to cover'**
  String get bookingAcreage;

  /// No description provided for @bookingDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get bookingDuration;

  /// No description provided for @bookingDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get bookingDays;

  /// No description provided for @bookingHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get bookingHours;

  /// No description provided for @bookingWorkersNeeded.
  ///
  /// In en, this message translates to:
  /// **'Workers needed'**
  String get bookingWorkersNeeded;

  /// No description provided for @bookingOperation.
  ///
  /// In en, this message translates to:
  /// **'Operation'**
  String get bookingOperation;

  /// No description provided for @bookingSelectFarm.
  ///
  /// In en, this message translates to:
  /// **'Select farm'**
  String get bookingSelectFarm;

  /// No description provided for @bookingNoFarm.
  ///
  /// In en, this message translates to:
  /// **'Add a farm first to book a service.'**
  String get bookingNoFarm;

  /// No description provided for @bookingAddFarm.
  ///
  /// In en, this message translates to:
  /// **'Add farm'**
  String get bookingAddFarm;

  /// No description provided for @bookingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to payment'**
  String get bookingContinue;

  /// No description provided for @weatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather on {date}'**
  String weatherTitle(String date);

  /// No description provided for @weatherOk.
  ///
  /// In en, this message translates to:
  /// **'Conditions look suitable for {operation}. You can book this date.'**
  String weatherOk(String operation);

  /// No description provided for @weatherWarn.
  ///
  /// In en, this message translates to:
  /// **'Weather may not suit {operation} on this date.'**
  String weatherWarn(String operation);

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'Rain chance {pct} percent'**
  String weatherRain(int pct);

  /// No description provided for @weatherWind.
  ///
  /// In en, this message translates to:
  /// **'Wind {kmh} km/h'**
  String weatherWind(String kmh);

  /// No description provided for @weatherRainMm.
  ///
  /// In en, this message translates to:
  /// **'Rainfall {mm} mm'**
  String weatherRainMm(String mm);

  /// No description provided for @weatherAltDates.
  ///
  /// In en, this message translates to:
  /// **'Better dates nearby'**
  String get weatherAltDates;

  /// No description provided for @weatherAdviceNote.
  ///
  /// In en, this message translates to:
  /// **'Advice only. This uses rules set for this pilot. The final decision is yours.'**
  String get weatherAdviceNote;

  /// No description provided for @weatherSource.
  ///
  /// In en, this message translates to:
  /// **'Forecast data: Open-Meteo. Rules: pilot defaults.'**
  String get weatherSource;

  /// No description provided for @weatherUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Forecast unavailable right now. Choose the date you prefer; you can still cancel later as per rules.'**
  String get weatherUnavailable;

  /// No description provided for @paymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay with UPI'**
  String get paymentTitle;

  /// No description provided for @paymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount to pay'**
  String get paymentAmount;

  /// No description provided for @paymentUpiSheet.
  ///
  /// In en, this message translates to:
  /// **'Choose a UPI app (test mode)'**
  String get paymentUpiSheet;

  /// No description provided for @paymentGPay.
  ///
  /// In en, this message translates to:
  /// **'Google Pay'**
  String get paymentGPay;

  /// No description provided for @paymentPhonePe.
  ///
  /// In en, this message translates to:
  /// **'PhonePe'**
  String get paymentPhonePe;

  /// No description provided for @paymentAnyUpi.
  ///
  /// In en, this message translates to:
  /// **'Any UPI app'**
  String get paymentAnyUpi;

  /// No description provided for @paymentTestNote.
  ///
  /// In en, this message translates to:
  /// **'Test mode. No real money moves. A failed payment leaves the booking unpaid, and you can retry.'**
  String get paymentTestNote;

  /// No description provided for @paymentPayNow.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}'**
  String paymentPayNow(String amount);

  /// No description provided for @waitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment result...'**
  String get waitingPayment;

  /// No description provided for @simulateFailure.
  ///
  /// In en, this message translates to:
  /// **'Mark payment failed (for demo)'**
  String get simulateFailure;

  /// No description provided for @paymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment received'**
  String get paymentSuccess;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed or cancelled'**
  String get paymentFailed;

  /// No description provided for @paymentFailedDesc.
  ///
  /// In en, this message translates to:
  /// **'Your booking is still unpaid and not confirmed. You can retry the payment now.'**
  String get paymentFailedDesc;

  /// No description provided for @paymentSuccessDesc.
  ///
  /// In en, this message translates to:
  /// **'Verified against the test gateway record. Your request is now with the provider.'**
  String get paymentSuccessDesc;

  /// No description provided for @receiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get receiptTitle;

  /// No description provided for @receiptBookingId.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get receiptBookingId;

  /// No description provided for @receiptTxnId.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get receiptTxnId;

  /// No description provided for @receiptStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get receiptStatus;

  /// No description provided for @receiptPaymentTime.
  ///
  /// In en, this message translates to:
  /// **'Paid at'**
  String get receiptPaymentTime;

  /// No description provided for @bookingsTitle.
  ///
  /// In en, this message translates to:
  /// **'My bookings'**
  String get bookingsTitle;

  /// No description provided for @bookingsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bookings yet. Search for a service and make your first booking.'**
  String get bookingsEmpty;

  /// No description provided for @bookingsUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get bookingsUpcoming;

  /// No description provided for @bookingsHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get bookingsHistory;

  /// No description provided for @statePendingPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment pending'**
  String get statePendingPayment;

  /// No description provided for @stateAwaitingProvider.
  ///
  /// In en, this message translates to:
  /// **'Waiting for provider'**
  String get stateAwaitingProvider;

  /// No description provided for @stateAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get stateAccepted;

  /// No description provided for @stateInProgress.
  ///
  /// In en, this message translates to:
  /// **'Work in progress'**
  String get stateInProgress;

  /// No description provided for @stateCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get stateCompleted;

  /// No description provided for @stateRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get stateRejected;

  /// No description provided for @stateCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get stateCancelled;

  /// No description provided for @stateExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get stateExpired;

  /// No description provided for @stateDisputed.
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get stateDisputed;

  /// No description provided for @stateCreated.
  ///
  /// In en, this message translates to:
  /// **'Order created'**
  String get stateCreated;

  /// No description provided for @statePaymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment verified'**
  String get statePaymentSuccess;

  /// No description provided for @statePaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get statePaymentFailed;

  /// No description provided for @stateRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get stateRefunded;

  /// No description provided for @stateRefundPending.
  ///
  /// In en, this message translates to:
  /// **'Refund processing'**
  String get stateRefundPending;

  /// No description provided for @bookingDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking details'**
  String get bookingDetailTitle;

  /// No description provided for @bookingSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get bookingSchedule;

  /// No description provided for @bookingFarm.
  ///
  /// In en, this message translates to:
  /// **'Farm'**
  String get bookingFarm;

  /// No description provided for @bookingProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get bookingProvider;

  /// No description provided for @bookingTotal.
  ///
  /// In en, this message translates to:
  /// **'Total paid'**
  String get bookingTotal;

  /// No description provided for @bookingPayPending.
  ///
  /// In en, this message translates to:
  /// **'Complete payment'**
  String get bookingPayPending;

  /// No description provided for @bookingCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get bookingCancel;

  /// No description provided for @bookingCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this booking? Refund depends on timing: full before acceptance, 80 percent more than a day ahead, 50 percent within a day.'**
  String get bookingCancelConfirm;

  /// No description provided for @bookingCancelledRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund of {amount} will be recorded.'**
  String bookingCancelledRefund(String amount);

  /// No description provided for @timelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get timelineTitle;

  /// No description provided for @confirmCompletion.
  ///
  /// In en, this message translates to:
  /// **'Confirm completion'**
  String get confirmCompletion;

  /// No description provided for @rateTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate this service'**
  String get rateTitle;

  /// No description provided for @rateQuestion.
  ///
  /// In en, this message translates to:
  /// **'How was {provider}?'**
  String rateQuestion(String provider);

  /// No description provided for @rateCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Say how the work went (optional)'**
  String get rateCommentHint;

  /// No description provided for @rateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit rating'**
  String get rateSubmit;

  /// No description provided for @rateOnceNote.
  ///
  /// In en, this message translates to:
  /// **'You can rate each completed booking once.'**
  String get rateOnceNote;

  /// No description provided for @providerResponseTime.
  ///
  /// In en, this message translates to:
  /// **'Responds within 12 hours. Request auto expires after that.'**
  String get providerResponseTime;

  /// No description provided for @providerDashboard.
  ///
  /// In en, this message translates to:
  /// **'Provider home'**
  String get providerDashboard;

  /// No description provided for @providerRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get providerRequests;

  /// No description provided for @providerScheduleEmpty.
  ///
  /// In en, this message translates to:
  /// **'No upcoming jobs. Listing availability stays under your control.'**
  String get providerScheduleEmpty;

  /// No description provided for @providerSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get providerSchedule;

  /// No description provided for @providerEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get providerEarnings;

  /// No description provided for @providerEarningsSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled (simulated)'**
  String get providerEarningsSettled;

  /// No description provided for @providerEarningsPending.
  ///
  /// In en, this message translates to:
  /// **'Pending settlement'**
  String get providerEarningsPending;

  /// No description provided for @providerJobsDone.
  ///
  /// In en, this message translates to:
  /// **'Jobs completed'**
  String get providerJobsDone;

  /// No description provided for @providerAvgRating.
  ///
  /// In en, this message translates to:
  /// **'Average rating'**
  String get providerAvgRating;

  /// No description provided for @providerListingSection.
  ///
  /// In en, this message translates to:
  /// **'Your listings'**
  String get providerListingSection;

  /// No description provided for @providerNoListings.
  ///
  /// In en, this message translates to:
  /// **'No listings yet. Add machinery or labour to start receiving requests.'**
  String get providerNoListings;

  /// No description provided for @listingCreate.
  ///
  /// In en, this message translates to:
  /// **'Add listing'**
  String get listingCreate;

  /// No description provided for @listingEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get listingEdit;

  /// No description provided for @listingType.
  ///
  /// In en, this message translates to:
  /// **'Listing type'**
  String get listingType;

  /// No description provided for @listingCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get listingCategory;

  /// No description provided for @listingTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get listingTitle;

  /// No description provided for @listingTitleHint.
  ///
  /// In en, this message translates to:
  /// **'For example: John Deere 5310 with rotavator'**
  String get listingTitleHint;

  /// No description provided for @listingRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get listingRate;

  /// No description provided for @listingRateUnit.
  ///
  /// In en, this message translates to:
  /// **'Rate unit'**
  String get listingRateUnit;

  /// No description provided for @unitHour.
  ///
  /// In en, this message translates to:
  /// **'per hour'**
  String get unitHour;

  /// No description provided for @unitAcre.
  ///
  /// In en, this message translates to:
  /// **'per acre'**
  String get unitAcre;

  /// No description provided for @unitDay.
  ///
  /// In en, this message translates to:
  /// **'per day'**
  String get unitDay;

  /// No description provided for @listingOperator.
  ///
  /// In en, this message translates to:
  /// **'Operator included?'**
  String get listingOperator;

  /// No description provided for @listingFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel included?'**
  String get listingFuel;

  /// No description provided for @listingWorkersCount.
  ///
  /// In en, this message translates to:
  /// **'Number of workers'**
  String get listingWorkersCount;

  /// No description provided for @listingSkill.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get listingSkill;

  /// No description provided for @listingSkillHint.
  ///
  /// In en, this message translates to:
  /// **'For example: weeding, harvesting, transplanting'**
  String get listingSkillHint;

  /// No description provided for @listingTravelPerKm.
  ///
  /// In en, this message translates to:
  /// **'Travel charge per km'**
  String get listingTravelPerKm;

  /// No description provided for @listingServiceRadius.
  ///
  /// In en, this message translates to:
  /// **'Service radius in km'**
  String get listingServiceRadius;

  /// No description provided for @listingActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get listingActive;

  /// No description provided for @listingPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get listingPaused;

  /// No description provided for @listingAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get listingAvailability;

  /// No description provided for @availabilityNote.
  ///
  /// In en, this message translates to:
  /// **'Tap a date to block it. Booked dates are marked by the system.'**
  String get availabilityNote;

  /// No description provided for @listingSave.
  ///
  /// In en, this message translates to:
  /// **'Save listing'**
  String get listingSave;

  /// No description provided for @requestFrom.
  ///
  /// In en, this message translates to:
  /// **'Request from {name}'**
  String requestFrom(String name);

  /// No description provided for @requestAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept job'**
  String get requestAccept;

  /// No description provided for @requestReject.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get requestReject;

  /// No description provided for @markDone.
  ///
  /// In en, this message translates to:
  /// **'Mark work done'**
  String get markDone;

  /// No description provided for @requestDeadline.
  ///
  /// In en, this message translates to:
  /// **'Farmer expects a response by {time}. Requests auto expire after 12 hours.'**
  String requestDeadline(String time);

  /// No description provided for @providerWaitingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the farmer to confirm completion. Earnings settle after that.'**
  String get providerWaitingConfirm;

  /// No description provided for @requestRejectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Decline this request? The farmer\'s payment is refunded in full.'**
  String get requestRejectConfirm;

  /// No description provided for @requestDeclinedByProvider.
  ///
  /// In en, this message translates to:
  /// **'Declined by provider'**
  String get requestDeclinedByProvider;

  /// No description provided for @notifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifTitle;

  /// No description provided for @notifEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Booking and payment events appear here.'**
  String get notifEmpty;

  /// No description provided for @notifNewRequest.
  ///
  /// In en, this message translates to:
  /// **'New request: {title}'**
  String notifNewRequest(String title);

  /// No description provided for @notifAccepted.
  ///
  /// In en, this message translates to:
  /// **'Booking accepted: {title}'**
  String notifAccepted(String title);

  /// No description provided for @notifRejected.
  ///
  /// In en, this message translates to:
  /// **'Booking declined: {title}'**
  String notifRejected(String title);

  /// No description provided for @notifPaymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment verified for {title}'**
  String notifPaymentSuccess(String title);

  /// No description provided for @notifPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed for {title}'**
  String notifPaymentFailed(String title);

  /// No description provided for @notifRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund recorded for {title}'**
  String notifRefund(String title);

  /// No description provided for @notifCompleted.
  ///
  /// In en, this message translates to:
  /// **'Marked done: {title}'**
  String notifCompleted(String title);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profileLogout;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out of VAgriConnect on this device?'**
  String get logoutConfirm;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get profileLanguage;

  /// No description provided for @profileLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get profileLegal;

  /// No description provided for @profilePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get profilePrivacy;

  /// No description provided for @profileTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get profileTerms;

  /// No description provided for @profileVersion.
  ///
  /// In en, this message translates to:
  /// **'Version 0.1.0'**
  String get profileVersion;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyTitle;

  /// No description provided for @termsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get termsTitle;

  /// No description provided for @errGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errGeneric;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection and retry.'**
  String get errNetwork;

  /// No description provided for @errOfflineWeather.
  ///
  /// In en, this message translates to:
  /// **'Showing pilot sample forecast instead of live data.'**
  String get errOfflineWeather;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @nextLabel.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextLabel;

  /// No description provided for @deleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteLabel;

  /// No description provided for @saveLabel.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveLabel;

  /// No description provided for @notifMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notifMarkAllRead;

  /// No description provided for @privacyCollectTitle.
  ///
  /// In en, this message translates to:
  /// **'What this app stores'**
  String get privacyCollectTitle;

  /// No description provided for @privacyCollectBody.
  ///
  /// In en, this message translates to:
  /// **'VAgriConnect is a pilot app for Tumakuru district, Karnataka. In this build your name, phone number, role, language preference, farm details, bookings, payment records and listings are stored only on this device. Nothing is uploaded to a server.'**
  String get privacyCollectBody;

  /// No description provided for @privacyPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Bookings and payments'**
  String get privacyPaymentsTitle;

  /// No description provided for @privacyPaymentsBody.
  ///
  /// In en, this message translates to:
  /// **'Bookings you create stay in the app. The UPI payment step is a simulated test gateway: no real money moves, no bank or UPI account is read, and no payment credentials are collected.'**
  String get privacyPaymentsBody;

  /// No description provided for @privacyWeatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather data'**
  String get privacyWeatherTitle;

  /// No description provided for @privacyWeatherBody.
  ///
  /// In en, this message translates to:
  /// **'The work-day advice card fetches a public weather forecast from Open-Meteo for the farm location set in your profile. The request contains approximate village coordinates only. When the network is unavailable the app shows a clearly labelled sample forecast instead.'**
  String get privacyWeatherBody;

  /// No description provided for @privacyPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get privacyPermissionsTitle;

  /// No description provided for @privacyPermissionsBody.
  ///
  /// In en, this message translates to:
  /// **'The pilot does not need device permissions. A later version may ask for coarse location to place your farm near your village, and for notification permission about booking updates. You will be asked consent before either permission is used.'**
  String get privacyPermissionsBody;

  /// No description provided for @privacyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Deletion and sign out'**
  String get privacyDeleteTitle;

  /// No description provided for @privacyDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Sign out keeps your data on the device so you can return without retyping details. Deleting the app storage removes every record locally. You can also remove farms and listings from the profile and listings screens at any time.'**
  String get privacyDeleteBody;

  /// No description provided for @privacyContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get privacyContactTitle;

  /// No description provided for @privacyContactBody.
  ///
  /// In en, this message translates to:
  /// **'Questions about privacy in the pilot can be sent to the VAgriConnect team. The contact details of the pilot facilitator are shared on the pilot notice board in your village.'**
  String get privacyContactBody;

  /// No description provided for @termsScopeTitle.
  ///
  /// In en, this message translates to:
  /// **'What this app is'**
  String get termsScopeTitle;

  /// No description provided for @termsScopeBody.
  ///
  /// In en, this message translates to:
  /// **'VAgriConnect helps farmers find provider machinery and labour services, compare a fair estimate and book a work day. It is not the party that performs the work; that responsibility stays with the provider you book.'**
  String get termsScopeBody;

  /// No description provided for @termsRatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimates and rates'**
  String get termsRatesTitle;

  /// No description provided for @termsRatesBody.
  ///
  /// In en, this message translates to:
  /// **'Every booking shows an estimate range built from the listed rate, the travel charge and typical local reference rates for the district, shown in a band roughly 10 percent lower or higher than the central figure. Field conditions can move the final amount within that band.'**
  String get termsRatesBody;

  /// No description provided for @termsPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment before work starts'**
  String get termsPaymentTitle;

  /// No description provided for @termsPaymentBody.
  ///
  /// In en, this message translates to:
  /// **'The day is confirmed by paying first. After a successful payment the request goes to the provider. If the provider declines, the paid amount is refunded in full. In this build payments run on a test gateway and no real money is taken.'**
  String get termsPaymentBody;

  /// No description provided for @termsCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancellations and refunds'**
  String get termsCancelTitle;

  /// No description provided for @termsCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Cancelling before the provider accepts refunds the full amount. After acceptance, cancelling more than 24 hours before work starts refunds 80 percent; cancelling within 24 hours refunds 50 percent. The platform fee, Flat 20 rupees or 2 percent whichever is higher, is not refunded.'**
  String get termsCancelBody;

  /// No description provided for @termsJobsTitle.
  ///
  /// In en, this message translates to:
  /// **'Completion of work'**
  String get termsJobsTitle;

  /// No description provided for @termsJobsBody.
  ///
  /// In en, this message translates to:
  /// **'The provider marks the work done, then the farmer confirms completion. Earnings for the provider settle only after that confirmation. Booking records keep the timestamps for each of these steps.'**
  String get termsJobsBody;

  /// No description provided for @termsRatingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ratings and reviews'**
  String get termsRatingsTitle;

  /// No description provided for @termsRatingsBody.
  ///
  /// In en, this message translates to:
  /// **'Each completed booking can be rated once, with an optional comment. Reviews should describe the work that actually happened. Reviews advertising unrelated services are removed, and providers cannot write reviews for their own listings.'**
  String get termsRatingsBody;

  /// No description provided for @termsConductTitle.
  ///
  /// In en, this message translates to:
  /// **'Fair use'**
  String get termsConductTitle;

  /// No description provided for @termsConductBody.
  ///
  /// In en, this message translates to:
  /// **'Do not book with false details, reject paid bookings without cause or misuse the test payment sheet. The pilot team can suspend accounts that break these terms.'**
  String get termsConductBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'kn'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kn':
      return AppLocalizationsKn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

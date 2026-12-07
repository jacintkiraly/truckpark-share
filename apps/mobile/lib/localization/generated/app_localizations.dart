import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ga.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_it.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mt.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('ar'),
    Locale('bg'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('fi'),
    Locale('fr'),
    Locale('ga'),
    Locale('hr'),
    Locale('hu'),
    Locale('it'),
    Locale('lt'),
    Locale('lv'),
    Locale('mt'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sv'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'TruckPark Share'**
  String get appTitle;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguage;

  /// No description provided for @languageDescription.
  ///
  /// In en, this message translates to:
  /// **'TruckPark Share is available\nin multiple languages.'**
  String get languageDescription;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'TruckPark Share'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share your spot. Help the next driver.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Real-time truck parking availability\npowered by the driver community.'**
  String get welcomeDescription;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @joinCommunity.
  ///
  /// In en, this message translates to:
  /// **'Join the Community'**
  String get joinCommunity;

  /// No description provided for @signInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign In'**
  String get signInPrompt;

  /// No description provided for @communityTitle.
  ///
  /// In en, this message translates to:
  /// **'Helping each other\nmakes parking easier.'**
  String get communityTitle;

  /// No description provided for @communityDescription.
  ///
  /// In en, this message translates to:
  /// **'Every shared parking space helps another professional driver.\n\nTogether we can reduce stress, save time and make the roads safer.'**
  String get communityDescription;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createAccountTitle;

  /// No description provided for @createAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join the TruckPark Share community.'**
  String get createAccountSubtitle;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @creatingAccount.
  ///
  /// In en, this message translates to:
  /// **'Creating account...'**
  String get creatingAccount;

  /// No description provided for @registrationSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Registration successful!'**
  String get registrationSuccessful;

  /// No description provided for @registrationFailed.
  ///
  /// In en, this message translates to:
  /// **'Registration failed.'**
  String get registrationFailed;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name.'**
  String get enterName;

  /// No description provided for @nameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Name must contain at least 2 characters.'**
  String get nameTooShort;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address.'**
  String get enterEmail;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get enterPassword;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least 8 characters.'**
  String get passwordTooShort;

  /// No description provided for @confirmYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password.'**
  String get confirmYourPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @authErrorEmailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with this email.'**
  String get authErrorEmailAlreadyInUse;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Your password is too weak.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get authErrorTooManyRequests;

  /// No description provided for @authErrorNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your connection.'**
  String get authErrorNetworkError;

  /// No description provided for @authErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authErrorUnknown;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue with TruckPark Share.'**
  String get loginSubtitle;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in...'**
  String get signingIn;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @noAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Create Account'**
  String get noAccountPrompt;

  /// No description provided for @loginSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Signed in successfully.'**
  String get loginSuccessful;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we\'ll send you a password reset link.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @sendingResetLink.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sendingResetLink;

  /// No description provided for @passwordResetEmailSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for this email, a password reset link has been sent.'**
  String get passwordResetEmailSent;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to Sign In'**
  String get backToSignIn;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to TruckPark Share'**
  String get homeWelcome;

  /// No description provided for @homePlaceholderDescription.
  ///
  /// In en, this message translates to:
  /// **'You\'re signed in. The driver experience is coming next.'**
  String get homePlaceholderDescription;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @signingOut.
  ///
  /// In en, this message translates to:
  /// **'Signing out...'**
  String get signingOut;

  /// No description provided for @authErrorEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Your email address has not been verified yet.'**
  String get authErrorEmailNotVerified;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a verification link to your email address.'**
  String get verifyEmailSubtitle;

  /// No description provided for @verifyEmailInstructions.
  ///
  /// In en, this message translates to:
  /// **'Open the verification email and follow the link. Then return here and check your verification status.'**
  String get verifyEmailInstructions;

  /// No description provided for @sendVerificationEmail.
  ///
  /// In en, this message translates to:
  /// **'Send verification email'**
  String get sendVerificationEmail;

  /// No description provided for @sendingVerificationEmail.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sendingVerificationEmail;

  /// No description provided for @verificationEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent. Please check your inbox.'**
  String get verificationEmailSent;

  /// No description provided for @checkVerification.
  ///
  /// In en, this message translates to:
  /// **'I\'ve verified my email'**
  String get checkVerification;

  /// No description provided for @checkingVerification.
  ///
  /// In en, this message translates to:
  /// **'Checking...'**
  String get checkingVerification;

  /// No description provided for @emailVerifiedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Your email has been verified successfully.'**
  String get emailVerifiedSuccessfully;

  /// No description provided for @verificationEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent to:'**
  String get verificationEmailAddress;

  /// No description provided for @verificationCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Your email has not been verified yet. Please check your inbox and try again.'**
  String get verificationCheckFailed;

  /// No description provided for @navigationMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get navigationMap;

  /// No description provided for @navigationCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get navigationCommunity;

  /// No description provided for @navigationProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navigationProfile;

  /// No description provided for @parkingMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Parking Map'**
  String get parkingMapTitle;

  /// No description provided for @parkingMapPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Parking map coming next.'**
  String get parkingMapPlaceholder;

  /// No description provided for @driverCommunityTitle.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get driverCommunityTitle;

  /// No description provided for @driverCommunityPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Driver community coming soon.'**
  String get driverCommunityPlaceholder;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profilePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Driver profile coming soon.'**
  String get profilePlaceholder;

  /// No description provided for @profileAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileAccount;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileName;

  /// No description provided for @profileEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profileEmail;

  /// No description provided for @profileEmailStatus.
  ///
  /// In en, this message translates to:
  /// **'Email status'**
  String get profileEmailStatus;

  /// No description provided for @profileEmailVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get profileEmailVerified;

  /// No description provided for @profileEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get profileEmailNotVerified;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileNoName.
  ///
  /// In en, this message translates to:
  /// **'No name provided'**
  String get profileNoName;

  /// No description provided for @locationLoading.
  ///
  /// In en, this message translates to:
  /// **'Finding your location...'**
  String get locationLoading;

  /// No description provided for @locationServiceDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off'**
  String get locationServiceDisabledTitle;

  /// No description provided for @locationServiceDisabledMessage.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services to see your position and nearby truck parking.'**
  String get locationServiceDisabledMessage;

  /// No description provided for @locationPermissionDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Location permission needed'**
  String get locationPermissionDeniedTitle;

  /// No description provided for @locationPermissionDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'Allow location access so TruckPark Share can show your position and nearby parking.'**
  String get locationPermissionDeniedMessage;

  /// No description provided for @locationPermissionPermanentlyDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked'**
  String get locationPermissionPermanentlyDeniedTitle;

  /// No description provided for @locationPermissionPermanentlyDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'Location access has been blocked. Open app settings to allow location access.'**
  String get locationPermissionPermanentlyDeniedMessage;

  /// No description provided for @locationErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location'**
  String get locationErrorTitle;

  /// No description provided for @locationErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while finding your location. Please try again.'**
  String get locationErrorMessage;

  /// No description provided for @locationAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Location found'**
  String get locationAvailableTitle;

  /// No description provided for @locationAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get locationAccuracy;

  /// No description provided for @locationMeters.
  ///
  /// In en, this message translates to:
  /// **'{value} m'**
  String locationMeters(String value);

  /// No description provided for @locationRetry.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get locationRetry;

  /// No description provided for @locationOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Location Settings'**
  String get locationOpenSettings;

  /// No description provided for @locationOpenAppSettings.
  ///
  /// In en, this message translates to:
  /// **'Open App Settings'**
  String get locationOpenAppSettings;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @addParking.
  ///
  /// In en, this message translates to:
  /// **'Add parking spot'**
  String get addParking;

  /// No description provided for @mapView.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get mapView;

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get listView;

  /// No description provided for @parkingLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading parking spots...'**
  String get parkingLoading;

  /// No description provided for @parkingLoadError.
  ///
  /// In en, this message translates to:
  /// **'Parking spots could not be loaded'**
  String get parkingLoadError;

  /// No description provided for @parkingNoSpots.
  ///
  /// In en, this message translates to:
  /// **'No parking spots available'**
  String get parkingNoSpots;

  /// No description provided for @parkingName.
  ///
  /// In en, this message translates to:
  /// **'Parking name'**
  String get parkingName;

  /// No description provided for @parkingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter parking name'**
  String get parkingNameHint;

  /// No description provided for @parkingType.
  ///
  /// In en, this message translates to:
  /// **'Parking type'**
  String get parkingType;

  /// No description provided for @parkingTotalSpaces.
  ///
  /// In en, this message translates to:
  /// **'Total spaces'**
  String get parkingTotalSpaces;

  /// No description provided for @parkingFreeSpaces.
  ///
  /// In en, this message translates to:
  /// **'{free} / {total} free'**
  String parkingFreeSpaces(int free, int total);

  /// No description provided for @parkingLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get parkingLocation;

  /// No description provided for @parkingServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get parkingServices;

  /// No description provided for @parkingVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get parkingVerified;

  /// No description provided for @parkingNavigate.
  ///
  /// In en, this message translates to:
  /// **'Navigate here'**
  String get parkingNavigate;

  /// No description provided for @parkingSessionStart.
  ///
  /// In en, this message translates to:
  /// **'Start parking session'**
  String get parkingSessionStart;

  /// No description provided for @parkingSessionActive.
  ///
  /// In en, this message translates to:
  /// **'Parking session active'**
  String get parkingSessionActive;

  /// No description provided for @parkingSessionLeavingSoon.
  ///
  /// In en, this message translates to:
  /// **'Leaving soon'**
  String get parkingSessionLeavingSoon;

  /// No description provided for @parkingSessionMarkLeavingSoon.
  ///
  /// In en, this message translates to:
  /// **'I\'m leaving soon'**
  String get parkingSessionMarkLeavingSoon;

  /// No description provided for @parkingSessionClose.
  ///
  /// In en, this message translates to:
  /// **'Close parking session'**
  String get parkingSessionClose;

  /// No description provided for @parkingSessionSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a new parking session?'**
  String get parkingSessionSwitchTitle;

  /// No description provided for @parkingSessionSwitchMessage.
  ///
  /// In en, this message translates to:
  /// **'You already have a parking session open. Starting a new one here will close the current session and start a new one at this parking spot.'**
  String get parkingSessionSwitchMessage;

  /// No description provided for @parkingSessionSwitchConfirm.
  ///
  /// In en, this message translates to:
  /// **'Close and start new session'**
  String get parkingSessionSwitchConfirm;

  /// No description provided for @parkingEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get parkingEditButton;

  /// No description provided for @parkingAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get parkingAvailable;

  /// No description provided for @parkingNearlyFull.
  ///
  /// In en, this message translates to:
  /// **'Nearly full'**
  String get parkingNearlyFull;

  /// No description provided for @parkingFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get parkingFull;

  /// No description provided for @parkingClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get parkingClosed;

  /// No description provided for @parkingServiceToilets.
  ///
  /// In en, this message translates to:
  /// **'Toilets'**
  String get parkingServiceToilets;

  /// No description provided for @parkingServiceShowers.
  ///
  /// In en, this message translates to:
  /// **'Showers'**
  String get parkingServiceShowers;

  /// No description provided for @parkingServiceRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get parkingServiceRestaurant;

  /// No description provided for @parkingServiceFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get parkingServiceFuel;

  /// No description provided for @parkingServiceSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get parkingServiceSecurity;

  /// No description provided for @parkingServiceWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get parkingServiceWifi;

  /// No description provided for @parkingServiceElectricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get parkingServiceElectricity;

  /// No description provided for @parkingServiceWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get parkingServiceWater;

  /// No description provided for @parkingTypeMotorway.
  ///
  /// In en, this message translates to:
  /// **'Motorway parking'**
  String get parkingTypeMotorway;

  /// No description provided for @parkingTypeServiceArea.
  ///
  /// In en, this message translates to:
  /// **'Service area'**
  String get parkingTypeServiceArea;

  /// No description provided for @parkingTypeFuelStation.
  ///
  /// In en, this message translates to:
  /// **'Fuel station'**
  String get parkingTypeFuelStation;

  /// No description provided for @parkingTypeLogisticsCenter.
  ///
  /// In en, this message translates to:
  /// **'Logistics center'**
  String get parkingTypeLogisticsCenter;

  /// No description provided for @parkingTypeIndustrial.
  ///
  /// In en, this message translates to:
  /// **'Industrial area'**
  String get parkingTypeIndustrial;

  /// No description provided for @parkingTypePublicParking.
  ///
  /// In en, this message translates to:
  /// **'Public parking'**
  String get parkingTypePublicParking;

  /// No description provided for @parkingTypePrivateParking.
  ///
  /// In en, this message translates to:
  /// **'Private parking'**
  String get parkingTypePrivateParking;

  /// No description provided for @parkingSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get parkingSaving;

  /// No description provided for @parkingSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Parking spot added successfully.'**
  String get parkingSaveSuccess;

  /// No description provided for @parkingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save parking spot.'**
  String get parkingSaveFailed;

  /// No description provided for @parkingLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Your current location is required to add a parking spot.'**
  String get parkingLocationRequired;

  /// No description provided for @parkingFreeSpacesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid number of free spaces.'**
  String get parkingFreeSpacesInvalid;

  /// No description provided for @parkingTotalSpacesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid number of parking spaces.'**
  String get parkingTotalSpacesInvalid;

  /// No description provided for @parkingFreeSpacesLabel.
  ///
  /// In en, this message translates to:
  /// **'Free spaces'**
  String get parkingFreeSpacesLabel;

  /// No description provided for @editParkingTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit parking'**
  String get editParkingTitle;

  /// No description provided for @parkingUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Parking spot updated successfully.'**
  String get parkingUpdateSuccess;

  /// No description provided for @parkingUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update parking spot.'**
  String get parkingUpdateFailed;

  /// No description provided for @parkingFreeSpacesExceedTotal.
  ///
  /// In en, this message translates to:
  /// **'Free spaces cannot be greater than total spaces.'**
  String get parkingFreeSpacesExceedTotal;

  /// No description provided for @parkingDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete parking'**
  String get parkingDeleteTitle;

  /// No description provided for @parkingDeleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this parking spot? This action cannot be undone.'**
  String get parkingDeleteConfirmation;

  /// No description provided for @parkingDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete parking spot.'**
  String get parkingDeleteFailed;

  /// No description provided for @parkingSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get parkingSaveChanges;

  /// No description provided for @parkingDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete parking'**
  String get parkingDelete;

  /// No description provided for @parkingTitle.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get parkingTitle;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @parkingSessionDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Set planned parking duration'**
  String get parkingSessionDurationTitle;

  /// No description provided for @parkingSessionDurationHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get parkingSessionDurationHours;

  /// No description provided for @parkingSessionDurationMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get parkingSessionDurationMinutes;

  /// No description provided for @parkingSessionDurationInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a duration greater than zero. Minutes must be between 0 and 59.'**
  String get parkingSessionDurationInvalid;

  /// No description provided for @parkingSessionDurationConfirm.
  ///
  /// In en, this message translates to:
  /// **'Apply duration'**
  String get parkingSessionDurationConfirm;

  /// No description provided for @parkingSessionDurationNoPlannedEnd.
  ///
  /// In en, this message translates to:
  /// **'I will close parking manually'**
  String get parkingSessionDurationNoPlannedEnd;

  /// No description provided for @parkingServiceAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get parkingServiceAvailable;

  /// No description provided for @parkingServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get parkingServiceUnavailable;

  /// No description provided for @parkingServiceUnknown.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get parkingServiceUnknown;

  /// No description provided for @parkingVerificationUnverified.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get parkingVerificationUnverified;

  /// No description provided for @parkingVerificationCommunityUpdated.
  ///
  /// In en, this message translates to:
  /// **'Community updated'**
  String get parkingVerificationCommunityUpdated;

  /// No description provided for @parkingVerificationDriverConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Driver verified on site'**
  String get parkingVerificationDriverConfirmed;

  /// No description provided for @parkingVerificationOperatorConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Operator confirmed'**
  String get parkingVerificationOperatorConfirmed;

  /// No description provided for @parkingVerificationLegacyVerified.
  ///
  /// In en, this message translates to:
  /// **'Previously verified'**
  String get parkingVerificationLegacyVerified;

  /// No description provided for @parkingFacilityParking.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get parkingFacilityParking;

  /// No description provided for @parkingFacilityFueling.
  ///
  /// In en, this message translates to:
  /// **'Fueling'**
  String get parkingFacilityFueling;

  /// No description provided for @parkingFacilityRestArea.
  ///
  /// In en, this message translates to:
  /// **'Rest area'**
  String get parkingFacilityRestArea;

  /// No description provided for @parkingFacilityTruckStopAndRestArea.
  ///
  /// In en, this message translates to:
  /// **'Truck stop / rest area'**
  String get parkingFacilityTruckStopAndRestArea;

  /// No description provided for @parkingFacilityFuelingAndTruckStop.
  ///
  /// In en, this message translates to:
  /// **'Fueling / truck stop'**
  String get parkingFacilityFuelingAndTruckStop;

  /// No description provided for @parkingFacilityParkingAndRestArea.
  ///
  /// In en, this message translates to:
  /// **'Parking / rest area'**
  String get parkingFacilityParkingAndRestArea;

  /// No description provided for @parkingSourceOfficialAuthority.
  ///
  /// In en, this message translates to:
  /// **'Official authority'**
  String get parkingSourceOfficialAuthority;

  /// No description provided for @parkingSourceParkingOperator.
  ///
  /// In en, this message translates to:
  /// **'Parking operator'**
  String get parkingSourceParkingOperator;

  /// No description provided for @parkingSourceCommercialDatabase.
  ///
  /// In en, this message translates to:
  /// **'Commercial database'**
  String get parkingSourceCommercialDatabase;

  /// No description provided for @parkingSourceCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community source'**
  String get parkingSourceCommunity;

  /// No description provided for @parkingSourceResearchDataset.
  ///
  /// In en, this message translates to:
  /// **'Research dataset'**
  String get parkingSourceResearchDataset;

  /// No description provided for @parkingSourceUnknownReliability.
  ///
  /// In en, this message translates to:
  /// **'Unknown source reliability'**
  String get parkingSourceUnknownReliability;

  /// No description provided for @parkingTruckConfidenceLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get parkingTruckConfidenceLow;

  /// No description provided for @parkingTruckConfidenceMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get parkingTruckConfidenceMedium;

  /// No description provided for @parkingTruckConfidenceHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get parkingTruckConfidenceHigh;

  /// No description provided for @parkingDataSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Data source'**
  String get parkingDataSourceLabel;

  /// No description provided for @parkingTruckParkingConfidenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Truck parking classification confidence'**
  String get parkingTruckParkingConfidenceLabel;

  /// No description provided for @parkingSafeAndSecureLabel.
  ///
  /// In en, this message translates to:
  /// **'Safe and secure truck parking'**
  String get parkingSafeAndSecureLabel;

  /// No description provided for @parkingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get parkingConfirmed;

  /// No description provided for @parkingNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed'**
  String get parkingNotConfirmed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bg',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'ga',
    'hr',
    'hu',
    'it',
    'lt',
    'lv',
    'mt',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sv',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'ga':
      return AppLocalizationsGa();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'it':
      return AppLocalizationsIt();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mt':
      return AppLocalizationsMt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sv':
      return AppLocalizationsSv();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

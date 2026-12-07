// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TruckPark Share';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get languageDescription =>
      'TruckPark Share is available\nin multiple languages.';

  @override
  String get continueButton => 'Continue';

  @override
  String get welcomeTitle => 'TruckPark Share';

  @override
  String get welcomeSubtitle => 'Share your spot. Help the next driver.';

  @override
  String get welcomeDescription =>
      'Real-time truck parking availability\npowered by the driver community.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get joinCommunity => 'Join the Community';

  @override
  String get signInPrompt => 'Already have an account? Sign In';

  @override
  String get communityTitle => 'Helping each other\nmakes parking easier.';

  @override
  String get communityDescription =>
      'Every shared parking space helps another professional driver.\n\nTogether we can reduce stress, save time and make the roads safer.';

  @override
  String get createAccount => 'Create Account';

  @override
  String get createAccountTitle => 'Create your account';

  @override
  String get createAccountSubtitle => 'Join the TruckPark Share community.';

  @override
  String get fullName => 'Full name';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get creatingAccount => 'Creating account...';

  @override
  String get registrationSuccessful => 'Registration successful!';

  @override
  String get registrationFailed => 'Registration failed.';

  @override
  String get enterName => 'Please enter your full name.';

  @override
  String get nameTooShort => 'Name must contain at least 2 characters.';

  @override
  String get enterEmail => 'Please enter your email address.';

  @override
  String get invalidEmail => 'Please enter a valid email address.';

  @override
  String get enterPassword => 'Please enter your password.';

  @override
  String get passwordTooShort => 'Password must contain at least 8 characters.';

  @override
  String get confirmYourPassword => 'Please confirm your password.';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'An account already exists with this email.';

  @override
  String get authErrorInvalidEmail => 'Please enter a valid email address.';

  @override
  String get authErrorWeakPassword => 'Your password is too weak.';

  @override
  String get authErrorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authErrorTooManyRequests =>
      'Too many attempts. Please try again later.';

  @override
  String get authErrorNetworkError =>
      'Network error. Please check your connection.';

  @override
  String get authErrorUnknown => 'Something went wrong. Please try again.';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue with TruckPark Share.';

  @override
  String get signIn => 'Sign In';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get noAccountPrompt => 'Don\'t have an account? Create Account';

  @override
  String get loginSuccessful => 'Signed in successfully.';

  @override
  String get forgotPasswordTitle => 'Reset your password';

  @override
  String get forgotPasswordSubtitle =>
      'Enter your email address and we\'ll send you a password reset link.';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get sendingResetLink => 'Sending...';

  @override
  String get passwordResetEmailSent =>
      'If an account exists for this email, a password reset link has been sent.';

  @override
  String get backToSignIn => 'Back to Sign In';

  @override
  String get homeWelcome => 'Welcome to TruckPark Share';

  @override
  String get homePlaceholderDescription =>
      'You\'re signed in. The driver experience is coming next.';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signingOut => 'Signing out...';

  @override
  String get authErrorEmailNotVerified =>
      'Your email address has not been verified yet.';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String get verifyEmailSubtitle =>
      'We\'ve sent a verification link to your email address.';

  @override
  String get verifyEmailInstructions =>
      'Open the verification email and follow the link. Then return here and check your verification status.';

  @override
  String get sendVerificationEmail => 'Send verification email';

  @override
  String get sendingVerificationEmail => 'Sending...';

  @override
  String get verificationEmailSent =>
      'Verification email sent. Please check your inbox.';

  @override
  String get checkVerification => 'I\'ve verified my email';

  @override
  String get checkingVerification => 'Checking...';

  @override
  String get emailVerifiedSuccessfully =>
      'Your email has been verified successfully.';

  @override
  String get verificationEmailAddress => 'Verification email sent to:';

  @override
  String get verificationCheckFailed =>
      'Your email has not been verified yet. Please check your inbox and try again.';

  @override
  String get navigationMap => 'Map';

  @override
  String get navigationCommunity => 'Community';

  @override
  String get navigationProfile => 'Profile';

  @override
  String get parkingMapTitle => 'Parking Map';

  @override
  String get parkingMapPlaceholder => 'Parking map coming next.';

  @override
  String get driverCommunityTitle => 'Community';

  @override
  String get driverCommunityPlaceholder => 'Driver community coming soon.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profilePlaceholder => 'Driver profile coming soon.';

  @override
  String get profileAccount => 'Account';

  @override
  String get profileName => 'Name';

  @override
  String get profileEmail => 'Email';

  @override
  String get profileEmailStatus => 'Email status';

  @override
  String get profileEmailVerified => 'Verified';

  @override
  String get profileEmailNotVerified => 'Not verified';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileNoName => 'No name provided';

  @override
  String get locationLoading => 'Finding your location...';

  @override
  String get locationServiceDisabledTitle => 'Location services are turned off';

  @override
  String get locationServiceDisabledMessage =>
      'Turn on location services to see your position and nearby truck parking.';

  @override
  String get locationPermissionDeniedTitle => 'Location permission needed';

  @override
  String get locationPermissionDeniedMessage =>
      'Allow location access so TruckPark Share can show your position and nearby parking.';

  @override
  String get locationPermissionPermanentlyDeniedTitle =>
      'Location permission is blocked';

  @override
  String get locationPermissionPermanentlyDeniedMessage =>
      'Location access has been blocked. Open app settings to allow location access.';

  @override
  String get locationErrorTitle => 'Couldn\'t get your location';

  @override
  String get locationErrorMessage =>
      'Something went wrong while finding your location. Please try again.';

  @override
  String get locationAvailableTitle => 'Location found';

  @override
  String get locationAccuracy => 'Accuracy';

  @override
  String locationMeters(String value) {
    return '$value m';
  }

  @override
  String get locationRetry => 'Try Again';

  @override
  String get locationOpenSettings => 'Open Location Settings';

  @override
  String get locationOpenAppSettings => 'Open App Settings';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get close => 'Close';

  @override
  String get addParking => 'Add parking spot';

  @override
  String get mapView => 'Map';

  @override
  String get listView => 'List';

  @override
  String get parkingLoading => 'Loading parking spots...';

  @override
  String get parkingLoadError => 'Parking spots could not be loaded';

  @override
  String get parkingNoSpots => 'No parking spots available';

  @override
  String get parkingName => 'Parking name';

  @override
  String get parkingNameHint => 'Enter parking name';

  @override
  String get parkingType => 'Parking type';

  @override
  String get parkingTotalSpaces => 'Total spaces';

  @override
  String parkingFreeSpaces(int free, int total) {
    return '$free / $total free';
  }

  @override
  String get parkingLocation => 'Location';

  @override
  String get parkingServices => 'Services';

  @override
  String get parkingVerified => 'Verified';

  @override
  String get parkingNavigate => 'Navigate here';

  @override
  String get parkingSessionStart => 'Start parking session';

  @override
  String get parkingSessionActive => 'Parking session active';

  @override
  String get parkingSessionLeavingSoon => 'Leaving soon';

  @override
  String get parkingSessionMarkLeavingSoon => 'I\'m leaving soon';

  @override
  String get parkingSessionClose => 'Close parking session';

  @override
  String get parkingSessionSwitchTitle => 'Start a new parking session?';

  @override
  String get parkingSessionSwitchMessage =>
      'You already have a parking session open. Starting a new one here will close the current session and start a new one at this parking spot.';

  @override
  String get parkingSessionSwitchConfirm => 'Close and start new session';

  @override
  String get parkingEditButton => 'Edit';

  @override
  String get parkingAvailable => 'Available';

  @override
  String get parkingNearlyFull => 'Nearly full';

  @override
  String get parkingFull => 'Full';

  @override
  String get parkingClosed => 'Closed';

  @override
  String get parkingServiceToilets => 'Toilets';

  @override
  String get parkingServiceShowers => 'Showers';

  @override
  String get parkingServiceRestaurant => 'Restaurant';

  @override
  String get parkingServiceFuel => 'Fuel';

  @override
  String get parkingServiceSecurity => 'Security';

  @override
  String get parkingServiceWifi => 'Wi-Fi';

  @override
  String get parkingServiceElectricity => 'Electricity';

  @override
  String get parkingServiceWater => 'Water';

  @override
  String get parkingTypeMotorway => 'Motorway parking';

  @override
  String get parkingTypeServiceArea => 'Service area';

  @override
  String get parkingTypeFuelStation => 'Fuel station';

  @override
  String get parkingTypeLogisticsCenter => 'Logistics center';

  @override
  String get parkingTypeIndustrial => 'Industrial area';

  @override
  String get parkingTypePublicParking => 'Public parking';

  @override
  String get parkingTypePrivateParking => 'Private parking';

  @override
  String get parkingSaving => 'Saving...';

  @override
  String get parkingSaveSuccess => 'Parking spot added successfully.';

  @override
  String get parkingSaveFailed => 'Failed to save parking spot.';

  @override
  String get parkingLocationRequired =>
      'Your current location is required to add a parking spot.';

  @override
  String get parkingFreeSpacesInvalid => 'Invalid number of free spaces.';

  @override
  String get parkingTotalSpacesInvalid => 'Invalid number of parking spaces.';

  @override
  String get parkingFreeSpacesLabel => 'Free spaces';

  @override
  String get editParkingTitle => 'Edit parking';

  @override
  String get parkingUpdateSuccess => 'Parking spot updated successfully.';

  @override
  String get parkingUpdateFailed => 'Failed to update parking spot.';

  @override
  String get parkingFreeSpacesExceedTotal =>
      'Free spaces cannot be greater than total spaces.';

  @override
  String get parkingDeleteTitle => 'Delete parking';

  @override
  String get parkingDeleteConfirmation =>
      'Are you sure you want to delete this parking spot? This action cannot be undone.';

  @override
  String get parkingDeleteFailed => 'Failed to delete parking spot.';

  @override
  String get parkingSaveChanges => 'Save changes';

  @override
  String get parkingDelete => 'Delete parking';

  @override
  String get parkingTitle => 'Parking';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get parkingSessionDurationTitle => 'Set planned parking duration';

  @override
  String get parkingSessionDurationHours => 'Hours';

  @override
  String get parkingSessionDurationMinutes => 'Minutes';

  @override
  String get parkingSessionDurationInvalid =>
      'Enter a duration greater than zero. Minutes must be between 0 and 59.';

  @override
  String get parkingSessionDurationConfirm => 'Apply duration';

  @override
  String get parkingSessionDurationNoPlannedEnd =>
      'I will close parking manually';

  @override
  String get parkingServiceAvailable => 'Available';

  @override
  String get parkingServiceUnavailable => 'Not available';

  @override
  String get parkingServiceUnknown => 'No data';

  @override
  String get parkingVerificationUnverified => 'Not verified';

  @override
  String get parkingVerificationCommunityUpdated => 'Community updated';

  @override
  String get parkingVerificationDriverConfirmed => 'Driver verified on site';

  @override
  String get parkingVerificationOperatorConfirmed => 'Operator confirmed';

  @override
  String get parkingVerificationLegacyVerified => 'Previously verified';

  @override
  String get parkingFacilityParking => 'Parking';

  @override
  String get parkingFacilityFueling => 'Fueling';

  @override
  String get parkingFacilityRestArea => 'Rest area';

  @override
  String get parkingFacilityTruckStopAndRestArea => 'Truck stop / rest area';

  @override
  String get parkingFacilityFuelingAndTruckStop => 'Fueling / truck stop';

  @override
  String get parkingFacilityParkingAndRestArea => 'Parking / rest area';

  @override
  String get parkingSourceOfficialAuthority => 'Official authority';

  @override
  String get parkingSourceParkingOperator => 'Parking operator';

  @override
  String get parkingSourceCommercialDatabase => 'Commercial database';

  @override
  String get parkingSourceCommunity => 'Community source';

  @override
  String get parkingSourceResearchDataset => 'Research dataset';

  @override
  String get parkingSourceUnknownReliability => 'Unknown source reliability';

  @override
  String get parkingTruckConfidenceLow => 'Low';

  @override
  String get parkingTruckConfidenceMedium => 'Medium';

  @override
  String get parkingTruckConfidenceHigh => 'High';

  @override
  String get parkingDataSourceLabel => 'Data source';

  @override
  String get parkingTruckParkingConfidenceLabel =>
      'Truck parking classification confidence';

  @override
  String get parkingSafeAndSecureLabel => 'Safe and secure truck parking';

  @override
  String get parkingConfirmed => 'Confirmed';

  @override
  String get parkingNotConfirmed => 'Not confirmed';
}

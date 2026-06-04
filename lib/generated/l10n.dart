// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `TRY AGAIN`
  String get tryAgain {
    return Intl.message(
      'TRY AGAIN',
      name: 'tryAgain',
      desc: '',
      args: [],
    );
  }

  /// `NEW TEST`
  String get test {
    return Intl.message(
      'NEW TEST',
      name: 'test',
      desc: '',
      args: [],
    );
  }

  /// `INTERNAL SERVER ERROR`
  String get error_internal_server {
    return Intl.message(
      'INTERNAL SERVER ERROR',
      name: 'error_internal_server',
      desc: '',
      args: [],
    );
  }

  /// `BAD REQUEST`
  String get error_BadRequest_Error {
    return Intl.message(
      'BAD REQUEST',
      name: 'error_BadRequest_Error',
      desc: '',
      args: [],
    );
  }

  /// `No result found`
  String get error_NotFound_Error {
    return Intl.message(
      'No result found',
      name: 'error_NotFound_Error',
      desc: '',
      args: [],
    );
  }

  /// `TIME OUT`
  String get error_Timeout_Error {
    return Intl.message(
      'TIME OUT',
      name: 'error_Timeout_Error',
      desc: '',
      args: [],
    );
  }

  /// `AN UNEXPECTED ERROR OCCURRED`
  String get error_general {
    return Intl.message(
      'AN UNEXPECTED ERROR OCCURRED',
      name: 'error_general',
      desc: '',
      args: [],
    );
  }

  /// `UNAUTHORIZED`
  String get error_Unauthorized_Error {
    return Intl.message(
      'UNAUTHORIZED',
      name: 'error_Unauthorized_Error',
      desc: '',
      args: [],
    );
  }

  /// `YOU DO NOT HAVE PRIVILEGE`
  String get error_forbidden_error {
    return Intl.message(
      'YOU DO NOT HAVE PRIVILEGE',
      name: 'error_forbidden_error',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred during the connection`
  String get error_connection {
    return Intl.message(
      'An error occurred during the connection',
      name: 'error_connection',
      desc: '',
      args: [],
    );
  }

  /// `Connection error`
  String get error_connection_lost {
    return Intl.message(
      'Connection error',
      name: 'error_connection_lost',
      desc: '',
      args: [],
    );
  }

  /// `The connection is interrupted`
  String get error_cancel_token {
    return Intl.message(
      'The connection is interrupted',
      name: 'error_cancel_token',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get error_confirm_password {
    return Intl.message(
      'Passwords do not match',
      name: 'error_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Please enter this field`
  String get fillField {
    return Intl.message(
      'Please enter this field',
      name: 'fillField',
      desc: '',
      args: [],
    );
  }

  /// `Should have Upper and Lower case, numbers and special characters`
  String get passValidation {
    return Intl.message(
      'Should have Upper and Lower case, numbers and special characters',
      name: 'passValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get mailValidation {
    return Intl.message(
      'Please enter a valid email',
      name: 'mailValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid mobile phone`
  String get phoneValidation {
    return Intl.message(
      'Please enter a valid mobile phone',
      name: 'phoneValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the password identical`
  String get confirmValidation {
    return Intl.message(
      'Please enter the password identical',
      name: 'confirmValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the address`
  String get AddressValidation {
    return Intl.message(
      'Please enter the address',
      name: 'AddressValidation',
      desc: '',
      args: [],
    );
  }

  /// `Should be more than 8 and less than 30`
  String get nameValidation {
    return Intl.message(
      'Should be more than 8 and less than 30',
      name: 'nameValidation',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection`
  String get error_socket {
    return Intl.message(
      'No internet connection',
      name: 'error_socket',
      desc: '',
      args: [],
    );
  }

  /// `Conflict error`
  String get error_conflict {
    return Intl.message(
      'Conflict error',
      name: 'error_conflict',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get app_cancel {
    return Intl.message(
      'Cancel',
      name: 'app_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get app_confirm {
    return Intl.message(
      'Confirm',
      name: 'app_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get label_logout {
    return Intl.message(
      'Logout',
      name: 'label_logout',
      desc: '',
      args: [],
    );
  }

  /// `Change language`
  String get label_change_language {
    return Intl.message(
      'Change language',
      name: 'label_change_language',
      desc: '',
      args: [],
    );
  }

  /// `Choose language`
  String get label_choose_language {
    return Intl.message(
      'Choose language',
      name: 'label_choose_language',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get label_app_language {
    return Intl.message(
      'Language',
      name: 'label_app_language',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get label_Login {
    return Intl.message(
      'Login',
      name: 'label_Login',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get label_register {
    return Intl.message(
      'Register',
      name: 'label_register',
      desc: '',
      args: [],
    );
  }

  /// `Forget password?`
  String get label_forget_pass {
    return Intl.message(
      'Forget password?',
      name: 'label_forget_pass',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get label_phone {
    return Intl.message(
      'Phone',
      name: 'label_phone',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get label_email {
    return Intl.message(
      'Email',
      name: 'label_email',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get label_password {
    return Intl.message(
      'Password',
      name: 'label_password',
      desc: '',
      args: [],
    );
  }

  /// `Full name`
  String get label_full_name {
    return Intl.message(
      'Full name',
      name: 'label_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Confirm password`
  String get label_confirm_password {
    return Intl.message(
      'Confirm password',
      name: 'label_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get something_went_wrong {
    return Intl.message(
      'Something went wrong',
      name: 'something_went_wrong',
      desc: '',
      args: [],
    );
  }

  /// `Loading…`
  String get loadingText {
    return Intl.message(
      'Loading…',
      name: 'loadingText',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message(
      'Done',
      name: 'done',
      desc: '',
      args: [],
    );
  }

  /// `Add new item`
  String get add_new_item {
    return Intl.message(
      'Add new item',
      name: 'add_new_item',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `Failure Actions`
  String get failureActions {
    return Intl.message(
      'Failure Actions',
      name: 'failureActions',
      desc: '',
      args: [],
    );
  }

  /// `Access denied`
  String get access_denied {
    return Intl.message(
      'Access denied',
      name: 'access_denied',
      desc: '',
      args: [],
    );
  }

  /// `Camera`
  String get camera {
    return Intl.message(
      'Camera',
      name: 'camera',
      desc: '',
      args: [],
    );
  }

  /// `Pick`
  String get pick {
    return Intl.message(
      'Pick',
      name: 'pick',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message(
      'Retry',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `Files size must be less than {MB} MB, {files}`
  String size_more_than_mg_error(Object MB, Object files) {
    return Intl.message(
      'Files size must be less than $MB MB, $files',
      name: 'size_more_than_mg_error',
      desc: '',
      args: [MB, files],
    );
  }

  /// `No internet connection`
  String get no_internet_connection {
    return Intl.message(
      'No internet connection',
      name: 'no_internet_connection',
      desc: '',
      args: [],
    );
  }

  /// `Internet connected`
  String get internet_connected {
    return Intl.message(
      'Internet connected',
      name: 'internet_connected',
      desc: '',
      args: [],
    );
  }

  /// `No Results`
  String get noResults {
    return Intl.message(
      'No Results',
      name: 'noResults',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message(
      'Skip',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Start your journey`
  String get startJourney {
    return Intl.message(
      'Start your journey',
      name: 'startJourney',
      desc: '',
      args: [],
    );
  }

  /// `With automatic and easy execution without attaching any documents.`
  String get autoTrans {
    return Intl.message(
      'With automatic and easy execution without attaching any documents.',
      name: 'autoTrans',
      desc: '',
      args: [],
    );
  }

  /// `100% Sharia-compliant financing and investment.`
  String get share3aCompliant {
    return Intl.message(
      '100% Sharia-compliant financing and investment.',
      name: 'share3aCompliant',
      desc: '',
      args: [],
    );
  }

  /// `Authorized by the Saudi Central Bank under the Regulatory Sandbox`
  String get saudiBank {
    return Intl.message(
      'Authorized by the Saudi Central Bank under the Regulatory Sandbox',
      name: 'saudiBank',
      desc: '',
      args: [],
    );
  }

  /// `Your one-stop destination for financing, saving, and investing.`
  String get yourPlaceToFinance {
    return Intl.message(
      'Your one-stop destination for financing, saving, and investing.',
      name: 'yourPlaceToFinance',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, you can't use the app while using a VPN`
  String get vpnConnection {
    return Intl.message(
      'Sorry, you can\'t use the app while using a VPN',
      name: 'vpnConnection',
      desc: '',
      args: [],
    );
  }

  /// `The app cannot be used on rooted or jailbreak devices, Please install the app on the original phone OS.`
  String get rootDeviceError {
    return Intl.message(
      'The app cannot be used on rooted or jailbreak devices, Please install the app on the original phone OS.',
      name: 'rootDeviceError',
      desc: '',
      args: [],
    );
  }

  /// `No network connection`
  String get internetErrorTitle {
    return Intl.message(
      'No network connection',
      name: 'internetErrorTitle',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection... Connect to the internet and try again.`
  String get internetError {
    return Intl.message(
      'No internet connection... Connect to the internet and try again.',
      name: 'internetError',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message(
      'Update',
      name: 'update',
      desc: '',
      args: [],
    );
  }

  /// `New update available`
  String get newUpdate {
    return Intl.message(
      'New update available',
      name: 'newUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Update the app and enjoy a better and faster experience.`
  String get newUpdateDesc {
    return Intl.message(
      'Update the app and enjoy a better and faster experience.',
      name: 'newUpdateDesc',
      desc: '',
      args: [],
    );
  }

  /// `Start your journey with`
  String get startJourneyWith {
    return Intl.message(
      'Start your journey with',
      name: 'startJourneyWith',
      desc: '',
      args: [],
    );
  }

  /// `Enter the mobile number`
  String get enterPhoneNumber {
    return Intl.message(
      'Enter the mobile number',
      name: 'enterPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `'registered in Absher'`
  String get registeredInAbsher {
    return Intl.message(
      '\'registered in Absher\'',
      name: 'registeredInAbsher',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get start {
    return Intl.message(
      'Start',
      name: 'start',
      desc: '',
      args: [],
    );
  }

  /// `Please enter right Saudi mobile number`
  String get phoneFormatError {
    return Intl.message(
      'Please enter right Saudi mobile number',
      name: 'phoneFormatError',
      desc: '',
      args: [],
    );
  }

  /// `Login as a guest`
  String get enterAsGuest {
    return Intl.message(
      'Login as a guest',
      name: 'enterAsGuest',
      desc: '',
      args: [],
    );
  }

  /// `Enter OTP`
  String get enterOtp {
    return Intl.message(
      'Enter OTP',
      name: 'enterOtp',
      desc: '',
      args: [],
    );
  }

  /// `Sent to the number:`
  String get otpDesc {
    return Intl.message(
      'Sent to the number:',
      name: 'otpDesc',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get resendCode {
    return Intl.message(
      'Resend code',
      name: 'resendCode',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message(
      'Register',
      name: 'register',
      desc: '',
      args: [],
    );
  }

  /// `National ID or Iqama`
  String get nationalId {
    return Intl.message(
      'National ID or Iqama',
      name: 'nationalId',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Source of income`
  String get inComeSource {
    return Intl.message(
      'Source of income',
      name: 'inComeSource',
      desc: '',
      args: [],
    );
  }

  /// `Are you politically exposed?`
  String get political {
    return Intl.message(
      'Are you politically exposed?',
      name: 'political',
      desc: '',
      args: [],
    );
  }

  /// `By clicking confirm, you agree to `
  String get byClickYouAccept {
    return Intl.message(
      'By clicking confirm, you agree to ',
      name: 'byClickYouAccept',
      desc: '',
      args: [],
    );
  }

  /// ` Terms and Conditions and Privacy policy`
  String get termsAndConditions {
    return Intl.message(
      ' Terms and Conditions and Privacy policy',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `All your needs in one place`
  String get splashTagline {
    return Intl.message(
      'All your needs in one place',
      name: 'splashTagline',
      desc: '',
      args: [],
    );
  }

  /// `All Dental Products in One Place`
  String get onboardingSlide1Title {
    return Intl.message(
      'All Dental Products in One Place',
      name: 'onboardingSlide1Title',
      desc: '',
      args: [],
    );
  }

  /// `Browse thousands of products from trusted suppliers with ease`
  String get onboardingSlide1Subtitle {
    return Intl.message(
      'Browse thousands of products from trusted suppliers with ease',
      name: 'onboardingSlide1Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Track Your Order Until It Arrives`
  String get onboardingSlide2Title {
    return Intl.message(
      'Track Your Order Until It Arrives',
      name: 'onboardingSlide2Title',
      desc: '',
      args: [],
    );
  }

  /// `Know your order status in real time from purchase to delivery`
  String get onboardingSlide2Subtitle {
    return Intl.message(
      'Know your order status in real time from purchase to delivery',
      name: 'onboardingSlide2Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Trusted Suppliers and Original Products`
  String get onboardingSlide3Title {
    return Intl.message(
      'Trusted Suppliers and Original Products',
      name: 'onboardingSlide3Title',
      desc: '',
      args: [],
    );
  }

  /// `All sellers are verified so you can shop safely`
  String get onboardingSlide3Subtitle {
    return Intl.message(
      'All sellers are verified so you can shop safely',
      name: 'onboardingSlide3Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get onboardingGetStarted {
    return Intl.message(
      'Get Started',
      name: 'onboardingGetStarted',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Supldent`
  String get roleSelectionTitle {
    return Intl.message(
      'Welcome to Supldent',
      name: 'roleSelectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose your role so we can set up the app for you`
  String get roleSelectionSubtitle {
    return Intl.message(
      'Choose your role so we can set up the app for you',
      name: 'roleSelectionSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `I'm a Buyer`
  String get roleBuyerTitle {
    return Intl.message(
      'I\'m a Buyer',
      name: 'roleBuyerTitle',
      desc: '',
      args: [],
    );
  }

  /// `Dentist, clinic, or student`
  String get roleBuyerSubtitle {
    return Intl.message(
      'Dentist, clinic, or student',
      name: 'roleBuyerSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Browse thousands of products`
  String get roleBuyerFeature1 {
    return Intl.message(
      'Browse thousands of products',
      name: 'roleBuyerFeature1',
      desc: '',
      args: [],
    );
  }

  /// `Order easily and quickly`
  String get roleBuyerFeature2 {
    return Intl.message(
      'Order easily and quickly',
      name: 'roleBuyerFeature2',
      desc: '',
      args: [],
    );
  }

  /// `Best prices guaranteed`
  String get roleBuyerFeature3 {
    return Intl.message(
      'Best prices guaranteed',
      name: 'roleBuyerFeature3',
      desc: '',
      args: [],
    );
  }

  /// `I'm a Seller`
  String get roleSellerTitle {
    return Intl.message(
      'I\'m a Seller',
      name: 'roleSellerTitle',
      desc: '',
      args: [],
    );
  }

  /// `Dental products distributor or supplier`
  String get roleSellerSubtitle {
    return Intl.message(
      'Dental products distributor or supplier',
      name: 'roleSellerSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Reach thousands of customers`
  String get roleSellerFeature1 {
    return Intl.message(
      'Reach thousands of customers',
      name: 'roleSellerFeature1',
      desc: '',
      args: [],
    );
  }

  /// `Dashboard to manage orders`
  String get roleSellerFeature2 {
    return Intl.message(
      'Dashboard to manage orders',
      name: 'roleSellerFeature2',
      desc: '',
      args: [],
    );
  }

  /// `Free listing`
  String get roleSellerFeature3 {
    return Intl.message(
      'Free listing',
      name: 'roleSellerFeature3',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get roleContinue {
    return Intl.message(
      'Continue',
      name: 'roleContinue',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Supldent`
  String get loginWelcomeTitle {
    return Intl.message(
      'Welcome to Supldent',
      name: 'loginWelcomeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to access all dental products in one place`
  String get loginWelcomeSubtitle {
    return Intl.message(
      'Sign in to access all dental products in one place',
      name: 'loginWelcomeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get loginWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'loginWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Apple`
  String get loginWithApple {
    return Intl.message(
      'Continue with Apple',
      name: 'loginWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Continue as Guest`
  String get loginContinueAsGuest {
    return Intl.message(
      'Continue as Guest',
      name: 'loginContinueAsGuest',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get loginOr {
    return Intl.message(
      'or',
      name: 'loginOr',
      desc: '',
      args: [],
    );
  }

  /// `By continuing, you agree to our Terms & Privacy Policy`
  String get loginTerms {
    return Intl.message(
      'By continuing, you agree to our Terms & Privacy Policy',
      name: 'loginTerms',
      desc: '',
      args: [],
    );
  }

  /// `Almost There!`
  String get completeProfileTitle {
    return Intl.message(
      'Almost There!',
      name: 'completeProfileTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tell us about yourself to personalise your experience`
  String get completeProfileBuyerSubtitle {
    return Intl.message(
      'Tell us about yourself to personalise your experience',
      name: 'completeProfileBuyerSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Tell us about your business to get verified faster`
  String get completeProfileSellerSubtitle {
    return Intl.message(
      'Tell us about your business to get verified faster',
      name: 'completeProfileSellerSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get completeProfileFullName {
    return Intl.message(
      'Full Name',
      name: 'completeProfileFullName',
      desc: '',
      args: [],
    );
  }

  /// `Enter your full name`
  String get completeProfileFullNameHint {
    return Intl.message(
      'Enter your full name',
      name: 'completeProfileFullNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get completeProfilePhone {
    return Intl.message(
      'Phone Number',
      name: 'completeProfilePhone',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get completeProfilePhoneHint {
    return Intl.message(
      'Enter your phone number',
      name: 'completeProfilePhoneHint',
      desc: '',
      args: [],
    );
  }

  /// `Specialty`
  String get completeProfileSpecialty {
    return Intl.message(
      'Specialty',
      name: 'completeProfileSpecialty',
      desc: '',
      args: [],
    );
  }

  /// `Dentist`
  String get completeProfileDentist {
    return Intl.message(
      'Dentist',
      name: 'completeProfileDentist',
      desc: '',
      args: [],
    );
  }

  /// `Clinic`
  String get completeProfileClinic {
    return Intl.message(
      'Clinic',
      name: 'completeProfileClinic',
      desc: '',
      args: [],
    );
  }

  /// `Student`
  String get completeProfileStudent {
    return Intl.message(
      'Student',
      name: 'completeProfileStudent',
      desc: '',
      args: [],
    );
  }

  /// `Business / Store Name`
  String get completeProfileBusinessName {
    return Intl.message(
      'Business / Store Name',
      name: 'completeProfileBusinessName',
      desc: '',
      args: [],
    );
  }

  /// `Enter your business or store name`
  String get completeProfileBusinessHint {
    return Intl.message(
      'Enter your business or store name',
      name: 'completeProfileBusinessHint',
      desc: '',
      args: [],
    );
  }

  /// `License / Registration Number`
  String get completeProfileLicense {
    return Intl.message(
      'License / Registration Number',
      name: 'completeProfileLicense',
      desc: '',
      args: [],
    );
  }

  /// `Enter your license or registration number`
  String get completeProfileLicenseHint {
    return Intl.message(
      'Enter your license or registration number',
      name: 'completeProfileLicenseHint',
      desc: '',
      args: [],
    );
  }

  /// `Complete Profile`
  String get completeProfileSubmit {
    return Intl.message(
      'Complete Profile',
      name: 'completeProfileSubmit',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get completeProfileRequired {
    return Intl.message(
      'This field is required',
      name: 'completeProfileRequired',
      desc: '',
      args: [],
    );
  }

  /// `You're All Set! 🎉`
  String get buyerSuccessTitle {
    return Intl.message(
      'You\'re All Set! 🎉',
      name: 'buyerSuccessTitle',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Supldent. Start exploring thousands of verified dental products from trusted suppliers.`
  String get buyerSuccessSubtitle {
    return Intl.message(
      'Welcome to Supldent. Start exploring thousands of verified dental products from trusted suppliers.',
      name: 'buyerSuccessSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Start Shopping`
  String get buyerSuccessAction {
    return Intl.message(
      'Start Shopping',
      name: 'buyerSuccessAction',
      desc: '',
      args: [],
    );
  }

  /// `Request Submitted!`
  String get sellerPendingTitle {
    return Intl.message(
      'Request Submitted!',
      name: 'sellerPendingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your seller account is under review`
  String get sellerPendingSubtitle {
    return Intl.message(
      'Your seller account is under review',
      name: 'sellerPendingSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Our team reviews every seller account to ensure the quality of our marketplace. You'll receive a notification once your account is approved — usually within 1–2 business days.`
  String get sellerPendingInfo {
    return Intl.message(
      'Our team reviews every seller account to ensure the quality of our marketplace. You\'ll receive a notification once your account is approved — usually within 1–2 business days.',
      name: 'sellerPendingInfo',
      desc: '',
      args: [],
    );
  }

  /// `Got It`
  String get sellerPendingAction {
    return Intl.message(
      'Got It',
      name: 'sellerPendingAction',
      desc: '',
      args: [],
    );
  }

  /// `Hello,`
  String get sellerDashboardGreetingPrefix {
    return Intl.message(
      'Hello,',
      name: 'sellerDashboardGreetingPrefix',
      desc: '',
      args: [],
    );
  }

  /// `Here's your store performance summary for today`
  String get sellerDashboardSubtitle {
    return Intl.message(
      'Here\'s your store performance summary for today',
      name: 'sellerDashboardSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Today's Revenue`
  String get sellerDashboardKpiRevenueLabel {
    return Intl.message(
      'Today\'s Revenue',
      name: 'sellerDashboardKpiRevenueLabel',
      desc: '',
      args: [],
    );
  }

  /// `New Orders`
  String get sellerDashboardKpiPendingLabel {
    return Intl.message(
      'New Orders',
      name: 'sellerDashboardKpiPendingLabel',
      desc: '',
      args: [],
    );
  }

  /// `Need Confirmation`
  String get sellerDashboardKpiPendingSubLabel {
    return Intl.message(
      'Need Confirmation',
      name: 'sellerDashboardKpiPendingSubLabel',
      desc: '',
      args: [],
    );
  }

  /// `Total Products`
  String get sellerDashboardKpiProductsLabel {
    return Intl.message(
      'Total Products',
      name: 'sellerDashboardKpiProductsLabel',
      desc: '',
      args: [],
    );
  }

  /// `Drafts`
  String get sellerDashboardKpiDraftsLabel {
    return Intl.message(
      'Drafts',
      name: 'sellerDashboardKpiDraftsLabel',
      desc: '',
      args: [],
    );
  }

  /// `Store Rating`
  String get sellerDashboardKpiRatingLabel {
    return Intl.message(
      'Store Rating',
      name: 'sellerDashboardKpiRatingLabel',
      desc: '',
      args: [],
    );
  }

  /// `from`
  String get sellerDashboardKpiRatingSubLabel {
    return Intl.message(
      'from',
      name: 'sellerDashboardKpiRatingSubLabel',
      desc: '',
      args: [],
    );
  }

  /// `ratings`
  String get sellerDashboardKpiRatingUnit {
    return Intl.message(
      'ratings',
      name: 'sellerDashboardKpiRatingUnit',
      desc: '',
      args: [],
    );
  }

  /// `Orders Needing Confirmation`
  String get sellerDashboardPendingOrdersTitle {
    return Intl.message(
      'Orders Needing Confirmation',
      name: 'sellerDashboardPendingOrdersTitle',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get sellerDashboardViewAll {
    return Intl.message(
      'View All',
      name: 'sellerDashboardViewAll',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get sellerDashboardOrderBadgeNew {
    return Intl.message(
      'New',
      name: 'sellerDashboardOrderBadgeNew',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Order`
  String get sellerDashboardConfirmOrder {
    return Intl.message(
      'Confirm Order',
      name: 'sellerDashboardConfirmOrder',
      desc: '',
      args: [],
    );
  }

  /// `All orders are up to date ✓`
  String get sellerDashboardAllOrdersUpdated {
    return Intl.message(
      'All orders are up to date ✓',
      name: 'sellerDashboardAllOrdersUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Stock Alerts`
  String get sellerDashboardLowStockTitle {
    return Intl.message(
      'Stock Alerts',
      name: 'sellerDashboardLowStockTitle',
      desc: '',
      args: [],
    );
  }

  /// `products running low`
  String get sellerDashboardLowStockWarning {
    return Intl.message(
      'products running low',
      name: 'sellerDashboardLowStockWarning',
      desc: '',
      args: [],
    );
  }

  /// `Manage Stock`
  String get sellerDashboardManageStock {
    return Intl.message(
      'Manage Stock',
      name: 'sellerDashboardManageStock',
      desc: '',
      args: [],
    );
  }

  /// `Sales Performance`
  String get sellerDashboardChartTitle {
    return Intl.message(
      'Sales Performance',
      name: 'sellerDashboardChartTitle',
      desc: '',
      args: [],
    );
  }

  /// `7 Days`
  String get sellerDashboardChartWeek {
    return Intl.message(
      '7 Days',
      name: 'sellerDashboardChartWeek',
      desc: '',
      args: [],
    );
  }

  /// `30 Days`
  String get sellerDashboardChartMonth {
    return Intl.message(
      '30 Days',
      name: 'sellerDashboardChartMonth',
      desc: '',
      args: [],
    );
  }

  /// `90 Days`
  String get sellerDashboardChartQuarter {
    return Intl.message(
      '90 Days',
      name: 'sellerDashboardChartQuarter',
      desc: '',
      args: [],
    );
  }

  /// `Recent Orders`
  String get sellerDashboardRecentOrdersTitle {
    return Intl.message(
      'Recent Orders',
      name: 'sellerDashboardRecentOrdersTitle',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get sellerDashboardNavHome {
    return Intl.message(
      'Home',
      name: 'sellerDashboardNavHome',
      desc: '',
      args: [],
    );
  }

  /// `My Products`
  String get sellerDashboardNavProducts {
    return Intl.message(
      'My Products',
      name: 'sellerDashboardNavProducts',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get sellerDashboardNavOrders {
    return Intl.message(
      'Orders',
      name: 'sellerDashboardNavOrders',
      desc: '',
      args: [],
    );
  }

  /// `My Account`
  String get sellerDashboardNavProfile {
    return Intl.message(
      'My Account',
      name: 'sellerDashboardNavProfile',
      desc: '',
      args: [],
    );
  }

  /// `Your account is under review — you can add products now`
  String get sellerDashboardPendingBanner {
    return Intl.message(
      'Your account is under review — you can add products now',
      name: 'sellerDashboardPendingBanner',
      desc: '',
      args: [],
    );
  }

  /// `Start adding your first products`
  String get sellerDashboardStartAdding {
    return Intl.message(
      'Start adding your first products',
      name: 'sellerDashboardStartAdding',
      desc: '',
      args: [],
    );
  }

  /// `EGP`
  String get sellerDashboardCurrencySuffix {
    return Intl.message(
      'EGP',
      name: 'sellerDashboardCurrencySuffix',
      desc: '',
      args: [],
    );
  }

  /// `vs yesterday`
  String get sellerDashboardVsYesterday {
    return Intl.message(
      'vs yesterday',
      name: 'sellerDashboardVsYesterday',
      desc: '',
      args: [],
    );
  }

  /// `items`
  String get sellerDashboardItemsLabel {
    return Intl.message(
      'items',
      name: 'sellerDashboardItemsLabel',
      desc: '',
      args: [],
    );
  }

  /// `Order confirmed successfully`
  String get sellerDashboardOrderConfirmedMsg {
    return Intl.message(
      'Order confirmed successfully',
      name: 'sellerDashboardOrderConfirmedMsg',
      desc: '',
      args: [],
    );
  }

  /// `Not enough data`
  String get sellerDashboardNoChartData {
    return Intl.message(
      'Not enough data',
      name: 'sellerDashboardNoChartData',
      desc: '',
      args: [],
    );
  }

  /// `Dismiss`
  String get sellerDashboardDismissBanner {
    return Intl.message(
      'Dismiss',
      name: 'sellerDashboardDismissBanner',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}

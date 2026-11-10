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
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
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
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `OK`
  String get common_ok {
    return Intl.message('OK', name: 'common_ok', desc: '', args: []);
  }

  /// `Cancel`
  String get common_cancel {
    return Intl.message('Cancel', name: 'common_cancel', desc: '', args: []);
  }

  /// `Yes`
  String get common_yes {
    return Intl.message('Yes', name: 'common_yes', desc: '', args: []);
  }

  /// `No`
  String get common_no {
    return Intl.message('No', name: 'common_no', desc: '', args: []);
  }

  /// `Success`
  String get common_success {
    return Intl.message('Success', name: 'common_success', desc: '', args: []);
  }

  /// `Error`
  String get common_error {
    return Intl.message('Error', name: 'common_error', desc: '', args: []);
  }

  /// `Next`
  String get common_next {
    return Intl.message('Next', name: 'common_next', desc: '', args: []);
  }

  /// `Confirm`
  String get common_confirm {
    return Intl.message('Confirm', name: 'common_confirm', desc: '', args: []);
  }

  /// `Something went wrong. Please restart the app.`
  String get common_somethingWentWrong {
    return Intl.message(
      'Something went wrong. Please restart the app.',
      name: 'common_somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get errorHandler_success {
    return Intl.message(
      'Success',
      name: 'errorHandler_success',
      desc: '',
      args: [],
    );
  }

  /// `Bad request. Try again later.`
  String get errorHandler_badRequest {
    return Intl.message(
      'Bad request. Try again later.',
      name: 'errorHandler_badRequest',
      desc: '',
      args: [],
    );
  }

  /// `Success with no content.`
  String get errorHandler_noContent {
    return Intl.message(
      'Success with no content.',
      name: 'errorHandler_noContent',
      desc: '',
      args: [],
    );
  }

  /// `Choose an option to continue.`
  String get errorHandler_multipleChoices {
    return Intl.message(
      'Choose an option to continue.',
      name: 'errorHandler_multipleChoices',
      desc: '',
      args: [],
    );
  }

  /// `This URL is no longer available.`
  String get errorHandler_movedPermanently {
    return Intl.message(
      'This URL is no longer available.',
      name: 'errorHandler_movedPermanently',
      desc: '',
      args: [],
    );
  }

  /// `Forbidden request. Try again later.`
  String get errorHandler_forbidden {
    return Intl.message(
      'Forbidden request. Try again later.',
      name: 'errorHandler_forbidden',
      desc: '',
      args: [],
    );
  }

  /// `User unauthorized. Try again later.`
  String get errorHandler_unauthorized {
    return Intl.message(
      'User unauthorized. Try again later.',
      name: 'errorHandler_unauthorized',
      desc: '',
      args: [],
    );
  }

  /// `Payment required.`
  String get errorHandler_paymentRequired {
    return Intl.message(
      'Payment required.',
      name: 'errorHandler_paymentRequired',
      desc: '',
      args: [],
    );
  }

  /// `Unprocessable data. Check and try again.`
  String get errorHandler_unprocessableContent {
    return Intl.message(
      'Unprocessable data. Check and try again.',
      name: 'errorHandler_unprocessableContent',
      desc: '',
      args: [],
    );
  }

  /// `Invalid data. Please try again.`
  String get errorHandler_badGateway {
    return Intl.message(
      'Invalid data. Please try again.',
      name: 'errorHandler_badGateway',
      desc: '',
      args: [],
    );
  }

  /// `Server is under maintenance.`
  String get errorHandler_serviceUnavailable {
    return Intl.message(
      'Server is under maintenance.',
      name: 'errorHandler_serviceUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `URL not found. Try again later.`
  String get errorHandler_notFound {
    return Intl.message(
      'URL not found. Try again later.',
      name: 'errorHandler_notFound',
      desc: '',
      args: [],
    );
  }

  /// `Conflict found. Try again later.`
  String get errorHandler_conflict {
    return Intl.message(
      'Conflict found. Try again later.',
      name: 'errorHandler_conflict',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again later.`
  String get errorHandler_internalServerError {
    return Intl.message(
      'Something went wrong. Please try again later.',
      name: 'errorHandler_internalServerError',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again later.`
  String get errorHandler_genericError {
    return Intl.message(
      'Something went wrong. Please try again later.',
      name: 'errorHandler_genericError',
      desc: '',
      args: [],
    );
  }

  /// `Request timed out. Try again later.`
  String get errorHandler_timeout {
    return Intl.message(
      'Request timed out. Try again later.',
      name: 'errorHandler_timeout',
      desc: '',
      args: [],
    );
  }

  /// `Cache error. Try again later.`
  String get errorHandler_cacheError {
    return Intl.message(
      'Cache error. Try again later.',
      name: 'errorHandler_cacheError',
      desc: '',
      args: [],
    );
  }

  /// `Please check your internet connection.`
  String get errorHandler_noInternet {
    return Intl.message(
      'Please check your internet connection.',
      name: 'errorHandler_noInternet',
      desc: '',
      args: [],
    );
  }

  /// `Unsupported. Please try again later.`
  String get errorHandler_methodNotAllowed {
    return Intl.message(
      'Unsupported. Please try again later.',
      name: 'errorHandler_methodNotAllowed',
      desc: '',
      args: [],
    );
  }

  /// `Permanent redirect. Method and body will not change.`
  String get errorHandler_permanentRedirect {
    return Intl.message(
      'Permanent redirect. Method and body will not change.',
      name: 'errorHandler_permanentRedirect',
      desc: '',
      args: [],
    );
  }

  /// `Too many requests. Please try again later.`
  String get errorHandler_tooManyRequests {
    return Intl.message(
      'Too many requests. Please try again later.',
      name: 'errorHandler_tooManyRequests',
      desc: '',
      args: [],
    );
  }

  /// `Access denied due to legal reasons.`
  String get errorHandler_unavailableForLegalReasons {
    return Intl.message(
      'Access denied due to legal reasons.',
      name: 'errorHandler_unavailableForLegalReasons',
      desc: '',
      args: [],
    );
  }

  /// `An unknown error occurred.`
  String get errorHandler_unknownError {
    return Intl.message(
      'An unknown error occurred.',
      name: 'errorHandler_unknownError',
      desc: '',
      args: [],
    );
  }

  /// `Connection to the server failed.`
  String get errorHandler_connectionError {
    return Intl.message(
      'Connection to the server failed.',
      name: 'errorHandler_connectionError',
      desc: '',
      args: [],
    );
  }

  /// `Request to the server was cancelled.`
  String get errorHandler_requestCancelled {
    return Intl.message(
      'Request to the server was cancelled.',
      name: 'errorHandler_requestCancelled',
      desc: '',
      args: [],
    );
  }

  /// `Connection timeout with the server.`
  String get errorHandler_connectionTimeout {
    return Intl.message(
      'Connection timeout with the server.',
      name: 'errorHandler_connectionTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Receive timeout in connection with the server.`
  String get errorHandler_receiveTimeout {
    return Intl.message(
      'Receive timeout in connection with the server.',
      name: 'errorHandler_receiveTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Send timeout in connection with the server.`
  String get errorHandler_sendTimeout {
    return Intl.message(
      'Send timeout in connection with the server.',
      name: 'errorHandler_sendTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong.`
  String get errorHandler_somethingWentWrong {
    return Intl.message(
      'Something went wrong.',
      name: 'errorHandler_somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred!`
  String get errorWidgets_errorOccurred {
    return Intl.message(
      'An error occurred!',
      name: 'errorWidgets_errorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Error Summary`
  String get errorWidgets_errorSummary {
    return Intl.message(
      'Error Summary',
      name: 'errorWidgets_errorSummary',
      desc: '',
      args: [],
    );
  }

  /// `Error Context`
  String get errorWidgets_errorContext {
    return Intl.message(
      'Error Context',
      name: 'errorWidgets_errorContext',
      desc: '',
      args: [],
    );
  }

  /// `Exception`
  String get errorWidgets_exception {
    return Intl.message(
      'Exception',
      name: 'errorWidgets_exception',
      desc: '',
      args: [],
    );
  }

  /// `Error Code`
  String get errorWidgets_errorCode {
    return Intl.message(
      'Error Code',
      name: 'errorWidgets_errorCode',
      desc: '',
      args: [],
    );
  }

  /// `No Internet Connection`
  String get noInternetWidget_noInternetConnection {
    return Intl.message(
      'No Internet Connection',
      name: 'noInternetWidget_noInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `Something is wrong with your connection. Please try again later.`
  String get noInternetWidget_checkConnection {
    return Intl.message(
      'Something is wrong with your connection. Please try again later.',
      name: 'noInternetWidget_checkConnection',
      desc: '',
      args: [],
    );
  }

  /// `Error: {errCode}`
  String general_error(int errCode) {
    return Intl.message(
      'Error: $errCode',
      name: 'general_error',
      desc: '',
      args: [errCode],
    );
  }

  /// `No image available`
  String get general_noImageAvailable {
    return Intl.message(
      'No image available',
      name: 'general_noImageAvailable',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0 {just now} =1 {1 second ago} other {{count} seconds ago}}`
  String timeAgo_second(num count) {
    return Intl.plural(
      count,
      zero: 'just now',
      one: '1 second ago',
      other: '$count seconds ago',
      name: 'timeAgo_second',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 minute ago} other {{count} minutes ago}}`
  String timeAgo_minute(num count) {
    return Intl.plural(
      count,
      one: '1 minute ago',
      other: '$count minutes ago',
      name: 'timeAgo_minute',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 hour ago} other {{count} hours ago}}`
  String timeAgo_hour(num count) {
    return Intl.plural(
      count,
      one: '1 hour ago',
      other: '$count hours ago',
      name: 'timeAgo_hour',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 day ago} other {{count} days ago}}`
  String timeAgo_day(num count) {
    return Intl.plural(
      count,
      one: '1 day ago',
      other: '$count days ago',
      name: 'timeAgo_day',
      desc: '',
      args: [count],
    );
  }

  /// `Update Required`
  String get update_required {
    return Intl.message(
      'Update Required',
      name: 'update_required',
      desc: '',
      args: [],
    );
  }

  /// `Update Available`
  String get update_available {
    return Intl.message(
      'Update Available',
      name: 'update_available',
      desc: '',
      args: [],
    );
  }

  /// `A new version of the app is required to continue using it. Please update.`
  String get update_requiredBody {
    return Intl.message(
      'A new version of the app is required to continue using it. Please update.',
      name: 'update_requiredBody',
      desc: '',
      args: [],
    );
  }

  /// `A new version is available. Update now for new features.`
  String get update_availableBody {
    return Intl.message(
      'A new version is available. Update now for new features.',
      name: 'update_availableBody',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Browse your favorite products easily and quickly from your mobile!`
  String get onboardingTitle1 {
    return Intl.message(
      'Browse your favorite products easily and quickly from your mobile!',
      name: 'onboardingTitle1',
      desc: '',
      args: [],
    );
  }

  /// `Order at the click of a button and track your delivery status in real time`
  String get onboardingTitle2 {
    return Intl.message(
      'Order at the click of a button and track your delivery status in real time',
      name: 'onboardingTitle2',
      desc: '',
      args: [],
    );
  }

  /// `Take advantage of daily deals and exclusive discounts for you!`
  String get onboardingTitle3 {
    return Intl.message(
      'Take advantage of daily deals and exclusive discounts for you!',
      name: 'onboardingTitle3',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Don't have an account? <a>Register</a>`
  String get dontHaveAnAccountAregistera {
    return Intl.message(
      'Don\'t have an account? <a>Register</a>',
      name: 'dontHaveAnAccountAregistera',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Remember Me`
  String get rememberMe {
    return Intl.message('Remember Me', name: 'rememberMe', desc: '', args: []);
  }

  /// `Forget Pass`
  String get forgetPass {
    return Intl.message('Forget Pass', name: 'forgetPass', desc: '', args: []);
  }

  /// `Please enter your email`
  String get pleaseEnterYourEmail {
    return Intl.message(
      'Please enter your email',
      name: 'pleaseEnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get pleaseEnterAValidEmail {
    return Intl.message(
      'Please enter a valid email',
      name: 'pleaseEnterAValidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get pleaseEnterYourPassword {
    return Intl.message(
      'Please enter your password',
      name: 'pleaseEnterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Create new account`
  String get createNewAccount {
    return Intl.message(
      'Create new account',
      name: 'createNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `First Name`
  String get firstName {
    return Intl.message('First Name', name: 'firstName', desc: '', args: []);
  }

  /// `Last Name`
  String get lastName {
    return Intl.message('Last Name', name: 'lastName', desc: '', args: []);
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Password Confirmation`
  String get passwordConfirmation {
    return Intl.message(
      'Password Confirmation',
      name: 'passwordConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `By creating an account, you agree to all of our <a>Terms & Conditions</a> and <b>Privacy policies</b>`
  String get agreeToTermsAndPolicies {
    return Intl.message(
      'By creating an account, you agree to all of our <a>Terms & Conditions</a> and <b>Privacy policies</b>',
      name: 'agreeToTermsAndPolicies',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your first name`
  String get pleaseEnterYourFirstName {
    return Intl.message(
      'Please enter your first name',
      name: 'pleaseEnterYourFirstName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your last name`
  String get pleaseEnterYourLastName {
    return Intl.message(
      'Please enter your last name',
      name: 'pleaseEnterYourLastName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your phone number`
  String get pleaseEnterYourPhoneNumber {
    return Intl.message(
      'Please enter your phone number',
      name: 'pleaseEnterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get pleaseEnterAValidPhoneNumber {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'pleaseEnterAValidPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Your password must be at least 8 characters`
  String get yourPasswordMustBeAtLeast8Characters {
    return Intl.message(
      'Your password must be at least 8 characters',
      name: 'yourPasswordMustBeAtLeast8Characters',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get pleaseConfirmYourPassword {
    return Intl.message(
      'Please confirm your password',
      name: 'pleaseConfirmYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords doesn't match`
  String get passwordsDoesntMatch {
    return Intl.message(
      'Passwords doesn\'t match',
      name: 'passwordsDoesntMatch',
      desc: '',
      args: [],
    );
  }

  /// `Warning`
  String get warning {
    return Intl.message('Warning', name: 'warning', desc: '', args: []);
  }

  /// `Please accept the terms and conditions`
  String get pleaseAcceptTheTermsAndConditions {
    return Intl.message(
      'Please accept the terms and conditions',
      name: 'pleaseAcceptTheTermsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get fullName {
    return Intl.message('Full Name', name: 'fullName', desc: '', args: []);
  }

  /// `Sur Name`
  String get surName {
    return Intl.message('Sur Name', name: 'surName', desc: '', args: []);
  }

  /// `Male`
  String get male {
    return Intl.message('Male', name: 'male', desc: '', args: []);
  }

  /// `Female`
  String get female {
    return Intl.message('Female', name: 'female', desc: '', args: []);
  }

  /// `By creating an account, you agree to our <a>Terms & Conditions</a> and <b>Privacy Policy</b>`
  String get byCreatingAnAccountYouAgreeToOurTermsConditions {
    return Intl.message(
      'By creating an account, you agree to our <a>Terms & Conditions</a> and <b>Privacy Policy</b>',
      name: 'byCreatingAnAccountYouAgreeToOurTermsConditions',
      desc: '',
      args: [],
    );
  }

  /// `Verify Account`
  String get verifyAccount {
    return Intl.message(
      'Verify Account',
      name: 'verifyAccount',
      desc: '',
      args: [],
    );
  }

  /// `Enter Confirmation Code`
  String get enterConfirmationCode {
    return Intl.message(
      'Enter Confirmation Code',
      name: 'enterConfirmationCode',
      desc: '',
      args: [],
    );
  }

  /// `OTP sent to {email}`
  String otpSent(String email) {
    return Intl.message(
      'OTP sent to $email',
      name: 'otpSent',
      desc: '',
      args: [email],
    );
  }

  /// `Resend OTP`
  String get resendOtp {
    return Intl.message('Resend OTP', name: 'resendOtp', desc: '', args: []);
  }

  /// `Are you sure you want to close the app?`
  String get areYouSureYouWantToCloseTheApp {
    return Intl.message(
      'Are you sure you want to close the app?',
      name: 'areYouSureYouWantToCloseTheApp',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Set a new password`
  String get setANewPassword {
    return Intl.message(
      'Set a new password',
      name: 'setANewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email address`
  String get pleaseEnterYourEmailAddress {
    return Intl.message(
      'Please enter your email address',
      name: 'pleaseEnterYourEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email address`
  String get pleaseEnterAValidEmailAddress {
    return Intl.message(
      'Please enter a valid email address',
      name: 'pleaseEnterAValidEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? <a>Login</a>`
  String get alreadyHaveAnAccountLogin {
    return Intl.message(
      'Already have an account? <a>Login</a>',
      name: 'alreadyHaveAnAccountLogin',
      desc: '',
      args: [],
    );
  }

  /// `Add to cart`
  String get addToCart {
    return Intl.message('Add to cart', name: 'addToCart', desc: '', args: []);
  }

  /// `About Product <a>({product})</a>`
  String aboutProduct(Object product) {
    return Intl.message(
      'About Product <a>($product)</a>',
      name: 'aboutProduct',
      desc: '',
      args: [product],
    );
  }

  /// `Advantages`
  String get advantages {
    return Intl.message('Advantages', name: 'advantages', desc: '', args: []);
  }

  /// `Product Details <a>({product})</a>`
  String productDetails(Object product) {
    return Intl.message(
      'Product Details <a>($product)</a>',
      name: 'productDetails',
      desc: '',
      args: [product],
    );
  }

  /// `Wholesale price`
  String get wholesalePrice {
    return Intl.message(
      'Wholesale price',
      name: 'wholesalePrice',
      desc: '',
      args: [],
    );
  }

  /// `Retail price`
  String get retailPrice {
    return Intl.message(
      'Retail price',
      name: 'retailPrice',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get home {
    return Intl.message('Services', name: 'home', desc: '', args: []);
  }

  /// `Cart`
  String get cart {
    return Intl.message('Cart', name: 'cart', desc: '', args: []);
  }

  /// `Account`
  String get account {
    return Intl.message('Account', name: 'account', desc: '', args: []);
  }

  /// `Step 2`
  String get step2 {
    return Intl.message('Step 2', name: 'step2', desc: '', args: []);
  }

  /// `Finalize Payment`
  String get finalizePayment {
    return Intl.message(
      'Finalize Payment',
      name: 'finalizePayment',
      desc: '',
      args: [],
    );
  }

  /// `Payment Details`
  String get paymentDetails {
    return Intl.message(
      'Payment Details',
      name: 'paymentDetails',
      desc: '',
      args: [],
    );
  }

  /// `The two parties meet to deliver the product`
  String get theTwoPartiesMeetToDeliverTheProduct {
    return Intl.message(
      'The two parties meet to deliver the product',
      name: 'theTwoPartiesMeetToDeliverTheProduct',
      desc: '',
      args: [],
    );
  }

  /// `Cash on Delivery`
  String get cashOnDelivery {
    return Intl.message(
      'Cash on Delivery',
      name: 'cashOnDelivery',
      desc: '',
      args: [],
    );
  }

  /// `I agree to the <a>Terms & Conditions</a>`
  String get iAgreeToTheTermsConditions {
    return Intl.message(
      'I agree to the <a>Terms & Conditions</a>',
      name: 'iAgreeToTheTermsConditions',
      desc: '',
      args: [],
    );
  }

  /// `Step 3`
  String get step3 {
    return Intl.message('Step 3', name: 'step3', desc: '', args: []);
  }

  /// `Review Order`
  String get reviewOrder {
    return Intl.message(
      'Review Order',
      name: 'reviewOrder',
      desc: '',
      args: [],
    );
  }

  /// `About Supplier`
  String get aboutSupplier {
    return Intl.message(
      'About Supplier',
      name: 'aboutSupplier',
      desc: '',
      args: [],
    );
  }

  /// `Buyer information`
  String get buyerInformation {
    return Intl.message(
      'Buyer information',
      name: 'buyerInformation',
      desc: '',
      args: [],
    );
  }

  /// `Total Cost`
  String get totalCost {
    return Intl.message('Total Cost', name: 'totalCost', desc: '', args: []);
  }

  /// `Grand Total`
  String get grandTotal {
    return Intl.message('Grand Total', name: 'grandTotal', desc: '', args: []);
  }

  /// `Sub Total`
  String get subtotal {
    return Intl.message('Sub Total', name: 'subtotal', desc: '', args: []);
  }

  /// `Service Fee`
  String get serviceFee {
    return Intl.message('Service Fee', name: 'serviceFee', desc: '', args: []);
  }

  /// `Total (VAT)`
  String get totalVat {
    return Intl.message('Total (VAT)', name: 'totalVat', desc: '', args: []);
  }

  /// `How was your experience with us?`
  String get howWasYourExperienceWithUs {
    return Intl.message(
      'How was your experience with us?',
      name: 'howWasYourExperienceWithUs',
      desc: '',
      args: [],
    );
  }

  /// `Good`
  String get good {
    return Intl.message('Good', name: 'good', desc: '', args: []);
  }

  /// `Very Good`
  String get veryGood {
    return Intl.message('Very Good', name: 'veryGood', desc: '', args: []);
  }

  /// `Excellent`
  String get excellent {
    return Intl.message('Excellent', name: 'excellent', desc: '', args: []);
  }

  /// `Bad`
  String get bad {
    return Intl.message('Bad', name: 'bad', desc: '', args: []);
  }

  /// `Feedback`
  String get feedback {
    return Intl.message('Feedback', name: 'feedback', desc: '', args: []);
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Report a problem`
  String get reportAProblem {
    return Intl.message(
      'Report a problem',
      name: 'reportAProblem',
      desc: '',
      args: [],
    );
  }

  /// `Return to home`
  String get returnToHome {
    return Intl.message(
      'Return to home',
      name: 'returnToHome',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for your time`
  String get thankYouForYourTime {
    return Intl.message(
      'Thank you for your time',
      name: 'thankYouForYourTime',
      desc: '',
      args: [],
    );
  }

  /// `Write your problem`
  String get writeYourProblem {
    return Intl.message(
      'Write your problem',
      name: 'writeYourProblem',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Checkout`
  String get checkout {
    return Intl.message('Checkout', name: 'checkout', desc: '', args: []);
  }

  /// `An amount of SAR {amount} will be charged to verify your card. The amount will be refunded immediately`
  String amountWillBeCharged(num amount) {
    return Intl.message(
      'An amount of SAR $amount will be charged to verify your card. The amount will be refunded immediately',
      name: 'amountWillBeCharged',
      desc: '',
      args: [amount],
    );
  }

  /// `We have bags, each one labeled with ironing + ironing and washing + dry cleaning.`
  String get weHaveBagsEachOneLabeledWithIroningIroningAnd {
    return Intl.message(
      'We have bags, each one labeled with ironing + ironing and washing + dry cleaning.',
      name: 'weHaveBagsEachOneLabeledWithIroningIroningAnd',
      desc: '',
      args: [],
    );
  }

  /// `Request and specify the type of washing for each bag`
  String get requestAndSpecifyTheTypeOfWashingForEachBag {
    return Intl.message(
      'Request and specify the type of washing for each bag',
      name: 'requestAndSpecifyTheTypeOfWashingForEachBag',
      desc: '',
      args: [],
    );
  }

  /// `Wash and iron`
  String get washAndIron {
    return Intl.message(
      'Wash and iron',
      name: 'washAndIron',
      desc: '',
      args: [],
    );
  }

  /// `Iron`
  String get iron {
    return Intl.message('Iron', name: 'iron', desc: '', args: []);
  }

  /// `Dry clean`
  String get dryClean {
    return Intl.message('Dry clean', name: 'dryClean', desc: '', args: []);
  }

  /// `Hang it on the door, we take it, prepare it, wash it and send you the bill.`
  String get hangItOnTheDoorWeTakeItPrepareIt {
    return Intl.message(
      'Hang it on the door, we take it, prepare it, wash it and send you the bill.',
      name: 'hangItOnTheDoorWeTakeItPrepareIt',
      desc: '',
      args: [],
    );
  }

  /// `We deliver it and hang it on your door without you being at home`
  String get weDeliverItAndHangItOnYourDoorWithout {
    return Intl.message(
      'We deliver it and hang it on your door without you being at home',
      name: 'weDeliverItAndHangItOnYourDoorWithout',
      desc: '',
      args: [],
    );
  }

  /// `Why the smart Reclean laundry bag?`
  String get whyTheSmartRecleanLaundryBag {
    return Intl.message(
      'Why the smart Reclean laundry bag?',
      name: 'whyTheSmartRecleanLaundryBag',
      desc: '',
      args: [],
    );
  }

  /// `Hang it up and don't meet the representative. You don't need to be at home.`
  String get hangItUpAndDontMeetTheRepresentativeYouDont {
    return Intl.message(
      'Hang it up and don\'t meet the representative. You don\'t need to be at home.',
      name: 'hangItUpAndDontMeetTheRepresentativeYouDont',
      desc: '',
      args: [],
    );
  }

  /// `Clothes are not considered for you`
  String get clothesAreNotConsideredForYou {
    return Intl.message(
      'Clothes are not considered for you',
      name: 'clothesAreNotConsideredForYou',
      desc: '',
      args: [],
    );
  }

  /// `How does it work?`
  String get howDoesItWork {
    return Intl.message(
      'How does it work?',
      name: 'howDoesItWork',
      desc: '',
      args: [],
    );
  }

  /// `laundry/clothes/blankets`
  String get laundryClothesBlankets {
    return Intl.message(
      'laundry/clothes/blankets',
      name: 'laundryClothesBlankets',
      desc: '',
      args: [],
    );
  }

  /// `loyalty points`
  String get loyaltyPoints {
    return Intl.message(
      'loyalty points',
      name: 'loyaltyPoints',
      desc: '',
      args: [],
    );
  }

  /// `Redeem points`
  String get redeemPoints {
    return Intl.message(
      'Redeem points',
      name: 'redeemPoints',
      desc: '',
      args: [],
    );
  }

  /// `Service`
  String get service {
    return Intl.message('Service', name: 'service', desc: '', args: []);
  }

  /// `Order status`
  String get orderStatus {
    return Intl.message(
      'Order status',
      name: 'orderStatus',
      desc: '',
      args: [],
    );
  }

  /// `No orders yet`
  String get noOrdersYet {
    return Intl.message(
      'No orders yet',
      name: 'noOrdersYet',
      desc: '',
      args: [],
    );
  }

  /// `order number`
  String get orderNumber {
    return Intl.message(
      'order number',
      name: 'orderNumber',
      desc: '',
      args: [],
    );
  }

  /// `The representative is on his way to receive your order.`
  String get theRepresentativeIsOnHisWayToReceiveYourOrder {
    return Intl.message(
      'The representative is on his way to receive your order.',
      name: 'theRepresentativeIsOnHisWayToReceiveYourOrder',
      desc: '',
      args: [],
    );
  }

  /// `Prepare your order and it will be received at the pre-specified time.`
  String get prepareYourOrderAndItWillBeReceivedAtThe {
    return Intl.message(
      'Prepare your order and it will be received at the pre-specified time.',
      name: 'prepareYourOrderAndItWillBeReceivedAtThe',
      desc: '',
      args: [],
    );
  }

  /// `Track order`
  String get trackOrder {
    return Intl.message('Track order', name: 'trackOrder', desc: '', args: []);
  }

  /// `Orders`
  String get orders {
    return Intl.message('Orders', name: 'orders', desc: '', args: []);
  }

  /// `The representative is on the way to pick up the order`
  String get representativeIsOnTheWay {
    return Intl.message(
      'The representative is on the way to pick up the order',
      name: 'representativeIsOnTheWay',
      desc: '',
      args: [],
    );
  }

  /// `Prepare your order and it will be delivered on time`
  String get prepareYourOrder {
    return Intl.message(
      'Prepare your order and it will be delivered on time',
      name: 'prepareYourOrder',
      desc: '',
      args: [],
    );
  }

  /// `You can pay now`
  String get youCanPayNow {
    return Intl.message(
      'You can pay now',
      name: 'youCanPayNow',
      desc: '',
      args: [],
    );
  }

  /// `Your order is on its way to the laundry and the tepidarium will be dispatched soon`
  String get yourOrderIsOnItsWay {
    return Intl.message(
      'Your order is on its way to the laundry and the tepidarium will be dispatched soon',
      name: 'yourOrderIsOnItsWay',
      desc: '',
      args: [],
    );
  }

  /// `Your laundry has been started, please pay your bill now to prepare your order for delivery`
  String get yourLaundryHasBeenStarted {
    return Intl.message(
      'Your laundry has been started, please pay your bill now to prepare your order for delivery',
      name: 'yourLaundryHasBeenStarted',
      desc: '',
      args: [],
    );
  }

  /// `Your order is ready for delivery`
  String get yourOrderIsReadyForDelivery {
    return Intl.message(
      'Your order is ready for delivery',
      name: 'yourOrderIsReadyForDelivery',
      desc: '',
      args: [],
    );
  }

  /// `The order was delivered by the captain`
  String get theOrderWasDeliveredByTheCaptain {
    return Intl.message(
      'The order was delivered by the captain',
      name: 'theOrderWasDeliveredByTheCaptain',
      desc: '',
      args: [],
    );
  }

  /// `View your receipt`
  String get viewYourReceipt {
    return Intl.message(
      'View your receipt',
      name: 'viewYourReceipt',
      desc: '',
      args: [],
    );
  }

  /// `You can cancel the order before the captain exits and receives the garment bag`
  String get youCanCancelTheOrder {
    return Intl.message(
      'You can cancel the order before the captain exits and receives the garment bag',
      name: 'youCanCancelTheOrder',
      desc: '',
      args: [],
    );
  }

  /// `Additional notes`
  String get additionalNotes {
    return Intl.message(
      'Additional notes',
      name: 'additionalNotes',
      desc: '',
      args: [],
    );
  }

  /// `Laundry extras`
  String get laundryExtras {
    return Intl.message(
      'Laundry extras',
      name: 'laundryExtras',
      desc: '',
      args: [],
    );
  }

  /// `Additional detergents`
  String get additionalDetergents {
    return Intl.message(
      'Additional detergents',
      name: 'additionalDetergents',
      desc: '',
      args: [],
    );
  }

  /// `Fabric softener`
  String get fabricSoftener {
    return Intl.message(
      'Fabric softener',
      name: 'fabricSoftener',
      desc: '',
      args: [],
    );
  }

  /// `Aromatic scent`
  String get aromaticScent {
    return Intl.message(
      'Aromatic scent',
      name: 'aromaticScent',
      desc: '',
      args: [],
    );
  }

  /// `If this option is activated, the laundry will use fabric softener if required`
  String get ifThisOptionIsActivated {
    return Intl.message(
      'If this option is activated, the laundry will use fabric softener if required',
      name: 'ifThisOptionIsActivated',
      desc: '',
      args: [],
    );
  }

  /// `Type of ironing Ghutra/Shamagh`
  String get typeOfIroning {
    return Intl.message(
      'Type of ironing Ghutra/Shamagh',
      name: 'typeOfIroning',
      desc: '',
      args: [],
    );
  }

  /// `Without`
  String get without {
    return Intl.message('Without', name: 'without', desc: '', args: []);
  }

  /// `With Marzam`
  String get withMarzam {
    return Intl.message('With Marzam', name: 'withMarzam', desc: '', args: []);
  }

  /// `Rectangular`
  String get rectangular {
    return Intl.message('Rectangular', name: 'rectangular', desc: '', args: []);
  }

  /// `Squared`
  String get squared {
    return Intl.message('Squared', name: 'squared', desc: '', args: []);
  }

  /// `Starch level`
  String get starchLevel {
    return Intl.message(
      'Starch level',
      name: 'starchLevel',
      desc: '',
      args: [],
    );
  }

  /// `Little`
  String get little {
    return Intl.message('Little', name: 'little', desc: '', args: []);
  }

  /// `Medium`
  String get medium {
    return Intl.message('Medium', name: 'medium', desc: '', args: []);
  }

  /// `High`
  String get high {
    return Intl.message('High', name: 'high', desc: '', args: []);
  }

  /// `Clothing arrangement mechanism`
  String get clothingArrangementMechanism {
    return Intl.message(
      'Clothing arrangement mechanism',
      name: 'clothingArrangementMechanism',
      desc: '',
      args: [],
    );
  }

  /// `Folded`
  String get folded {
    return Intl.message('Folded', name: 'folded', desc: '', args: []);
  }

  /// `Hanged`
  String get hanged {
    return Intl.message('Hanged', name: 'hanged', desc: '', args: []);
  }

  /// `Order Schedule`
  String get orderSchedule {
    return Intl.message(
      'Order Schedule',
      name: 'orderSchedule',
      desc: '',
      args: [],
    );
  }

  /// `Your location`
  String get yourLocation {
    return Intl.message(
      'Your location',
      name: 'yourLocation',
      desc: '',
      args: [],
    );
  }

  /// `Price Menu`
  String get priceMenu {
    return Intl.message('Price Menu', name: 'priceMenu', desc: '', args: []);
  }

  /// `Select a pickup time`
  String get selectAPickupTime {
    return Intl.message(
      'Select a pickup time',
      name: 'selectAPickupTime',
      desc: '',
      args: [],
    );
  }

  /// `Select a delivery time`
  String get selectADeliveryTime {
    return Intl.message(
      'Select a delivery time',
      name: 'selectADeliveryTime',
      desc: '',
      args: [],
    );
  }

  /// `Reclean Smart Bag`
  String get recleanSmartBag {
    return Intl.message(
      'Reclean Smart Bag',
      name: 'recleanSmartBag',
      desc: '',
      args: [],
    );
  }

  /// `Add the Recklin Smart Bag to your order, enjoy contactless delivery, get a very convenient laundry service with no hassle, no contact with the delivery person and no need to be in your apartment at the time of pickup and delivery.`
  String get recleanSmartBagContent {
    return Intl.message(
      'Add the Recklin Smart Bag to your order, enjoy contactless delivery, get a very convenient laundry service with no hassle, no contact with the delivery person and no need to be in your apartment at the time of pickup and delivery.',
      name: 'recleanSmartBagContent',
      desc: '',
      args: [],
    );
  }

  /// `Add Reclean Smart Bag to my order`
  String get addRecleanSmartBagToMyOrder {
    return Intl.message(
      'Add Reclean Smart Bag to my order',
      name: 'addRecleanSmartBagToMyOrder',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to keep ordering?`
  String get areYouSureYouWantToKeepOrdering {
    return Intl.message(
      'Are you sure you want to keep ordering?',
      name: 'areYouSureYouWantToKeepOrdering',
      desc: '',
      args: [],
    );
  }

  /// `By clicking Continue, you agree to <a>Terms of Use and Policy</a>`
  String get byClickingContinueYouAgreeToAtermsOfUseAnd {
    return Intl.message(
      'By clicking Continue, you agree to <a>Terms of Use and Policy</a>',
      name: 'byClickingContinueYouAgreeToAtermsOfUseAnd',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Order`
  String get confirmOrder {
    return Intl.message(
      'Confirm Order',
      name: 'confirmOrder',
      desc: '',
      args: [],
    );
  }

  /// `Order Summary`
  String get orderSummary {
    return Intl.message(
      'Order Summary',
      name: 'orderSummary',
      desc: '',
      args: [],
    );
  }

  /// `Tax ID: {id}`
  String taxId(num id) {
    return Intl.message('Tax ID: $id', name: 'taxId', desc: '', args: [id]);
  }

  /// `Laundry and Ironing`
  String get laundryAndIroning {
    return Intl.message(
      'Laundry and Ironing',
      name: 'laundryAndIroning',
      desc: '',
      args: [],
    );
  }

  /// `Ironing`
  String get ironing {
    return Intl.message('Ironing', name: 'ironing', desc: '', args: []);
  }

  /// `Dry Cleaning`
  String get dryCleaning {
    return Intl.message(
      'Dry Cleaning',
      name: 'dryCleaning',
      desc: '',
      args: [],
    );
  }

  /// `Order value`
  String get orderValue {
    return Intl.message('Order value', name: 'orderValue', desc: '', args: []);
  }

  /// `Delivery fee`
  String get deliveryFee {
    return Intl.message(
      'Delivery fee',
      name: 'deliveryFee',
      desc: '',
      args: [],
    );
  }

  /// `VAT(15%)`
  String get vat15 {
    return Intl.message('VAT(15%)', name: 'vat15', desc: '', args: []);
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `No gifts available`
  String get noGiftsAvailable {
    return Intl.message(
      'No gifts available',
      name: 'noGiftsAvailable',
      desc: '',
      args: [],
    );
  }

  /// `{amount} Riyal`
  String riyal(num amount) {
    return Intl.message(
      '$amount Riyal',
      name: 'riyal',
      desc: '',
      args: [amount],
    );
  }

  /// `No loyalty points available`
  String get noLoyaltyPointsAvailable {
    return Intl.message(
      'No loyalty points available',
      name: 'noLoyaltyPointsAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Offer code`
  String get offerCode {
    return Intl.message('Offer code', name: 'offerCode', desc: '', args: []);
  }

  /// `Send`
  String get send {
    return Intl.message('Send', name: 'send', desc: '', args: []);
  }

  /// `Pay`
  String get pay {
    return Intl.message('Pay', name: 'pay', desc: '', args: []);
  }

  /// `Invoice No #{invoiceNo}`
  String invoiceNo(num invoiceNo) {
    return Intl.message(
      'Invoice No #$invoiceNo',
      name: 'invoiceNo',
      desc: '',
      args: [invoiceNo],
    );
  }

  /// `Payed Invoice`
  String get payedInvoice {
    return Intl.message(
      'Payed Invoice',
      name: 'payedInvoice',
      desc: '',
      args: [],
    );
  }

  /// `Download Invoice`
  String get downloadInvoice {
    return Intl.message(
      'Download Invoice',
      name: 'downloadInvoice',
      desc: '',
      args: [],
    );
  }

  /// `Payment`
  String get payment {
    return Intl.message('Payment', name: 'payment', desc: '', args: []);
  }

  /// `Balance`
  String get balance {
    return Intl.message('Balance', name: 'balance', desc: '', args: []);
  }

  /// `Payment Methods`
  String get paymentMethods {
    return Intl.message(
      'Payment Methods',
      name: 'paymentMethods',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get or {
    return Intl.message('or', name: 'or', desc: '', args: []);
  }

  /// `Nearby Washers`
  String get nearbyWashers {
    return Intl.message(
      'Nearby Washers',
      name: 'nearbyWashers',
      desc: '',
      args: [],
    );
  }

  /// `Located`
  String get located {
    return Intl.message('Located', name: 'located', desc: '', args: []);
  }

  /// `Our Services`
  String get ourServices {
    return Intl.message(
      'Our Services',
      name: 'ourServices',
      desc: '',
      args: [],
    );
  }

  /// `Activate the automatic payment feature from the balance`
  String get automaticPayment {
    return Intl.message(
      'Activate the automatic payment feature from the balance',
      name: 'automaticPayment',
      desc: '',
      args: [],
    );
  }

  /// `Balance amount`
  String get balanceAmount {
    return Intl.message(
      'Balance amount',
      name: 'balanceAmount',
      desc: '',
      args: [],
    );
  }

  /// `Enter the shipping balance amount`
  String get enterTheShippingBalanceAmount {
    return Intl.message(
      'Enter the shipping balance amount',
      name: 'enterTheShippingBalanceAmount',
      desc: '',
      args: [],
    );
  }

  /// `charge your balance`
  String get chargeYourBalance {
    return Intl.message(
      'charge your balance',
      name: 'chargeYourBalance',
      desc: '',
      args: [],
    );
  }

  /// `Use code`
  String get useCode {
    return Intl.message('Use code', name: 'useCode', desc: '', args: []);
  }

  /// `Win`
  String get win {
    return Intl.message('Win', name: 'win', desc: '', args: []);
  }

  /// `Points`
  String get points {
    return Intl.message('Points', name: 'points', desc: '', args: []);
  }

  /// `Wallet`
  String get wallet {
    return Intl.message('Wallet', name: 'wallet', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Previous Orders`
  String get previousOrders {
    return Intl.message(
      'Previous Orders',
      name: 'previousOrders',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Register with application`
  String get register_with_application {
    return Intl.message(
      'Register with application',
      name: 'register_with_application',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get pleaseEnterYourName {
    return Intl.message(
      'Please enter your name',
      name: 'pleaseEnterYourName',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `I agree to the`
  String get iAgreeToThe {
    return Intl.message(
      'I agree to the',
      name: 'iAgreeToThe',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your mobile number to receive activation code`
  String get pleaseEnterYourMobileNumberToReceiveActivationCode {
    return Intl.message(
      'Please enter your mobile number to receive activation code',
      name: 'pleaseEnterYourMobileNumberToReceiveActivationCode',
      desc: '',
      args: [],
    );
  }

  /// `Send activation code`
  String get sendActivationCode {
    return Intl.message(
      'Send activation code',
      name: 'sendActivationCode',
      desc: '',
      args: [],
    );
  }

  /// `Discount 23%`
  String get discount23 {
    return Intl.message('Discount 23%', name: 'discount23', desc: '', args: []);
  }

  /// `Limited Time Offer`
  String get limitedTimeOffer {
    return Intl.message(
      'Limited Time Offer',
      name: 'limitedTimeOffer',
      desc: '',
      args: [],
    );
  }

  /// `Exchange points`
  String get exchangePoints {
    return Intl.message(
      'Exchange points',
      name: 'exchangePoints',
      desc: '',
      args: [],
    );
  }

  /// `You have {points} points`
  String youHavePoints(int points) {
    return Intl.message(
      'You have $points points',
      name: 'youHavePoints',
      desc: '',
      args: [points],
    );
  }

  /// `Online Order`
  String get onlineOrder {
    return Intl.message(
      'Online Order',
      name: 'onlineOrder',
      desc: '',
      args: [],
    );
  }

  /// `{date} Hr`
  String hour(Object date) {
    return Intl.message('$date Hr', name: 'hour', desc: '', args: [date]);
  }

  /// `don't have an account`
  String get noAccount {
    return Intl.message(
      'don\'t have an account',
      name: 'noAccount',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get signIn {
    return Intl.message('Login', name: 'signIn', desc: '', args: []);
  }

  /// `Resend again?`
  String get resendAgain {
    return Intl.message(
      'Resend again?',
      name: 'resendAgain',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive the code? Contact us now.`
  String get didNotReceiveTheCode {
    return Intl.message(
      'Didn\'t receive the code? Contact us now.',
      name: 'didNotReceiveTheCode',
      desc: '',
      args: [],
    );
  }

  /// `{meter} meter`
  String meter(Object meter) {
    return Intl.message('$meter meter', name: 'meter', desc: '', args: [meter]);
  }

  /// `1-Service`
  String get service1 {
    return Intl.message('1-Service', name: 'service1', desc: '', args: []);
  }

  /// `2-Service`
  String get service2 {
    return Intl.message('2-Service', name: 'service2', desc: '', args: []);
  }

  /// `3-Service`
  String get service3 {
    return Intl.message('3-Service', name: 'service3', desc: '', args: []);
  }

  /// `Request Schedule`
  String get requestSchedule {
    return Intl.message(
      'Request Schedule',
      name: 'requestSchedule',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to continue ordering?`
  String get areYouSureYouWantToContinueOrdering {
    return Intl.message(
      'Are you sure you want to continue ordering?',
      name: 'areYouSureYouWantToContinueOrdering',
      desc: '',
      args: [],
    );
  }

  /// `on pressing continue, you agree to`
  String get onPressingContinueYouAgree {
    return Intl.message(
      'on pressing continue, you agree to',
      name: 'onPressingContinueYouAgree',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions`
  String get termsAndConditions {
    return Intl.message(
      'Terms and Conditions',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `If this option is enabled, the laundry will use fabric softener if required.`
  String get ifThisOptionIsEnabledTheLaundryWillUseFabricSoftenerIfRequired {
    return Intl.message(
      'If this option is enabled, the laundry will use fabric softener if required.',
      name: 'ifThisOptionIsEnabledTheLaundryWillUseFabricSoftenerIfRequired',
      desc: '',
      args: [],
    );
  }

  /// `If the option is activated, the laundry will use the aromatic scent if required.`
  String get ifTheOptionIsActivatedTheLaundryWillUseTheAromaticScentIfRequired {
    return Intl.message(
      'If the option is activated, the laundry will use the aromatic scent if required.',
      name: 'ifTheOptionIsActivatedTheLaundryWillUseTheAromaticScentIfRequired',
      desc: '',
      args: [],
    );
  }

  /// `Quantity Count`
  String get quantityCount {
    return Intl.message(
      'Quantity Count',
      name: 'quantityCount',
      desc: '',
      args: [],
    );
  }

  /// `Order No {orderNumber}`
  String order_number(Object orderNumber) {
    return Intl.message(
      'Order No $orderNumber',
      name: 'order_number',
      desc: '',
      args: [orderNumber],
    );
  }

  /// `Your order will be delivered at the specified time`
  String get yourOrderWillBeDeliveredAtTheSpecifiedTime {
    return Intl.message(
      'Your order will be delivered at the specified time',
      name: 'yourOrderWillBeDeliveredAtTheSpecifiedTime',
      desc: '',
      args: [],
    );
  }

  /// `You have received your order`
  String get youHaveReceivedYourOrder {
    return Intl.message(
      'You have received your order',
      name: 'youHaveReceivedYourOrder',
      desc: '',
      args: [],
    );
  }

  /// `You can cancel the order before the end and receive the captain's bag of clothes`
  String get youCanCancelTheOrderAtAnyTime {
    return Intl.message(
      'You can cancel the order before the end and receive the captain\'s bag of clothes',
      name: 'youCanCancelTheOrderAtAnyTime',
      desc: '',
      args: [],
    );
  }

  /// `Pay Invoice`
  String get payInvoice {
    return Intl.message('Pay Invoice', name: 'payInvoice', desc: '', args: []);
  }

  /// `Show your invoice`
  String get showYourInvoice {
    return Intl.message(
      'Show your invoice',
      name: 'showYourInvoice',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `Packages`
  String get packages {
    return Intl.message('Packages', name: 'packages', desc: '', args: []);
  }

  /// `History`
  String get history {
    return Intl.message('History', name: 'history', desc: '', args: []);
  }

  /// `Date`
  String get date {
    return Intl.message('Date', name: 'date', desc: '', args: []);
  }

  /// `Riyal`
  String get rial {
    return Intl.message('Riyal', name: 'rial', desc: '', args: []);
  }

  /// `08:00 AM - 10:00 AM`
  String get eightAMToTenAM {
    return Intl.message(
      '08:00 AM - 10:00 AM',
      name: 'eightAMToTenAM',
      desc: '',
      args: [],
    );
  }

  /// `10:00 AM - 12:00 PM`
  String get tenAMToTwelvePM {
    return Intl.message(
      '10:00 AM - 12:00 PM',
      name: 'tenAMToTwelvePM',
      desc: '',
      args: [],
    );
  }

  /// `12:00 PM - 02:00 PM`
  String get twelvePMToTwoPM {
    return Intl.message(
      '12:00 PM - 02:00 PM',
      name: 'twelvePMToTwoPM',
      desc: '',
      args: [],
    );
  }

  /// `02:00 PM - 04:00 PM`
  String get twoPMToFourPM {
    return Intl.message(
      '02:00 PM - 04:00 PM',
      name: 'twoPMToFourPM',
      desc: '',
      args: [],
    );
  }

  /// `04:00 PM - 06:00 PM`
  String get fourPMToSixPM {
    return Intl.message(
      '04:00 PM - 06:00 PM',
      name: 'fourPMToSixPM',
      desc: '',
      args: [],
    );
  }

  /// `06:00 PM - 08:00 PM`
  String get sixPMToEightPM {
    return Intl.message(
      '06:00 PM - 08:00 PM',
      name: 'sixPMToEightPM',
      desc: '',
      args: [],
    );
  }

  /// `08:00 PM - 10:00 PM`
  String get eightPMToTenPM {
    return Intl.message(
      '08:00 PM - 10:00 PM',
      name: 'eightPMToTenPM',
      desc: '',
      args: [],
    );
  }

  /// `10:00 PM - 12:00 AM`
  String get tenPMToTwelveAM {
    return Intl.message(
      '10:00 PM - 12:00 AM',
      name: 'tenPMToTwelveAM',
      desc: '',
      args: [],
    );
  }

  /// `12:00 AM - 02:00 AM`
  String get twelveAMToTwoAM {
    return Intl.message(
      '12:00 AM - 02:00 AM',
      name: 'twelveAMToTwoAM',
      desc: '',
      args: [],
    );
  }

  /// `02:00 AM - 04:00 AM`
  String get twoAMToFourAM {
    return Intl.message(
      '02:00 AM - 04:00 AM',
      name: 'twoAMToFourAM',
      desc: '',
      args: [],
    );
  }

  /// `04:00 AM - 06:00 AM`
  String get fourAMToSixAM {
    return Intl.message(
      '04:00 AM - 06:00 AM',
      name: 'fourAMToSixAM',
      desc: '',
      args: [],
    );
  }

  /// `06:00 AM - 08:00 AM`
  String get sixAMToEightAM {
    return Intl.message(
      '06:00 AM - 08:00 AM',
      name: 'sixAMToEightAM',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `To my order`
  String get toMyOrder {
    return Intl.message('To my order', name: 'toMyOrder', desc: '', args: []);
  }

  /// `Minimum order price`
  String get minimumOrderPrice {
    return Intl.message(
      'Minimum order price',
      name: 'minimumOrderPrice',
      desc: '',
      args: [],
    );
  }

  /// `Please select the wash type`
  String get pleaseSelectTheWashType {
    return Intl.message(
      'Please select the wash type',
      name: 'pleaseSelectTheWashType',
      desc: '',
      args: [],
    );
  }

  /// `Order cancelled`
  String get order_cancelled {
    return Intl.message(
      'Order cancelled',
      name: 'order_cancelled',
      desc: '',
      args: [],
    );
  }

  /// `vat ({vat})`
  String vat(Object vat) {
    return Intl.message('vat ($vat)', name: 'vat', desc: '', args: [vat]);
  }

  /// `Total before discount`
  String get totalBeforeDiscount {
    return Intl.message(
      'Total before discount',
      name: 'totalBeforeDiscount',
      desc: '',
      args: [],
    );
  }

  /// `Total after discount`
  String get totalAfterDiscount {
    return Intl.message(
      'Total after discount',
      name: 'totalAfterDiscount',
      desc: '',
      args: [],
    );
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Current orders`
  String get currentOrders {
    return Intl.message(
      'Current orders',
      name: 'currentOrders',
      desc: '',
      args: [],
    );
  }

  /// `Delivery date`
  String get deliveryDate {
    return Intl.message(
      'Delivery date',
      name: 'deliveryDate',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `No notifications`
  String get noNotifications {
    return Intl.message(
      'No notifications',
      name: 'noNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Taskora - Ragwa`
  String get app_name {
    return Intl.message(
      'Taskora - Ragwa',
      name: 'app_name',
      desc: '',
      args: [],
    );
  }

  /// `Fixed Price Services`
  String get fixed_price_services {
    return Intl.message(
      'Fixed Price Services',
      name: 'fixed_price_services',
      desc: '',
      args: [],
    );
  }

  /// `Enter your mobile number to receive activation code`
  String get enter_mobile {
    return Intl.message(
      'Enter your mobile number to receive activation code',
      name: 'enter_mobile',
      desc: '',
      args: [],
    );
  }

  /// `Enter OTP Code`
  String get enter_otp {
    return Intl.message(
      'Enter OTP Code',
      name: 'enter_otp',
      desc: '',
      args: [],
    );
  }

  /// `OTP code sent to`
  String get otp_sent_to {
    return Intl.message(
      'OTP code sent to',
      name: 'otp_sent_to',
      desc: '',
      args: [],
    );
  }

  /// `Resend?`
  String get resend {
    return Intl.message('Resend?', name: 'resend', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Taskora services`
  String get services_taskora {
    return Intl.message(
      'Taskora services',
      name: 'services_taskora',
      desc: '',
      args: [],
    );
  }

  /// `We've gathered all the services your home needs`
  String get services_subtitle {
    return Intl.message(
      'We\'ve gathered all the services your home needs',
      name: 'services_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Plumbing`
  String get categories_plumbing {
    return Intl.message(
      'Plumbing',
      name: 'categories_plumbing',
      desc: '',
      args: [],
    );
  }

  /// `Swimming Pool`
  String get categories_swimming_pool {
    return Intl.message(
      'Swimming Pool',
      name: 'categories_swimming_pool',
      desc: '',
      args: [],
    );
  }

  /// `Carpentry`
  String get categories_carpentry {
    return Intl.message(
      'Carpentry',
      name: 'categories_carpentry',
      desc: '',
      args: [],
    );
  }

  /// `Installation`
  String get categories_installation {
    return Intl.message(
      'Installation',
      name: 'categories_installation',
      desc: '',
      args: [],
    );
  }

  /// `Home Appliances`
  String get categories_home_appliances {
    return Intl.message(
      'Home Appliances',
      name: 'categories_home_appliances',
      desc: '',
      args: [],
    );
  }

  /// `Security`
  String get categories_security {
    return Intl.message(
      'Security',
      name: 'categories_security',
      desc: '',
      args: [],
    );
  }

  /// `Tiling`
  String get categories_tiling {
    return Intl.message(
      'Tiling',
      name: 'categories_tiling',
      desc: '',
      args: [],
    );
  }

  /// `Cleaning`
  String get categories_cleaning {
    return Intl.message(
      'Cleaning',
      name: 'categories_cleaning',
      desc: '',
      args: [],
    );
  }

  /// `Laundry`
  String get categories_laundry {
    return Intl.message(
      'Laundry',
      name: 'categories_laundry',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get tabs_home {
    return Intl.message('Home', name: 'tabs_home', desc: '', args: []);
  }

  /// `Orders`
  String get tabs_orders {
    return Intl.message('Orders', name: 'tabs_orders', desc: '', args: []);
  }

  /// `Offers`
  String get tabs_offers {
    return Intl.message('Offers', name: 'tabs_offers', desc: '', args: []);
  }

  /// `Store`
  String get tabs_store {
    return Intl.message('Store', name: 'tabs_store', desc: '', args: []);
  }

  /// `Settings`
  String get tabs_settings {
    return Intl.message('Settings', name: 'tabs_settings', desc: '', args: []);
  }

  /// `Select Service`
  String get select_service {
    return Intl.message(
      'Select Service',
      name: 'select_service',
      desc: '',
      args: [],
    );
  }

  /// `Personal Information`
  String get personal_info {
    return Intl.message(
      'Personal Information',
      name: 'personal_info',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get account_settings {
    return Intl.message(
      'Account Settings',
      name: 'account_settings',
      desc: '',
      args: [],
    );
  }

  /// `Auctions`
  String get auctions {
    return Intl.message('Auctions', name: 'auctions', desc: '', args: []);
  }

  /// `Technical Support`
  String get technical_support {
    return Intl.message(
      'Technical Support',
      name: 'technical_support',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacy_policy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Use`
  String get terms_of_use {
    return Intl.message(
      'Terms of Use',
      name: 'terms_of_use',
      desc: '',
      args: [],
    );
  }

  /// `About App`
  String get about_app {
    return Intl.message('About App', name: 'about_app', desc: '', args: []);
  }

  /// `Book Service`
  String get book_service {
    return Intl.message(
      'Book Service',
      name: 'book_service',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get payment_method {
    return Intl.message(
      'Payment Method',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Bank Details`
  String get bank_details {
    return Intl.message(
      'Bank Details',
      name: 'bank_details',
      desc: '',
      args: [],
    );
  }

  /// `Card Number`
  String get card_number {
    return Intl.message('Card Number', name: 'card_number', desc: '', args: []);
  }

  /// `CVV`
  String get cvv {
    return Intl.message('CVV', name: 'cvv', desc: '', args: []);
  }

  /// `Expiry Card Date`
  String get expiry_date {
    return Intl.message(
      'Expiry Card Date',
      name: 'expiry_date',
      desc: '',
      args: [],
    );
  }

  /// `Coupon Code`
  String get coupon_code {
    return Intl.message('Coupon Code', name: 'coupon_code', desc: '', args: []);
  }

  /// `Schedule Order`
  String get schedule_order {
    return Intl.message(
      'Schedule Order',
      name: 'schedule_order',
      desc: '',
      args: [],
    );
  }

  /// `Select Location`
  String get select_location {
    return Intl.message(
      'Select Location',
      name: 'select_location',
      desc: '',
      args: [],
    );
  }

  /// `Review Data`
  String get review_data {
    return Intl.message('Review Data', name: 'review_data', desc: '', args: []);
  }

  /// `Full Name`
  String get full_name {
    return Intl.message('Full Name', name: 'full_name', desc: '', args: []);
  }

  /// `Service Fee`
  String get service_fee {
    return Intl.message('Service Fee', name: 'service_fee', desc: '', args: []);
  }

  /// `Total (incl. VAT)`
  String get total_vat {
    return Intl.message(
      'Total (incl. VAT)',
      name: 'total_vat',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Confirm Order`
  String get confirm_order {
    return Intl.message(
      'Confirm Order',
      name: 'confirm_order',
      desc: '',
      args: [],
    );
  }

  /// `Track Order`
  String get track_order {
    return Intl.message('Track Order', name: 'track_order', desc: '', args: []);
  }

  /// `Order Details`
  String get order_details {
    return Intl.message(
      'Order Details',
      name: 'order_details',
      desc: '',
      args: [],
    );
  }

  /// `Searching for Technician`
  String get searching_technician {
    return Intl.message(
      'Searching for Technician',
      name: 'searching_technician',
      desc: '',
      args: [],
    );
  }

  /// `Technician on the way`
  String get technician_on_way {
    return Intl.message(
      'Technician on the way',
      name: 'technician_on_way',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for price confirmation`
  String get waiting_for_price {
    return Intl.message(
      'Waiting for price confirmation',
      name: 'waiting_for_price',
      desc: '',
      args: [],
    );
  }

  /// `Service Completed Successfully`
  String get service_completed {
    return Intl.message(
      'Service Completed Successfully',
      name: 'service_completed',
      desc: '',
      args: [],
    );
  }

  /// `Rate Service`
  String get rate_service {
    return Intl.message(
      'Rate Service',
      name: 'rate_service',
      desc: '',
      args: [],
    );
  }

  /// `Service Quality`
  String get service_quality {
    return Intl.message(
      'Service Quality',
      name: 'service_quality',
      desc: '',
      args: [],
    );
  }

  /// `Punctuality`
  String get punctuality {
    return Intl.message('Punctuality', name: 'punctuality', desc: '', args: []);
  }

  /// `Ease of Use & Communication`
  String get ease_of_use {
    return Intl.message(
      'Ease of Use & Communication',
      name: 'ease_of_use',
      desc: '',
      args: [],
    );
  }

  /// `Price vs Quality`
  String get price_vs_quality {
    return Intl.message(
      'Price vs Quality',
      name: 'price_vs_quality',
      desc: '',
      args: [],
    );
  }

  /// `Overall App Experience`
  String get app_experience {
    return Intl.message(
      'Overall App Experience',
      name: 'app_experience',
      desc: '',
      args: [],
    );
  }

  /// `Comment`
  String get comment {
    return Intl.message('Comment', name: 'comment', desc: '', args: []);
  }

  /// `Thank you for your time`
  String get thanks_for_time {
    return Intl.message(
      'Thank you for your time',
      name: 'thanks_for_time',
      desc: '',
      args: [],
    );
  }

  /// `"Taskora Provider" is a comprehensive app that connects you with a wide range of professional home and technical service providers, all with ease and convenience. Whether you need a plumber, an appliance technician, an electronics expert, or any other service, the app offers a flexible and secure way to book the right service at your preferred time. Ragha Provider aims to simplify your daily life with its user-friendly interface, transparent provider ratings, and real-time order status updates.`
  String get about_app_description {
    return Intl.message(
      '"Taskora Provider" is a comprehensive app that connects you with a wide range of professional home and technical service providers, all with ease and convenience. Whether you need a plumber, an appliance technician, an electronics expert, or any other service, the app offers a flexible and secure way to book the right service at your preferred time. Ragha Provider aims to simplify your daily life with its user-friendly interface, transparent provider ratings, and real-time order status updates.',
      name: 'about_app_description',
      desc: '',
      args: [],
    );
  }

  /// `At Taskura Provider, we respect your privacy and are committed to protecting your personal data. We only collect the information necessary to provide and improve our service, such as your name, phone number, and location. Your information will not be shared with any third parties outside of the service provision context, and it is stored using advanced security systems. By using the application, you agree to this privacy policy, and we will notify you of any future changes to this policy.`
  String get privacy_policy_description {
    return Intl.message(
      'At Taskura Provider, we respect your privacy and are committed to protecting your personal data. We only collect the information necessary to provide and improve our service, such as your name, phone number, and location. Your information will not be shared with any third parties outside of the service provision context, and it is stored using advanced security systems. By using the application, you agree to this privacy policy, and we will notify you of any future changes to this policy.',
      name: 'privacy_policy_description',
      desc: '',
      args: [],
    );
  }

  /// `+966 55 768 6624`
  String get technical_support_contact {
    return Intl.message(
      '+966 55 768 6624',
      name: 'technical_support_contact',
      desc: '',
      args: [],
    );
  }

  /// `Riyadh - Al Malaz - 12845 - Salahuddin Road`
  String get technical_support_address {
    return Intl.message(
      'Riyadh - Al Malaz - 12845 - Salahuddin Road',
      name: 'technical_support_address',
      desc: '',
      args: [],
    );
  }

  /// `Leave your message`
  String get send_message {
    return Intl.message(
      'Leave your message',
      name: 'send_message',
      desc: '',
      args: [],
    );
  }

  /// `Mobile`
  String get mobile {
    return Intl.message('Mobile', name: 'mobile', desc: '', args: []);
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Subject`
  String get subject {
    return Intl.message('Subject', name: 'subject', desc: '', args: []);
  }

  /// `Add Advertisement`
  String get add_ad {
    return Intl.message(
      'Add Advertisement',
      name: 'add_ad',
      desc: '',
      args: [],
    );
  }

  /// `Ad Title`
  String get ad_title {
    return Intl.message('Ad Title', name: 'ad_title', desc: '', args: []);
  }

  /// `Ad Description`
  String get ad_description {
    return Intl.message(
      'Ad Description',
      name: 'ad_description',
      desc: '',
      args: [],
    );
  }

  /// `Condition`
  String get condition {
    return Intl.message('Condition', name: 'condition', desc: '', args: []);
  }

  /// `New`
  String get newItem {
    return Intl.message('New', name: 'newItem', desc: '', args: []);
  }

  /// `Used`
  String get used {
    return Intl.message('Used', name: 'used', desc: '', args: []);
  }

  /// `Publish`
  String get publish {
    return Intl.message('Publish', name: 'publish', desc: '', args: []);
  }

  /// `Auction Details`
  String get auction_details {
    return Intl.message(
      'Auction Details',
      name: 'auction_details',
      desc: '',
      args: [],
    );
  }

  /// `Start Price`
  String get start_price {
    return Intl.message('Start Price', name: 'start_price', desc: '', args: []);
  }

  /// `Minimum Bid Increment`
  String get bid_increment {
    return Intl.message(
      'Minimum Bid Increment',
      name: 'bid_increment',
      desc: '',
      args: [],
    );
  }

  /// `Reserve Price`
  String get reserve_price {
    return Intl.message(
      'Reserve Price',
      name: 'reserve_price',
      desc: '',
      args: [],
    );
  }

  /// `Auction Duration`
  String get auction_duration {
    return Intl.message(
      'Auction Duration',
      name: 'auction_duration',
      desc: '',
      args: [],
    );
  }

  /// `Active Auctions`
  String get active_auctions {
    return Intl.message(
      'Active Auctions',
      name: 'active_auctions',
      desc: '',
      args: [],
    );
  }

  /// `Ended Auctions`
  String get ended_auctions {
    return Intl.message(
      'Ended Auctions',
      name: 'ended_auctions',
      desc: '',
      args: [],
    );
  }

  /// `Highest Bidder`
  String get highest_bidder {
    return Intl.message(
      'Highest Bidder',
      name: 'highest_bidder',
      desc: '',
      args: [],
    );
  }

  /// `Auction Countdown`
  String get countdown_timer {
    return Intl.message(
      'Auction Countdown',
      name: 'countdown_timer',
      desc: '',
      args: [],
    );
  }

  /// `Follow Auction`
  String get follow_auction {
    return Intl.message(
      'Follow Auction',
      name: 'follow_auction',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get active {
    return Intl.message('Active', name: 'active', desc: '', args: []);
  }

  /// `Ended`
  String get ended {
    return Intl.message('Ended', name: 'ended', desc: '', args: []);
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `Completed`
  String get completed {
    return Intl.message('Completed', name: 'completed', desc: '', args: []);
  }

  /// `Accepted`
  String get accepted {
    return Intl.message('Accepted', name: 'accepted', desc: '', args: []);
  }

  /// `Cancelled`
  String get cancelled {
    return Intl.message('Cancelled', name: 'cancelled', desc: '', args: []);
  }

  /// `Loading`
  String get loading {
    return Intl.message('Loading', name: 'loading', desc: '', args: []);
  }

  /// `Unknown`
  String get unknown {
    return Intl.message('Unknown', name: 'unknown', desc: '', args: []);
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Search...`
  String get search {
    return Intl.message('Search...', name: 'search', desc: '', args: []);
  }

  /// `No results found`
  String get No_results_found {
    return Intl.message(
      'No results found',
      name: 'No_results_found',
      desc: '',
      args: [],
    );
  }

  /// `Requests`
  String get requests {
    return Intl.message('Requests', name: 'requests', desc: '', args: []);
  }

  /// `Offers`
  String get offers {
    return Intl.message('Offers', name: 'offers', desc: '', args: []);
  }

  /// `Store`
  String get store {
    return Intl.message('Store', name: 'store', desc: '', args: []);
  }

  /// `Electricity`
  String get electricity {
    return Intl.message('Electricity', name: 'electricity', desc: '', args: []);
  }

  /// `Air conditioning`
  String get airConditioning {
    return Intl.message(
      'Air conditioning',
      name: 'airConditioning',
      desc: '',
      args: [],
    );
  }

  /// `Satellite`
  String get satellite {
    return Intl.message('Satellite', name: 'satellite', desc: '', args: []);
  }

  /// `Paints`
  String get paints {
    return Intl.message('Paints', name: 'paints', desc: '', args: []);
  }

  /// `Exclusive for Taskora customers`
  String get offer_title {
    return Intl.message(
      'Exclusive for Taskora customers',
      name: 'offer_title',
      desc: '',
      args: [],
    );
  }

  /// `Enjoy a 50% discount on all services for only 24 hours!`
  String get offer_description {
    return Intl.message(
      'Enjoy a 50% discount on all services for only 24 hours!',
      name: 'offer_description',
      desc: '',
      args: [],
    );
  }

  /// `Available`
  String get available {
    return Intl.message('Available', name: 'available', desc: '', args: []);
  }

  /// `Unavailable`
  String get unavailable {
    return Intl.message('Unavailable', name: 'unavailable', desc: '', args: []);
  }

  /// `Featured Advertisement`
  String get featured_ad {
    return Intl.message(
      'Featured Advertisement',
      name: 'featured_ad',
      desc: '',
      args: [],
    );
  }

  /// `Laundry 1500W`
  String get featured_ad_title {
    return Intl.message(
      'Laundry 1500W',
      name: 'featured_ad_title',
      desc: '',
      args: [],
    );
  }

  /// `The latest design for 2025`
  String get featured_ad_description {
    return Intl.message(
      'The latest design for 2025',
      name: 'featured_ad_description',
      desc: '',
      args: [],
    );
  }

  /// `400 r.s`
  String get featured_ad_price_before_discount {
    return Intl.message(
      '400 r.s',
      name: 'featured_ad_price_before_discount',
      desc: '',
      args: [],
    );
  }

  /// `200 r.s`
  String get featured_ad_price_after_discount {
    return Intl.message(
      '200 r.s',
      name: 'featured_ad_price_after_discount',
      desc: '',
      args: [],
    );
  }

  /// `20-7-2025`
  String get featured_ad_date {
    return Intl.message(
      '20-7-2025',
      name: 'featured_ad_date',
      desc: '',
      args: [],
    );
  }

  /// `Buy`
  String get buy {
    return Intl.message('Buy', name: 'buy', desc: '', args: []);
  }

  /// `List`
  String get list {
    return Intl.message('List', name: 'list', desc: '', args: []);
  }

  /// `Grid`
  String get grid {
    return Intl.message('Grid', name: 'grid', desc: '', args: []);
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Electrical devices`
  String get electrical_devices {
    return Intl.message(
      'Electrical devices',
      name: 'electrical_devices',
      desc: '',
      args: [],
    );
  }

  /// `Household tools`
  String get household_tools {
    return Intl.message(
      'Household tools',
      name: 'household_tools',
      desc: '',
      args: [],
    );
  }

  /// `Furniture equipment`
  String get furniture_equipment {
    return Intl.message(
      'Furniture equipment',
      name: 'furniture_equipment',
      desc: '',
      args: [],
    );
  }

  /// `Cars`
  String get cars {
    return Intl.message('Cars', name: 'cars', desc: '', args: []);
  }

  /// `Laundry 1500W`
  String get store_item_title {
    return Intl.message(
      'Laundry 1500W',
      name: 'store_item_title',
      desc: '',
      args: [],
    );
  }

  /// `The latest design for 2025`
  String get store_item_description {
    return Intl.message(
      'The latest design for 2025',
      name: 'store_item_description',
      desc: '',
      args: [],
    );
  }

  /// `400 r.s`
  String get store_item_price_before_discount {
    return Intl.message(
      '400 r.s',
      name: 'store_item_price_before_discount',
      desc: '',
      args: [],
    );
  }

  /// `200 r.s`
  String get store_item_price_after_discount {
    return Intl.message(
      '200 r.s',
      name: 'store_item_price_after_discount',
      desc: '',
      args: [],
    );
  }

  /// `20-7-2025`
  String get store_item_date {
    return Intl.message(
      '20-7-2025',
      name: 'store_item_date',
      desc: '',
      args: [],
    );
  }

  /// `Up for Auction`
  String get up_for_auction {
    return Intl.message(
      'Up for Auction',
      name: 'up_for_auction',
      desc: '',
      args: [],
    );
  }

  /// `Free Delivery`
  String get free_delivery {
    return Intl.message(
      'Free Delivery',
      name: 'free_delivery',
      desc: '',
      args: [],
    );
  }

  /// `Request Number`
  String get request_number {
    return Intl.message(
      'Request Number',
      name: 'request_number',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get services {
    return Intl.message('Services', name: 'services', desc: '', args: []);
  }

  /// `Follow up on the order`
  String get follow_up_on_the_order {
    return Intl.message(
      'Follow up on the order',
      name: 'follow_up_on_the_order',
      desc: '',
      args: [],
    );
  }

  /// `Total Price`
  String get total_price {
    return Intl.message('Total Price', name: 'total_price', desc: '', args: []);
  }

  /// `Waiting for The Technician`
  String get waiting_for_technician {
    return Intl.message(
      'Waiting for The Technician',
      name: 'waiting_for_technician',
      desc: '',
      args: [],
    );
  }

  /// `Your request has been confirmed and we are searching for the best technician in your area.`
  String
  get Your_request_has_been_confirmed_and_we_are_searching_for_the_best_technician_in_your_area {
    return Intl.message(
      'Your request has been confirmed and we are searching for the best technician in your area.',
      name:
          'Your_request_has_been_confirmed_and_we_are_searching_for_the_best_technician_in_your_area',
      desc: '',
      args: [],
    );
  }

  /// `The final price for services will be confirmed after the visit and completion of the inspection.`
  String
  get The_final_price_for_services_will_be_confirmed_after_the_visit_and_completion_of_the_inspection {
    return Intl.message(
      'The final price for services will be confirmed after the visit and completion of the inspection.',
      name:
          'The_final_price_for_services_will_be_confirmed_after_the_visit_and_completion_of_the_inspection',
      desc: '',
      args: [],
    );
  }

  /// `Operation Done Successfully`
  String get operation_done_successfully {
    return Intl.message(
      'Operation Done Successfully',
      name: 'operation_done_successfully',
      desc: '',
      args: [],
    );
  }

  /// `The best technician in your area has been found.`
  String get The_best_technician_in_your_area_has_been_found {
    return Intl.message(
      'The best technician in your area has been found.',
      name: 'The_best_technician_in_your_area_has_been_found',
      desc: '',
      args: [],
    );
  }

  /// `Main Services`
  String get tabsElectricityMain {
    return Intl.message(
      'Main Services',
      name: 'tabsElectricityMain',
      desc: '',
      args: [],
    );
  }

  /// `Installation & Setup`
  String get tabsElectricityInstallation {
    return Intl.message(
      'Installation & Setup',
      name: 'tabsElectricityInstallation',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get tabsElectricityOther {
    return Intl.message(
      'Other',
      name: 'tabsElectricityOther',
      desc: '',
      args: [],
    );
  }

  /// `Installation`
  String get tabsPlumbingInstallation {
    return Intl.message(
      'Installation',
      name: 'tabsPlumbingInstallation',
      desc: '',
      args: [],
    );
  }

  /// `Change,Impact & Establishment`
  String get tabsPlumpingChangeImpactEstablishment {
    return Intl.message(
      'Change,Impact & Establishment',
      name: 'tabsPlumpingChangeImpactEstablishment',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get tabsPlumbingOther {
    return Intl.message('Other', name: 'tabsPlumbingOther', desc: '', args: []);
  }

  /// `Split AC`
  String get tabsAcSplit {
    return Intl.message('Split AC', name: 'tabsAcSplit', desc: '', args: []);
  }

  /// `Window AC`
  String get tabsAcWindow {
    return Intl.message('Window AC', name: 'tabsAcWindow', desc: '', args: []);
  }

  /// `Central AC`
  String get tabsAcCentral {
    return Intl.message(
      'Central AC',
      name: 'tabsAcCentral',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get tabsAcOther {
    return Intl.message('Other', name: 'tabsAcOther', desc: '', args: []);
  }

  /// `Programming`
  String get tabsSatelliteProgramming {
    return Intl.message(
      'Programming',
      name: 'tabsSatelliteProgramming',
      desc: '',
      args: [],
    );
  }

  /// `Installation`
  String get tabsSatelliteInstallation {
    return Intl.message(
      'Installation',
      name: 'tabsSatelliteInstallation',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get tabsSatelliteOther {
    return Intl.message(
      'Other',
      name: 'tabsSatelliteOther',
      desc: '',
      args: [],
    );
  }

  /// `Main`
  String get tabsCarsWashingMain {
    return Intl.message(
      'Main',
      name: 'tabsCarsWashingMain',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get tabsCarsWashingOther {
    return Intl.message(
      'Other',
      name: 'tabsCarsWashingOther',
      desc: '',
      args: [],
    );
  }

  /// `Choose Service`
  String get choose_service {
    return Intl.message(
      'Choose Service',
      name: 'choose_service',
      desc: '',
      args: [],
    );
  }

  /// `Personal Details`
  String get personal_details {
    return Intl.message(
      'Personal Details',
      name: 'personal_details',
      desc: '',
      args: [],
    );
  }

  /// `Taskora Offers`
  String get taskora_offers {
    return Intl.message(
      'Taskora Offers',
      name: 'taskora_offers',
      desc: '',
      args: [],
    );
  }

  /// `Advertisements`
  String get advertisements {
    return Intl.message(
      'Advertisements',
      name: 'advertisements',
      desc: '',
      args: [],
    );
  }

  /// `Alerts`
  String get alerts {
    return Intl.message('Alerts', name: 'alerts', desc: '', args: []);
  }

  /// `Updates`
  String get updates {
    return Intl.message('Updates', name: 'updates', desc: '', args: []);
  }

  /// `Change Language`
  String get change_language {
    return Intl.message(
      'Change Language',
      name: 'change_language',
      desc: '',
      args: [],
    );
  }

  /// `Raghwa Gifts`
  String get raghwa_gifts {
    return Intl.message(
      'Raghwa Gifts',
      name: 'raghwa_gifts',
      desc: '',
      args: [],
    );
  }

  /// `Send Gift`
  String get send_gift {
    return Intl.message('Send Gift', name: 'send_gift', desc: '', args: []);
  }

  /// `Online`
  String get pay_online {
    return Intl.message('Online', name: 'pay_online', desc: '', args: []);
  }

  /// `Please enter your phone number of receiver`
  String get pleaseEnterYourPhoneNumberOfReceiver {
    return Intl.message(
      'Please enter your phone number of receiver',
      name: 'pleaseEnterYourPhoneNumberOfReceiver',
      desc: '',
      args: [],
    );
  }

  /// `Gift Details`
  String get gift_details {
    return Intl.message(
      'Gift Details',
      name: 'gift_details',
      desc: '',
      args: [],
    );
  }

  /// `Gift Value`
  String get gift_value {
    return Intl.message('Gift Value', name: 'gift_value', desc: '', args: []);
  }

  /// `Waiting for price from technician`
  String get waiting_for_price_from_technician {
    return Intl.message(
      'Waiting for price from technician',
      name: 'waiting_for_price_from_technician',
      desc: '',
      args: [],
    );
  }

  /// `Price set`
  String get price_set {
    return Intl.message('Price set', name: 'price_set', desc: '', args: []);
  }

  /// `Technician inspected`
  String get technician_inspected {
    return Intl.message(
      'Technician inspected',
      name: 'technician_inspected',
      desc: '',
      args: [],
    );
  }

  /// `Postponed`
  String get postponed {
    return Intl.message('Postponed', name: 'postponed', desc: '', args: []);
  }

  /// `Credit Card`
  String get credit_card {
    return Intl.message('Credit Card', name: 'credit_card', desc: '', args: []);
  }

  /// `First name is required`
  String get giftFirstNameRequired {
    return Intl.message(
      'First name is required',
      name: 'giftFirstNameRequired',
      desc: '',
      args: [],
    );
  }

  /// `First name must be at least 2 characters`
  String get giftFirstNameMinLength {
    return Intl.message(
      'First name must be at least 2 characters',
      name: 'giftFirstNameMinLength',
      desc: '',
      args: [],
    );
  }

  /// `Last name is required`
  String get giftLastNameRequired {
    return Intl.message(
      'Last name is required',
      name: 'giftLastNameRequired',
      desc: '',
      args: [],
    );
  }

  /// `Last name must be at least 2 characters`
  String get giftLastNameMinLength {
    return Intl.message(
      'Last name must be at least 2 characters',
      name: 'giftLastNameMinLength',
      desc: '',
      args: [],
    );
  }

  /// `Phone number is required`
  String get giftPhoneNumberRequired {
    return Intl.message(
      'Phone number is required',
      name: 'giftPhoneNumberRequired',
      desc: '',
      args: [],
    );
  }

  /// `Gift amount is required`
  String get giftAmountRequired {
    return Intl.message(
      'Gift amount is required',
      name: 'giftAmountRequired',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid amount`
  String get pleaseEnterAValidAmount {
    return Intl.message(
      'Please enter a valid amount',
      name: 'pleaseEnterAValidAmount',
      desc: '',
      args: [],
    );
  }

  /// `Amount must be greater than 0`
  String get amountMustBeGreaterThanZero {
    return Intl.message(
      'Amount must be greater than 0',
      name: 'amountMustBeGreaterThanZero',
      desc: '',
      args: [],
    );
  }

  /// `Minimum gift amount is 10`
  String get minimumGiftAmountIs10 {
    return Intl.message(
      'Minimum gift amount is 10',
      name: 'minimumGiftAmountIs10',
      desc: '',
      args: [],
    );
  }

  /// `Please select a gift card`
  String get pleaseSelectAGiftCard {
    return Intl.message(
      'Please select a gift card',
      name: 'pleaseSelectAGiftCard',
      desc: '',
      args: [],
    );
  }

  /// `Please select a payment method`
  String get pleaseSelectAPaymentMethod {
    return Intl.message(
      'Please select a payment method',
      name: 'pleaseSelectAPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Select Gift Card`
  String get selectGiftCard {
    return Intl.message(
      'Select Gift Card',
      name: 'selectGiftCard',
      desc: '',
      args: [],
    );
  }

  /// `Choose a gift card`
  String get chooseAGiftCard {
    return Intl.message(
      'Choose a gift card',
      name: 'chooseAGiftCard',
      desc: '',
      args: [],
    );
  }

  /// `Message (optional)`
  String get giftMessageOptional {
    return Intl.message(
      'Message (optional)',
      name: 'giftMessageOptional',
      desc: '',
      args: [],
    );
  }

  /// `Pay less & earn more`
  String get pay_less_earn_more {
    return Intl.message(
      'Pay less & earn more',
      name: 'pay_less_earn_more',
      desc: '',
      args: [],
    );
  }

  /// `Choose the package that suits you and get up to 18% discount on all services`
  String get choose_package_discount {
    return Intl.message(
      'Choose the package that suits you and get up to 18% discount on all services',
      name: 'choose_package_discount',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe`
  String get subscribe {
    return Intl.message('Subscribe', name: 'subscribe', desc: '', args: []);
  }

  /// `FAQ`
  String get faq {
    return Intl.message('FAQ', name: 'faq', desc: '', args: []);
  }

  /// `How can I benefit from the offers?`
  String get how_to_benefit_from_offers {
    return Intl.message(
      'How can I benefit from the offers?',
      name: 'how_to_benefit_from_offers',
      desc: '',
      args: [],
    );
  }

  /// `Ad Details`
  String get ad_details {
    return Intl.message('Ad Details', name: 'ad_details', desc: '', args: []);
  }

  /// `(For Service Product)`
  String get for_service_product {
    return Intl.message(
      '(For Service Product)',
      name: 'for_service_product',
      desc: '',
      args: [],
    );
  }

  /// `Ad Number`
  String get ad_number {
    return Intl.message('Ad Number', name: 'ad_number', desc: '', args: []);
  }

  /// `Ad Purpose`
  String get ad_purpose {
    return Intl.message('Ad Purpose', name: 'ad_purpose', desc: '', args: []);
  }

  /// `Charity`
  String get purpose_charity {
    return Intl.message('Charity', name: 'purpose_charity', desc: '', args: []);
  }

  /// `Lost & Found`
  String get purpose_lost_found {
    return Intl.message(
      'Lost & Found',
      name: 'purpose_lost_found',
      desc: '',
      args: [],
    );
  }

  /// `Rent`
  String get purpose_rent {
    return Intl.message('Rent', name: 'purpose_rent', desc: '', args: []);
  }

  /// `Sale`
  String get purpose_sale {
    return Intl.message('Sale', name: 'purpose_sale', desc: '', args: []);
  }

  /// `Buy`
  String get purpose_buy {
    return Intl.message('Buy', name: 'purpose_buy', desc: '', args: []);
  }

  /// `Exchange`
  String get purpose_exchange {
    return Intl.message(
      'Exchange',
      name: 'purpose_exchange',
      desc: '',
      args: [],
    );
  }

  /// `Select Price Type`
  String get select_price_type {
    return Intl.message(
      'Select Price Type',
      name: 'select_price_type',
      desc: '',
      args: [],
    );
  }

  /// `Make it a featured ad`
  String get make_featured_ad {
    return Intl.message(
      'Make it a featured ad',
      name: 'make_featured_ad',
      desc: '',
      args: [],
    );
  }

  /// `Featured ads remaining:1`
  String get featured_ads_remaining {
    return Intl.message(
      'Featured ads remaining:1',
      name: 'featured_ads_remaining',
      desc: '',
      args: [],
    );
  }

  /// `They demanded a distinctive advertisement compared to a simple advertisement.`
  String get ad_more_attention {
    return Intl.message(
      'They demanded a distinctive advertisement compared to a simple advertisement.',
      name: 'ad_more_attention',
      desc: '',
      args: [],
    );
  }

  /// `Ad Images`
  String get ad_images {
    return Intl.message('Ad Images', name: 'ad_images', desc: '', args: []);
  }

  /// `Images must be in JPG or PNG format, with a resolution of at least 600 x 600 pixels, no larger than 5MB, no watermarks or logos, and a maximum of 10 images allowed.`
  String get ad_image_conditions {
    return Intl.message(
      'Images must be in JPG or PNG format, with a resolution of at least 600 x 600 pixels, no larger than 5MB, no watermarks or logos, and a maximum of 10 images allowed.',
      name: 'ad_image_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Auction Number`
  String get auction_number {
    return Intl.message(
      'Auction Number',
      name: 'auction_number',
      desc: '',
      args: [],
    );
  }

  /// `Auction Purpose`
  String get auction_purpose {
    return Intl.message(
      'Auction Purpose',
      name: 'auction_purpose',
      desc: '',
      args: [],
    );
  }

  /// `Secret Limit`
  String get secret_limit {
    return Intl.message(
      'Secret Limit',
      name: 'secret_limit',
      desc: '',
      args: [],
    );
  }

  /// `Announced Limit`
  String get announced_limit {
    return Intl.message(
      'Announced Limit',
      name: 'announced_limit',
      desc: '',
      args: [],
    );
  }

  /// `Current Price`
  String get current_price {
    return Intl.message(
      'Current Price',
      name: 'current_price',
      desc: '',
      args: [],
    );
  }

  /// `Speaks Automatically`
  String get speaks_automatically {
    return Intl.message(
      'Speaks Automatically',
      name: 'speaks_automatically',
      desc: '',
      args: [],
    );
  }

  /// `Enable Location`
  String get enable_location {
    return Intl.message(
      'Enable Location',
      name: 'enable_location',
      desc: '',
      args: [],
    );
  }

  /// `Explanation: The advertiser has the option to specify the required limit. If the buyer wishes, he will press the “Buy Now” button in the auction without waiting for the end of the countdown and the deposit will be deducted from him directly.`
  String get announced_limit_hint {
    return Intl.message(
      'Explanation: The advertiser has the option to specify the required limit. If the buyer wishes, he will press the “Buy Now” button in the auction without waiting for the end of the countdown and the deposit will be deducted from him directly.',
      name: 'announced_limit_hint',
      desc: '',
      args: [],
    );
  }

  /// `Buy Now`
  String get buy_now {
    return Intl.message('Buy Now', name: 'buy_now', desc: '', args: []);
  }

  /// `Automatic Bid Increment`
  String get auto_bid_increment {
    return Intl.message(
      'Automatic Bid Increment',
      name: 'auto_bid_increment',
      desc: '',
      args: [],
    );
  }

  /// `Auction Start Date`
  String get auction_start_date {
    return Intl.message(
      'Auction Start Date',
      name: 'auction_start_date',
      desc: '',
      args: [],
    );
  }

  /// `Auction Start Time`
  String get auction_start_time {
    return Intl.message(
      'Auction Start Time',
      name: 'auction_start_time',
      desc: '',
      args: [],
    );
  }

  /// `Auction End Date`
  String get auction_end_date {
    return Intl.message(
      'Auction End Date',
      name: 'auction_end_date',
      desc: '',
      args: [],
    );
  }

  /// `Auction End Time`
  String get auction_end_time {
    return Intl.message(
      'Auction End Time',
      name: 'auction_end_time',
      desc: '',
      args: [],
    );
  }

  /// `Auction Winner`
  String get auction_winner {
    return Intl.message(
      'Auction Winner',
      name: 'auction_winner',
      desc: '',
      args: [],
    );
  }

  /// `Auction Images`
  String get auction_images {
    return Intl.message(
      'Auction Images',
      name: 'auction_images',
      desc: '',
      args: [],
    );
  }

  /// `Add Video`
  String get add_video {
    return Intl.message('Add Video', name: 'add_video', desc: '', args: []);
  }

  /// `Services need technician inspection`
  String get services_need_inspection {
    return Intl.message(
      'Services need technician inspection',
      name: 'services_need_inspection',
      desc: '',
      args: [],
    );
  }

  /// `Price after inspection`
  String get price_after_inspection {
    return Intl.message(
      'Price after inspection',
      name: 'price_after_inspection',
      desc: '',
      args: [],
    );
  }

  /// `Cancel / OK`
  String get cancel_ok {
    return Intl.message('Cancel / OK', name: 'cancel_ok', desc: '', args: []);
  }

  /// `Product Specifications`
  String get product_specifications {
    return Intl.message(
      'Product Specifications',
      name: 'product_specifications',
      desc: '',
      args: [],
    );
  }

  /// `Location & Facilities`
  String get location_and_facilities {
    return Intl.message(
      'Location & Facilities',
      name: 'location_and_facilities',
      desc: '',
      args: [],
    );
  }

  /// `Reviews`
  String get reviews {
    return Intl.message('Reviews', name: 'reviews', desc: '', args: []);
  }

  /// `Product Rating`
  String get product_rating {
    return Intl.message(
      'Product Rating',
      name: 'product_rating',
      desc: '',
      args: [],
    );
  }

  /// `Seller Rating`
  String get seller_rating {
    return Intl.message(
      'Seller Rating',
      name: 'seller_rating',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get view_all {
    return Intl.message('View All', name: 'view_all', desc: '', args: []);
  }

  /// `Leave your message`
  String get leave_your_message {
    return Intl.message(
      'Leave your message',
      name: 'leave_your_message',
      desc: '',
      args: [],
    );
  }

  /// `Service Details`
  String get service_details {
    return Intl.message(
      'Service Details',
      name: 'service_details',
      desc: '',
      args: [],
    );
  }

  /// `Book`
  String get book {
    return Intl.message('Book', name: 'book', desc: '', args: []);
  }

  /// `Brand`
  String get brand {
    return Intl.message('Brand', name: 'brand', desc: '', args: []);
  }

  /// `Cars Wash`
  String get cars_wash {
    return Intl.message('Cars Wash', name: 'cars_wash', desc: '', args: []);
  }

  /// `Taskora Gifts`
  String get taskora_gifts {
    return Intl.message(
      'Taskora Gifts',
      name: 'taskora_gifts',
      desc: '',
      args: [],
    );
  }

  /// `Choose Payment Method`
  String get choose_payment_method {
    return Intl.message(
      'Choose Payment Method',
      name: 'choose_payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Complete Booking`
  String get complete_booking {
    return Intl.message(
      'Complete Booking',
      name: 'complete_booking',
      desc: '',
      args: [],
    );
  }

  /// `Booking Details`
  String get booking_details {
    return Intl.message(
      'Booking Details',
      name: 'booking_details',
      desc: '',
      args: [],
    );
  }

  /// `Car Type`
  String get car_type {
    return Intl.message('Car Type', name: 'car_type', desc: '', args: []);
  }

  /// `Payment Details`
  String get payment_details {
    return Intl.message(
      'Payment Details',
      name: 'payment_details',
      desc: '',
      args: [],
    );
  }

  /// `Secure Payment`
  String get secure_payment {
    return Intl.message(
      'Secure Payment',
      name: 'secure_payment',
      desc: '',
      args: [],
    );
  }

  /// `Amount reserved`
  String get amount_reserved {
    return Intl.message(
      'Amount reserved',
      name: 'amount_reserved',
      desc: '',
      args: [],
    );
  }

  /// `Meeting takes place between both parties to deliver the product`
  String get meeting_delivery {
    return Intl.message(
      'Meeting takes place between both parties to deliver the product',
      name: 'meeting_delivery',
      desc: '',
      args: [],
    );
  }

  /// `First Step`
  String get first_step {
    return Intl.message('First Step', name: 'first_step', desc: '', args: []);
  }

  /// `Second Step`
  String get second_step {
    return Intl.message('Second Step', name: 'second_step', desc: '', args: []);
  }

  /// `Third Step`
  String get third_step {
    return Intl.message('Third Step', name: 'third_step', desc: '', args: []);
  }

  /// `Add Coupon Code`
  String get add_coupon_code {
    return Intl.message(
      'Add Coupon Code',
      name: 'add_coupon_code',
      desc: '',
      args: [],
    );
  }

  /// `A fee of SAR 3.67 will be deducted from your card to verify it. The amount will be refunded immediately.`
  String get A_fee_of_SAR_will_be_deducted_from_your_card {
    return Intl.message(
      'A fee of SAR 3.67 will be deducted from your card to verify it. The amount will be refunded immediately.',
      name: 'A_fee_of_SAR_will_be_deducted_from_your_card',
      desc: '',
      args: [],
    );
  }

  /// `I agree on`
  String get i_agree_on {
    return Intl.message('I agree on', name: 'i_agree_on', desc: '', args: []);
  }

  /// `Terms and Conditions`
  String get terms_and_conditions {
    return Intl.message(
      'Terms and Conditions',
      name: 'terms_and_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get start_date {
    return Intl.message('Start Date', name: 'start_date', desc: '', args: []);
  }

  /// `End Date`
  String get end_date {
    return Intl.message('End Date', name: 'end_date', desc: '', args: []);
  }

  /// `Start Time`
  String get start_time {
    return Intl.message('Start Time', name: 'start_time', desc: '', args: []);
  }

  /// `End Time`
  String get end_time {
    return Intl.message('End Time', name: 'end_time', desc: '', args: []);
  }

  /// `Failed to select location`
  String get failed_to_select_location {
    return Intl.message(
      'Failed to select location',
      name: 'failed_to_select_location',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search_location {
    return Intl.message('Search', name: 'search_location', desc: '', args: []);
  }

  /// `5869 Abi Maali Al-Naqqash Street, Al-Ulaya District, Riyadh, Kingdom of Saudi Arabia`
  String get location_example {
    return Intl.message(
      '5869 Abi Maali Al-Naqqash Street, Al-Ulaya District, Riyadh, Kingdom of Saudi Arabia',
      name: 'location_example',
      desc: '',
      args: [],
    );
  }

  /// `Service is done`
  String get service_is_done {
    return Intl.message(
      'Service is done',
      name: 'service_is_done',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for using our service`
  String get thank_you_for_using_our_service {
    return Intl.message(
      'Thank you for using our service',
      name: 'thank_you_for_using_our_service',
      desc: '',
      args: [],
    );
  }

  /// `Contribute to the development of our services`
  String get contribute_to_the_development_of_our_services {
    return Intl.message(
      'Contribute to the development of our services',
      name: 'contribute_to_the_development_of_our_services',
      desc: '',
      args: [],
    );
  }

  /// `Agree`
  String get agree {
    return Intl.message('Agree', name: 'agree', desc: '', args: []);
  }

  /// `Cancel Order`
  String get cancel_order {
    return Intl.message(
      'Cancel Order',
      name: 'cancel_order',
      desc: '',
      args: [],
    );
  }

  /// `Total Service Cost`
  String get total_service_cost {
    return Intl.message(
      'Total Service Cost',
      name: 'total_service_cost',
      desc: '',
      args: [],
    );
  }

  /// `STC Pay`
  String get stc_pay {
    return Intl.message('STC Pay', name: 'stc_pay', desc: '', args: []);
  }

  /// `Total Service Cost (with VAT)`
  String get total_service_cost_with_vat {
    return Intl.message(
      'Total Service Cost (with VAT)',
      name: 'total_service_cost_with_vat',
      desc: '',
      args: [],
    );
  }

  /// `Service Review`
  String get service_review {
    return Intl.message(
      'Service Review',
      name: 'service_review',
      desc: '',
      args: [],
    );
  }

  /// `Send Complaint`
  String get sendComplaint {
    return Intl.message(
      'Send Complaint',
      name: 'sendComplaint',
      desc: '',
      args: [],
    );
  }

  /// `Order ID not available for review`
  String get orderIdNotAvailableForReview {
    return Intl.message(
      'Order ID not available for review',
      name: 'orderIdNotAvailableForReview',
      desc: '',
      args: [],
    );
  }

  /// `Order ID not available for complaint`
  String get orderIdNotAvailableForComplaint {
    return Intl.message(
      'Order ID not available for complaint',
      name: 'orderIdNotAvailableForComplaint',
      desc: '',
      args: [],
    );
  }

  /// `Technician Details`
  String get technicianDetails {
    return Intl.message(
      'Technician Details',
      name: 'technicianDetails',
      desc: '',
      args: [],
    );
  }

  /// `Additional Services`
  String get additionalServices {
    return Intl.message(
      'Additional Services',
      name: 'additionalServices',
      desc: '',
      args: [],
    );
  }

  /// `Price per item: {price}`
  String pricePerItem(Object price) {
    return Intl.message(
      'Price per item: $price',
      name: 'pricePerItem',
      desc: '',
      args: [price],
    );
  }

  /// `Quantity: {quantity}`
  String quantityLabel(Object quantity) {
    return Intl.message(
      'Quantity: $quantity',
      name: 'quantityLabel',
      desc: '',
      args: [quantity],
    );
  }

  /// `Accept Price`
  String get acceptPrice {
    return Intl.message(
      'Accept Price',
      name: 'acceptPrice',
      desc: '',
      args: [],
    );
  }

  /// `Reject Price`
  String get rejectPrice {
    return Intl.message(
      'Reject Price',
      name: 'rejectPrice',
      desc: '',
      args: [],
    );
  }

  /// `The technician has set a price for this order`
  String get technicianSetThePrice {
    return Intl.message(
      'The technician has set a price for this order',
      name: 'technicianSetThePrice',
      desc: '',
      args: [],
    );
  }

  /// `Order Postponed`
  String get orderPostponedTitle {
    return Intl.message(
      'Order Postponed',
      name: 'orderPostponedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Reason`
  String get reasonLabel {
    return Intl.message('Reason', name: 'reasonLabel', desc: '', args: []);
  }

  /// `New date`
  String get newDateLabel {
    return Intl.message('New date', name: 'newDateLabel', desc: '', args: []);
  }

  /// `Price Accepted`
  String get priceAcceptedTitle {
    return Intl.message(
      'Price Accepted',
      name: 'priceAcceptedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Accepted`
  String get priceAcceptedStatus {
    return Intl.message(
      'Accepted',
      name: 'priceAcceptedStatus',
      desc: '',
      args: [],
    );
  }

  /// `Price per Service`
  String get pricePerServiceLabel {
    return Intl.message(
      'Price per Service',
      name: 'pricePerServiceLabel',
      desc: '',
      args: [],
    );
  }

  /// `Discount`
  String get discountValueLabel {
    return Intl.message(
      'Discount',
      name: 'discountValueLabel',
      desc: '',
      args: [],
    );
  }

  /// `Added Value (VAT)`
  String get addedValueLabel {
    return Intl.message(
      'Added Value (VAT)',
      name: 'addedValueLabel',
      desc: '',
      args: [],
    );
  }

  /// `Name (Arabic)`
  String get nameArLabel {
    return Intl.message(
      'Name (Arabic)',
      name: 'nameArLabel',
      desc: '',
      args: [],
    );
  }

  /// `Name (English)`
  String get nameEnLabel {
    return Intl.message(
      'Name (English)',
      name: 'nameEnLabel',
      desc: '',
      args: [],
    );
  }

  /// `Rejecting the price will cancel this order. This can't be undone.`
  String get rejectPriceWarning {
    return Intl.message(
      'Rejecting the price will cancel this order. This can\'t be undone.',
      name: 'rejectPriceWarning',
      desc: '',
      args: [],
    );
  }

  /// `Why are you rejecting this price?`
  String get rejectPriceReasonHint {
    return Intl.message(
      'Why are you rejecting this price?',
      name: 'rejectPriceReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a reason`
  String get rejectPriceReasonRequired {
    return Intl.message(
      'Please enter a reason',
      name: 'rejectPriceReasonRequired',
      desc: '',
      args: [],
    );
  }

  /// `Help us develop our services`
  String get help_us_develop_our_services {
    return Intl.message(
      'Help us develop our services',
      name: 'help_us_develop_our_services',
      desc: '',
      args: [],
    );
  }

  /// `Commitment to Deadlines`
  String get commitment_to_deadlines {
    return Intl.message(
      'Commitment to Deadlines',
      name: 'commitment_to_deadlines',
      desc: '',
      args: [],
    );
  }

  /// `Ease of Communication`
  String get ease_of_communication {
    return Intl.message(
      'Ease of Communication',
      name: 'ease_of_communication',
      desc: '',
      args: [],
    );
  }

  /// `Price-Quality Ratio`
  String get price_quality_ratio {
    return Intl.message(
      'Price-Quality Ratio',
      name: 'price_quality_ratio',
      desc: '',
      args: [],
    );
  }

  /// `Overall Experience`
  String get overall_experience {
    return Intl.message(
      'Overall Experience',
      name: 'overall_experience',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for your time`
  String get thank_you_for_your_time {
    return Intl.message(
      'Thank you for your time',
      name: 'thank_you_for_your_time',
      desc: '',
      args: [],
    );
  }

  /// `Come Back`
  String get come_back {
    return Intl.message('Come Back', name: 'come_back', desc: '', args: []);
  }

  /// `Add Auction`
  String get add_auction {
    return Intl.message('Add Auction', name: 'add_auction', desc: '', args: []);
  }

  /// `Auction`
  String get auction {
    return Intl.message('Auction', name: 'auction', desc: '', args: []);
  }

  /// `Advertisement`
  String get advertisement {
    return Intl.message(
      'Advertisement',
      name: 'advertisement',
      desc: '',
      args: [],
    );
  }

  /// `Select Ad Category`
  String get choose_ad_category {
    return Intl.message(
      'Select Ad Category',
      name: 'choose_ad_category',
      desc: '',
      args: [],
    );
  }

  /// `Ad Address`
  String get ad_address {
    return Intl.message('Ad Address', name: 'ad_address', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `New`
  String get status_new {
    return Intl.message('New', name: 'status_new', desc: '', args: []);
  }

  /// `Choose Category`
  String get choose_category {
    return Intl.message(
      'Choose Category',
      name: 'choose_category',
      desc: '',
      args: [],
    );
  }

  /// `Product Address`
  String get product_address {
    return Intl.message(
      'Product Address',
      name: 'product_address',
      desc: '',
      args: [],
    );
  }

  /// `Product Description`
  String get product_description {
    return Intl.message(
      'Product Description',
      name: 'product_description',
      desc: '',
      args: [],
    );
  }

  /// `Contact the Advertiser`
  String get contact_the_advertiser {
    return Intl.message(
      'Contact the Advertiser',
      name: 'contact_the_advertiser',
      desc: '',
      args: [],
    );
  }

  /// `Here are placed the advantages of the pre-selected product towards the customer.`
  String
  get here_are_placed_the_advantages_of_the_pre_selected_product_towards_the_customer {
    return Intl.message(
      'Here are placed the advantages of the pre-selected product towards the customer.',
      name:
          'here_are_placed_the_advantages_of_the_pre_selected_product_towards_the_customer',
      desc: '',
      args: [],
    );
  }

  /// `About the Product`
  String get about_the_product {
    return Intl.message(
      'About the Product',
      name: 'about_the_product',
      desc: '',
      args: [],
    );
  }

  /// `Product Details`
  String get product_details {
    return Intl.message(
      'Product Details',
      name: 'product_details',
      desc: '',
      args: [],
    );
  }

  /// `Location and public facilities`
  String get location_and_public_facilities {
    return Intl.message(
      'Location and public facilities',
      name: 'location_and_public_facilities',
      desc: '',
      args: [],
    );
  }

  /// `It is 2.5 km2 away from your location`
  String get it_is_2_5_km2_away_from_your_location {
    return Intl.message(
      'It is 2.5 km2 away from your location',
      name: 'it_is_2_5_km2_away_from_your_location',
      desc: '',
      args: [],
    );
  }

  /// `Al Yarmouk District, Riyadh, Kingdom of Saudi Arabia`
  String get location_ex {
    return Intl.message(
      'Al Yarmouk District, Riyadh, Kingdom of Saudi Arabia',
      name: 'location_ex',
      desc: '',
      args: [],
    );
  }

  /// `Show All`
  String get show_all {
    return Intl.message('Show All', name: 'show_all', desc: '', args: []);
  }

  /// `Review`
  String get review {
    return Intl.message('Review', name: 'review', desc: '', args: []);
  }

  /// `Merchant Rating`
  String get merchant_rating {
    return Intl.message(
      'Merchant Rating',
      name: 'merchant_rating',
      desc: '',
      args: [],
    );
  }

  /// `Daily`
  String get daily {
    return Intl.message('Daily', name: 'daily', desc: '', args: []);
  }

  /// `Weekly`
  String get weekly {
    return Intl.message('Weekly', name: 'weekly', desc: '', args: []);
  }

  /// `Previous Auctions`
  String get previous_auctions {
    return Intl.message(
      'Previous Auctions',
      name: 'previous_auctions',
      desc: '',
      args: [],
    );
  }

  /// `Roaming Auctions`
  String get roaming_auctions {
    return Intl.message(
      'Roaming Auctions',
      name: 'roaming_auctions',
      desc: '',
      args: [],
    );
  }

  /// `Follow the Auction`
  String get follow_the_auction {
    return Intl.message(
      'Follow the Auction',
      name: 'follow_the_auction',
      desc: '',
      args: [],
    );
  }

  /// `New Auction:`
  String get descending_auction_fairness {
    return Intl.message(
      'New Auction:',
      name: 'descending_auction_fairness',
      desc: '',
      args: [],
    );
  }

  /// `Time remaining to start:`
  String get time_remaining_to_start {
    return Intl.message(
      'Time remaining to start:',
      name: 'time_remaining_to_start',
      desc: '',
      args: [],
    );
  }

  /// `Auction ends:`
  String get auction_ends {
    return Intl.message(
      'Auction ends:',
      name: 'auction_ends',
      desc: '',
      args: [],
    );
  }

  /// `Currently`
  String get currently {
    return Intl.message('Currently', name: 'currently', desc: '', args: []);
  }

  /// `Lowest bid for the advertiser`
  String get lowest_bid_for_the_advertiser {
    return Intl.message(
      'Lowest bid for the advertiser',
      name: 'lowest_bid_for_the_advertiser',
      desc: '',
      args: [],
    );
  }

  /// `Auto Increment`
  String get auto_increment {
    return Intl.message(
      'Auto Increment',
      name: 'auto_increment',
      desc: '',
      args: [],
    );
  }

  /// `Bidding`
  String get bidding {
    return Intl.message('Bidding', name: 'bidding', desc: '', args: []);
  }

  /// `Bidding is at a value of`
  String get bidding_is_at_a_value_of {
    return Intl.message(
      'Bidding is at a value of',
      name: 'bidding_is_at_a_value_of',
      desc: '',
      args: [],
    );
  }

  /// `Winner`
  String get winner {
    return Intl.message('Winner', name: 'winner', desc: '', args: []);
  }

  /// `Finished`
  String get finished {
    return Intl.message('Finished', name: 'finished', desc: '', args: []);
  }

  /// `Sold`
  String get auction_sold {
    return Intl.message('Sold', name: 'auction_sold', desc: '', args: []);
  }

  /// `This auction has already been purchased`
  String get auction_already_purchased {
    return Intl.message(
      'This auction has already been purchased',
      name: 'auction_already_purchased',
      desc: '',
      args: [],
    );
  }

  /// `Purchased by`
  String get purchased_by {
    return Intl.message(
      'Purchased by',
      name: 'purchased_by',
      desc: '',
      args: [],
    );
  }

  /// `Final price`
  String get final_price {
    return Intl.message('Final price', name: 'final_price', desc: '', args: []);
  }

  /// `Auction purchased successfully`
  String get auction_purchased_successfully {
    return Intl.message(
      'Auction purchased successfully',
      name: 'auction_purchased_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Purchase failed`
  String get purchase_failed {
    return Intl.message(
      'Purchase failed',
      name: 'purchase_failed',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to exit?`
  String get are_you_sure_you_want_to_exit {
    return Intl.message(
      'Are you sure you want to exit?',
      name: 'are_you_sure_you_want_to_exit',
      desc: '',
      args: [],
    );
  }

  /// `comments`
  String get comments {
    return Intl.message('comments', name: 'comments', desc: '', args: []);
  }

  /// `Most prominent comments`
  String get most_prominent_comments {
    return Intl.message(
      'Most prominent comments',
      name: 'most_prominent_comments',
      desc: '',
      args: [],
    );
  }

  /// `Add New Location`
  String get add_new_location {
    return Intl.message(
      'Add New Location',
      name: 'add_new_location',
      desc: '',
      args: [],
    );
  }

  /// `Please select a location first`
  String get please_select_a_location_first {
    return Intl.message(
      'Please select a location first',
      name: 'please_select_a_location_first',
      desc: '',
      args: [],
    );
  }

  /// `Address Location`
  String get address_location {
    return Intl.message(
      'Address Location',
      name: 'address_location',
      desc: '',
      args: [],
    );
  }

  /// `This address already exists`
  String get this_address_already_exists {
    return Intl.message(
      'This address already exists',
      name: 'this_address_already_exists',
      desc: '',
      args: [],
    );
  }

  /// `Selected Location`
  String get selected_location {
    return Intl.message(
      'Selected Location',
      name: 'selected_location',
      desc: '',
      args: [],
    );
  }

  /// `Current Location`
  String get current_location {
    return Intl.message(
      'Current Location',
      name: 'current_location',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Location`
  String get confirm_location {
    return Intl.message(
      'Confirm Location',
      name: 'confirm_location',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get success {
    return Intl.message('Success', name: 'success', desc: '', args: []);
  }

  /// `Location Confirmed`
  String get location_confirmed {
    return Intl.message(
      'Location Confirmed',
      name: 'location_confirmed',
      desc: '',
      args: [],
    );
  }

  /// `Location Selected`
  String get location_selected {
    return Intl.message(
      'Location Selected',
      name: 'location_selected',
      desc: '',
      args: [],
    );
  }

  /// `Saved Locations`
  String get saved_locations {
    return Intl.message(
      'Saved Locations',
      name: 'saved_locations',
      desc: '',
      args: [],
    );
  }

  /// `No Saved Locations`
  String get no_saved_locations {
    return Intl.message(
      'No Saved Locations',
      name: 'no_saved_locations',
      desc: '',
      args: [],
    );
  }

  /// `View on Map`
  String get view_on_map {
    return Intl.message('View on Map', name: 'view_on_map', desc: '', args: []);
  }

  /// `Delete Location`
  String get delete_location {
    return Intl.message(
      'Delete Location',
      name: 'delete_location',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Delete`
  String get confirm_delete {
    return Intl.message(
      'Confirm Delete',
      name: 'confirm_delete',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure delete location ?`
  String get are_you_sure_delete_location {
    return Intl.message(
      'Are you sure delete location ?',
      name: 'are_you_sure_delete_location',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get common_delete {
    return Intl.message('Delete', name: 'common_delete', desc: '', args: []);
  }

  /// `Location deleted successfully`
  String get location_deleted_successfully {
    return Intl.message(
      'Location deleted successfully',
      name: 'location_deleted_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Location saved successfully`
  String get location_saved_successfully {
    return Intl.message(
      'Location saved successfully',
      name: 'location_saved_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Back to Home`
  String get back_to_home {
    return Intl.message(
      'Back to Home',
      name: 'back_to_home',
      desc: '',
      args: [],
    );
  }

  /// `Complete Order`
  String get complete_order {
    return Intl.message(
      'Complete Order',
      name: 'complete_order',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `New Ad`
  String get newAd {
    return Intl.message('New Ad', name: 'newAd', desc: '', args: []);
  }

  /// `View Ad`
  String get viewAd {
    return Intl.message('View Ad', name: 'viewAd', desc: '', args: []);
  }

  /// `Short Description`
  String get shortDescription {
    return Intl.message(
      'Short Description',
      name: 'shortDescription',
      desc: '',
      args: [],
    );
  }

  /// `Number of Services`
  String get servicesIncluded {
    return Intl.message(
      'Number of Services',
      name: 'servicesIncluded',
      desc: '',
      args: [],
    );
  }

  /// `Select dates and times:`
  String get selectDatesAndTimes {
    return Intl.message(
      'Select dates and times:',
      name: 'selectDatesAndTimes',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get paymentMethod {
    return Intl.message(
      'Payment Method',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Select the service date`
  String get selectServiceDates {
    return Intl.message(
      'Select the service date',
      name: 'selectServiceDates',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe to Package`
  String get subscribeToPackage {
    return Intl.message(
      'Subscribe to Package',
      name: 'subscribeToPackage',
      desc: '',
      args: [],
    );
  }

  /// `Select Time`
  String get selectTime {
    return Intl.message('Select Time', name: 'selectTime', desc: '', args: []);
  }

  /// `Select Date`
  String get selectDate {
    return Intl.message('Select Date', name: 'selectDate', desc: '', args: []);
  }

  /// `How many times do you want this service?`
  String get howManyTimesDoYouWantThisService {
    return Intl.message(
      'How many times do you want this service?',
      name: 'howManyTimesDoYouWantThisService',
      desc: '',
      args: [],
    );
  }

  /// `Choose auction category`
  String get choose_auction_category {
    return Intl.message(
      'Choose auction category',
      name: 'choose_auction_category',
      desc: '',
      args: [],
    );
  }

  /// `Auction title`
  String get auction_title {
    return Intl.message(
      'Auction title',
      name: 'auction_title',
      desc: '',
      args: [],
    );
  }

  /// `Auction description`
  String get auction_description {
    return Intl.message(
      'Auction description',
      name: 'auction_description',
      desc: '',
      args: [],
    );
  }

  /// `Fixed`
  String get fixed {
    return Intl.message('Fixed', name: 'fixed', desc: '', args: []);
  }

  /// `Negotiable`
  String get negotiable {
    return Intl.message('Negotiable', name: 'negotiable', desc: '', args: []);
  }

  /// `SR`
  String get sr {
    return Intl.message('SR', name: 'sr', desc: '', args: []);
  }

  /// `Under revision`
  String get under_revision {
    return Intl.message(
      'Under revision',
      name: 'under_revision',
      desc: '',
      args: [],
    );
  }

  /// `Please select location and enter address`
  String get please_select_location_and_enter_address {
    return Intl.message(
      'Please select location and enter address',
      name: 'please_select_location_and_enter_address',
      desc: '',
      args: [],
    );
  }

  /// `My Favorites`
  String get my_favorites {
    return Intl.message(
      'My Favorites',
      name: 'my_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message('Filter', name: 'filter', desc: '', args: []);
  }

  /// `Price Range`
  String get price_range {
    return Intl.message('Price Range', name: 'price_range', desc: '', args: []);
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Apply`
  String get apply {
    return Intl.message('Apply', name: 'apply', desc: '', args: []);
  }

  /// `View Cart`
  String get show_cart {
    return Intl.message('View Cart', name: 'show_cart', desc: '', args: []);
  }

  /// `Delete Account`
  String get delete_account {
    return Intl.message(
      'Delete Account',
      name: 'delete_account',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account? This action is permanent and cannot be undone.`
  String get delete_account_confirmation {
    return Intl.message(
      'Are you sure you want to delete your account? This action is permanent and cannot be undone.',
      name: 'delete_account_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out of your account?`
  String get logout_confirmation {
    return Intl.message(
      'Are you sure you want to log out of your account?',
      name: 'logout_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Please select a category`
  String get please_select_category {
    return Intl.message(
      'Please select a category',
      name: 'please_select_category',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a title`
  String get please_enter_title {
    return Intl.message(
      'Please enter a title',
      name: 'please_enter_title',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a short description`
  String get please_enter_short_description {
    return Intl.message(
      'Please enter a short description',
      name: 'please_enter_short_description',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a description`
  String get please_enter_description {
    return Intl.message(
      'Please enter a description',
      name: 'please_enter_description',
      desc: '',
      args: [],
    );
  }

  /// `Failed to get location: {error}`
  String failed_to_get_location(Object error) {
    return Intl.message(
      'Failed to get location: $error',
      name: 'failed_to_get_location',
      desc: '',
      args: [error],
    );
  }

  /// `Failed to pick images: {error}`
  String failed_to_pick_images(Object error) {
    return Intl.message(
      'Failed to pick images: $error',
      name: 'failed_to_pick_images',
      desc: '',
      args: [error],
    );
  }

  /// `Failed to pick video: {error}`
  String failed_to_pick_video(Object error) {
    return Intl.message(
      'Failed to pick video: $error',
      name: 'failed_to_pick_video',
      desc: '',
      args: [error],
    );
  }

  /// `Please select at least one image`
  String get please_select_at_least_one_image {
    return Intl.message(
      'Please select at least one image',
      name: 'please_select_at_least_one_image',
      desc: '',
      args: [],
    );
  }

  /// `Please agree to terms and conditions`
  String get please_agree_to_terms {
    return Intl.message(
      'Please agree to terms and conditions',
      name: 'please_agree_to_terms',
      desc: '',
      args: [],
    );
  }

  /// `Please wait for location to load`
  String get please_wait_for_location_to_load {
    return Intl.message(
      'Please wait for location to load',
      name: 'please_wait_for_location_to_load',
      desc: '',
      args: [],
    );
  }

  /// `Please complete step 1 first`
  String get please_complete_step1 {
    return Intl.message(
      'Please complete step 1 first',
      name: 'please_complete_step1',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a price`
  String get please_enter_price {
    return Intl.message(
      'Please enter a price',
      name: 'please_enter_price',
      desc: '',
      args: [],
    );
  }

  /// `Please enter minimum increase`
  String get please_enter_minimum_increase {
    return Intl.message(
      'Please enter minimum increase',
      name: 'please_enter_minimum_increase',
      desc: '',
      args: [],
    );
  }

  /// `Minimum Increase`
  String get minimum_increase {
    return Intl.message(
      'Minimum Increase',
      name: 'minimum_increase',
      desc: '',
      args: [],
    );
  }

  /// `Please select a start date`
  String get please_select_start_date {
    return Intl.message(
      'Please select a start date',
      name: 'please_select_start_date',
      desc: '',
      args: [],
    );
  }

  /// `Please select an end date`
  String get please_select_end_date {
    return Intl.message(
      'Please select an end date',
      name: 'please_select_end_date',
      desc: '',
      args: [],
    );
  }

  /// `End date must be greater than or equal to start date`
  String get end_date_greater_than_or_equal_to_start_date {
    return Intl.message(
      'End date must be greater than or equal to start date',
      name: 'end_date_greater_than_or_equal_to_start_date',
      desc: '',
      args: [],
    );
  }

  /// `Please select a start time`
  String get please_select_start_time {
    return Intl.message(
      'Please select a start time',
      name: 'please_select_start_time',
      desc: '',
      args: [],
    );
  }

  /// `Please select an end time`
  String get please_select_end_time {
    return Intl.message(
      'Please select an end time',
      name: 'please_select_end_time',
      desc: '',
      args: [],
    );
  }

  /// `End time must be after start time`
  String get end_time_must_be_after_start_time {
    return Intl.message(
      'End time must be after start time',
      name: 'end_time_must_be_after_start_time',
      desc: '',
      args: [],
    );
  }

  /// `Select Branch`
  String get select_branch {
    return Intl.message(
      'Select Branch',
      name: 'select_branch',
      desc: '',
      args: [],
    );
  }

  /// `Please select a branch from the map to proceed`
  String get please_select_branch {
    return Intl.message(
      'Please select a branch from the map to proceed',
      name: 'please_select_branch',
      desc: '',
      args: [],
    );
  }

  /// `Branch`
  String get branch {
    return Intl.message('Branch', name: 'branch', desc: '', args: []);
  }

  /// `Order Type`
  String get order_type {
    return Intl.message('Order Type', name: 'order_type', desc: '', args: []);
  }

  /// `Technician Priced`
  String get technician_priced {
    return Intl.message(
      'Technician Priced',
      name: 'technician_priced',
      desc: '',
      args: [],
    );
  }

  /// `Fixed Price`
  String get priced_service {
    return Intl.message(
      'Fixed Price',
      name: 'priced_service',
      desc: '',
      args: [],
    );
  }

  /// `Order Date`
  String get order_date {
    return Intl.message('Order Date', name: 'order_date', desc: '', args: []);
  }

  /// `Cash`
  String get cash {
    return Intl.message('Cash', name: 'cash', desc: '', args: []);
  }

  /// `My Conversations`
  String get myConversations {
    return Intl.message(
      'My Conversations',
      name: 'myConversations',
      desc: '',
      args: [],
    );
  }

  /// `Wallet Balance`
  String get wallet_balance {
    return Intl.message(
      'Wallet Balance',
      name: 'wallet_balance',
      desc: '',
      args: [],
    );
  }

  /// `Charge Wallet`
  String get charge_wallet {
    return Intl.message(
      'Charge Wallet',
      name: 'charge_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Online`
  String get online {
    return Intl.message('Online', name: 'online', desc: '', args: []);
  }

  /// `Bids`
  String get bids {
    return Intl.message('Bids', name: 'bids', desc: '', args: []);
  }

  /// `Complaint type`
  String get complaintType {
    return Intl.message(
      'Complaint type',
      name: 'complaintType',
      desc: '',
      args: [],
    );
  }

  /// `Delay`
  String get complaintTypeDelay {
    return Intl.message(
      'Delay',
      name: 'complaintTypeDelay',
      desc: '',
      args: [],
    );
  }

  /// `Quality`
  String get complaintTypeQuality {
    return Intl.message(
      'Quality',
      name: 'complaintTypeQuality',
      desc: '',
      args: [],
    );
  }

  /// `Behavior`
  String get complaintTypeBehavior {
    return Intl.message(
      'Behavior',
      name: 'complaintTypeBehavior',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get complaintTypeOther {
    return Intl.message(
      'Other',
      name: 'complaintTypeOther',
      desc: '',
      args: [],
    );
  }

  /// `Describe the issue`
  String get complaintDescriptionHint {
    return Intl.message(
      'Describe the issue',
      name: 'complaintDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `Attach a photo (optional)`
  String get attachComplaintPhotoOptional {
    return Intl.message(
      'Attach a photo (optional)',
      name: 'attachComplaintPhotoOptional',
      desc: '',
      args: [],
    );
  }

  /// `Complaint submitted successfully`
  String get complaintSubmittedSuccessfully {
    return Intl.message(
      'Complaint submitted successfully',
      name: 'complaintSubmittedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Please describe the issue`
  String get complaintDescriptionRequired {
    return Intl.message(
      'Please describe the issue',
      name: 'complaintDescriptionRequired',
      desc: '',
      args: [],
    );
  }

  /// `myAuctions`
  String get myAuctions {
    return Intl.message('myAuctions', name: 'myAuctions', desc: '', args: []);
  }

  /// `Complaint description must be at least 5 characters`
  String get complaintDescriptionMinLength {
    return Intl.message(
      'Complaint description must be at least 5 characters',
      name: 'complaintDescriptionMinLength',
      desc: '',
      args: [],
    );
  }

  /// `Vehicle Details`
  String get vehicle_details_section {
    return Intl.message(
      'Vehicle Details',
      name: 'vehicle_details_section',
      desc: '',
      args: [],
    );
  }

  /// `Mileage (km)`
  String get mileage {
    return Intl.message('Mileage (km)', name: 'mileage', desc: '', args: []);
  }

  /// `Fuel Type`
  String get fuel_type {
    return Intl.message('Fuel Type', name: 'fuel_type', desc: '', args: []);
  }

  /// `Transmission`
  String get transmission {
    return Intl.message(
      'Transmission',
      name: 'transmission',
      desc: '',
      args: [],
    );
  }

  /// `Gasoline`
  String get fuel_type_gasoline {
    return Intl.message(
      'Gasoline',
      name: 'fuel_type_gasoline',
      desc: '',
      args: [],
    );
  }

  /// `Diesel`
  String get fuel_type_diesel {
    return Intl.message('Diesel', name: 'fuel_type_diesel', desc: '', args: []);
  }

  /// `Electric`
  String get fuel_type_electric {
    return Intl.message(
      'Electric',
      name: 'fuel_type_electric',
      desc: '',
      args: [],
    );
  }

  /// `Hybrid`
  String get fuel_type_hybrid {
    return Intl.message('Hybrid', name: 'fuel_type_hybrid', desc: '', args: []);
  }

  /// `Automatic`
  String get transmission_automatic {
    return Intl.message(
      'Automatic',
      name: 'transmission_automatic',
      desc: '',
      args: [],
    );
  }

  /// `Manual`
  String get transmission_manual {
    return Intl.message(
      'Manual',
      name: 'transmission_manual',
      desc: '',
      args: [],
    );
  }

  /// `Semi-Automatic`
  String get transmission_semi_automatic {
    return Intl.message(
      'Semi-Automatic',
      name: 'transmission_semi_automatic',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the mileage`
  String get please_enter_mileage {
    return Intl.message(
      'Please enter the mileage',
      name: 'please_enter_mileage',
      desc: '',
      args: [],
    );
  }

  /// `No bids yet`
  String get auction_no_bids_yet {
    return Intl.message(
      'No bids yet',
      name: 'auction_no_bids_yet',
      desc: '',
      args: [],
    );
  }

  /// `Bidder name unavailable`
  String get auction_bidder_unavailable {
    return Intl.message(
      'Bidder name unavailable',
      name: 'auction_bidder_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to bid {amount}?`
  String auction_confirm_bid(String amount) {
    return Intl.message(
      'Are you sure you want to bid $amount?',
      name: 'auction_confirm_bid',
      desc: '',
      args: [amount],
    );
  }

  /// `{count, plural, =1 {1 day} other {{count} days}}`
  String auction_countdown_days(int count) {
    return Intl.plural(
      count,
      one: '1 day',
      other: '$count days',
      name: 'auction_countdown_days',
      desc: '',
      args: [count],
    );
  }

  /// `Close & Sell Auction`
  String get auction_close_and_sell_title {
    return Intl.message(
      'Close & Sell Auction',
      name: 'auction_close_and_sell_title',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to close this auction now and sell to the highest bidder?\nThis action cannot be undone.`
  String get auction_close_and_sell_confirmation {
    return Intl.message(
      'Are you sure you want to close this auction now and sell to the highest bidder?\nThis action cannot be undone.',
      name: 'auction_close_and_sell_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Sale`
  String get auction_confirm_sell {
    return Intl.message(
      'Confirm Sale',
      name: 'auction_confirm_sell',
      desc: '',
      args: [],
    );
  }

  /// `Close Auction & Sell Now`
  String get auction_close_and_sell_now {
    return Intl.message(
      'Close Auction & Sell Now',
      name: 'auction_close_and_sell_now',
      desc: '',
      args: [],
    );
  }

  /// `Invalid auction ID`
  String get auction_invalid_id {
    return Intl.message(
      'Invalid auction ID',
      name: 'auction_invalid_id',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load auction details. Please try again.`
  String get auction_details_error {
    return Intl.message(
      'Unable to load auction details. Please try again.',
      name: 'auction_details_error',
      desc: '',
      args: [],
    );
  }

  /// `Not specified`
  String get vehicle_detail_unavailable {
    return Intl.message(
      'Not specified',
      name: 'vehicle_detail_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `{value} km`
  String vehicle_mileage_value(String value) {
    return Intl.message(
      '$value km',
      name: 'vehicle_mileage_value',
      desc: '',
      args: [value],
    );
  }

  /// `Welcome back 👋`
  String get loginWelcomeTitle {
    return Intl.message(
      'Welcome back 👋',
      name: 'loginWelcomeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to continue to your account`
  String get loginWelcomeSubtitle {
    return Intl.message(
      'Sign in to continue to your account',
      name: 'loginWelcomeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `We'll send a verification code to your email`
  String get loginWithEmailHelper {
    return Intl.message(
      'We\'ll send a verification code to your email',
      name: 'loginWithEmailHelper',
      desc: '',
      args: [],
    );
  }

  /// `We'll send a verification code to your WhatsApp`
  String get loginWithPhoneHelper {
    return Intl.message(
      'We\'ll send a verification code to your WhatsApp',
      name: 'loginWithPhoneHelper',
      desc: '',
      args: [],
    );
  }

  /// `example@email.com`
  String get emailHint {
    return Intl.message(
      'example@email.com',
      name: 'emailHint',
      desc: '',
      args: [],
    );
  }

  /// `Enter the 6-digit code we sent to your email`
  String get otpSentToEmailDescription {
    return Intl.message(
      'Enter the 6-digit code we sent to your email',
      name: 'otpSentToEmailDescription',
      desc: '',
      args: [],
    );
  }

  /// `Enter the 6-digit code we sent to your WhatsApp`
  String get otpSentToWhatsappDescription {
    return Intl.message(
      'Enter the 6-digit code we sent to your WhatsApp',
      name: 'otpSentToWhatsappDescription',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive the code? Check your spam folder.`
  String get didNotReceiveEmailCode {
    return Intl.message(
      'Didn\'t receive the code? Check your spam folder.',
      name: 'didNotReceiveEmailCode',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Create your account ✨`
  String get registerWelcomeTitle {
    return Intl.message(
      'Create your account ✨',
      name: 'registerWelcomeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Fill in your details to get started`
  String get registerWelcomeSubtitle {
    return Intl.message(
      'Fill in your details to get started',
      name: 'registerWelcomeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Please read our privacy policy carefully before creating your account.`
  String get privacyPolicySheetSubtitle {
    return Intl.message(
      'Please read our privacy policy carefully before creating your account.',
      name: 'privacyPolicySheetSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `I've read and agree`
  String get privacyPolicyAgreeButton {
    return Intl.message(
      'I\'ve read and agree',
      name: 'privacyPolicyAgreeButton',
      desc: '',
      args: [],
    );
  }

  /// `Don't have a user account?`
  String get noUserAccount {
    return Intl.message(
      'Don\'t have a user account?',
      name: 'noUserAccount',
      desc: '',
      args: [],
    );
  }

  /// `Register a new user`
  String get registerNewUser {
    return Intl.message(
      'Register a new user',
      name: 'registerNewUser',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 6 characters`
  String get passwordMinLength6 {
    return Intl.message(
      'Password must be at least 6 characters',
      name: 'passwordMinLength6',
      desc: '',
      args: [],
    );
  }

  /// `Ad Video`
  String get ad_video {
    return Intl.message('Ad Video', name: 'ad_video', desc: '', args: []);
  }

  /// `(optional)`
  String get ad_video_optional {
    return Intl.message(
      '(optional)',
      name: 'ad_video_optional',
      desc: '',
      args: [],
    );
  }

  /// `Add one short video (MP4 or MOV) to show your item in action.`
  String get ad_video_conditions {
    return Intl.message(
      'Add one short video (MP4 or MOV) to show your item in action.',
      name: 'ad_video_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Change video`
  String get change_video {
    return Intl.message(
      'Change video',
      name: 'change_video',
      desc: '',
      args: [],
    );
  }

  /// `Remove video`
  String get remove_video {
    return Intl.message(
      'Remove video',
      name: 'remove_video',
      desc: '',
      args: [],
    );
  }

  /// `Unable to play this video`
  String get video_load_error {
    return Intl.message(
      'Unable to play this video',
      name: 'video_load_error',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get video_retry {
    return Intl.message('Try again', name: 'video_retry', desc: '', args: []);
  }

  /// `Play`
  String get video_play {
    return Intl.message('Play', name: 'video_play', desc: '', args: []);
  }

  /// `Pause`
  String get video_pause {
    return Intl.message('Pause', name: 'video_pause', desc: '', args: []);
  }

  /// `Replay`
  String get video_replay {
    return Intl.message('Replay', name: 'video_replay', desc: '', args: []);
  }

  /// `Mute`
  String get video_mute {
    return Intl.message('Mute', name: 'video_mute', desc: '', args: []);
  }

  /// `Unmute`
  String get video_unmute {
    return Intl.message('Unmute', name: 'video_unmute', desc: '', args: []);
  }

  /// `Full screen`
  String get video_fullscreen {
    return Intl.message(
      'Full screen',
      name: 'video_fullscreen',
      desc: '',
      args: [],
    );
  }

  /// `Exit full screen`
  String get video_exit_fullscreen {
    return Intl.message(
      'Exit full screen',
      name: 'video_exit_fullscreen',
      desc: '',
      args: [],
    );
  }

  /// `Back 10 seconds`
  String get video_rewind_10 {
    return Intl.message(
      'Back 10 seconds',
      name: 'video_rewind_10',
      desc: '',
      args: [],
    );
  }

  /// `Forward 10 seconds`
  String get video_forward_10 {
    return Intl.message(
      'Forward 10 seconds',
      name: 'video_forward_10',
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

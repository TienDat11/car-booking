// GENERATED CODE - DO NOT MODIFY BY HAND

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:intl/intl.dart';

// Project imports:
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

  /// `Hello World!`
  String get helloWorld {
    return Intl.message(
      'Hello World!',
      name: 'helloWorld',
      desc: 'The conventional newborn programmer greeting',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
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

  /// `Who are you?`
  String get whoAreYou {
    return Intl.message(
      'Who are you?',
      name: 'whoAreYou',
      desc: '',
      args: [],
    );
  }

  /// `Client`
  String get client {
    return Intl.message(
      'Client',
      name: 'client',
      desc: '',
      args: [],
    );
  }

  /// `Technician`
  String get technician {
    return Intl.message(
      'Technician',
      name: 'technician',
      desc: '',
      args: [],
    );
  }

  /// `Collaborator`
  String get collaborator {
    return Intl.message(
      'Collaborator',
      name: 'collaborator',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continuation {
    return Intl.message(
      'Continue',
      name: 'continuation',
      desc: '',
      args: [],
    );
  }

  /// `REGISTRATION`
  String get registration {
    return Intl.message(
      'REGISTRATION',
      name: 'registration',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get fullName {
    return Intl.message(
      'Full Name',
      name: 'fullName',
      desc: '',
      args: [],
    );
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

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Referral Code (if any)`
  String get referralCode {
    return Intl.message(
      'Referral Code (if any)',
      name: 'referralCode',
      desc: '',
      args: [],
    );
  }

  /// `Please enter`
  String get pleaseEntering {
    return Intl.message(
      'Please enter',
      name: 'pleaseEntering',
      desc: '',
      args: [],
    );
  }

  /// `Please enter {field}.`
  String errorEmpty(String field) {
    return Intl.message(
      'Please enter $field.',
      name: 'errorEmpty',
      desc: 'Please enter',
      args: [field],
    );
  }

  /// `Invalid phone number. Please re-enter.`
  String get invalidPhone {
    return Intl.message(
      'Invalid phone number. Please re-enter.',
      name: 'invalidPhone',
      desc: '',
      args: [],
    );
  }

  /// `This phone number is already in use. Please re-enter.`
  String get usedPhone {
    return Intl.message(
      'This phone number is already in use. Please re-enter.',
      name: 'usedPhone',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email. Please re-enter.`
  String get invalidEmail {
    return Intl.message(
      'Invalid email. Please re-enter.',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters, including uppercase letters, numbers and special characters.`
  String get invalidPassword {
    return Intl.message(
      'Password must be at least 8 characters, including uppercase letters, numbers and special characters.',
      name: 'invalidPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password and confirm password do not match.`
  String get passwordNotMatching {
    return Intl.message(
      'Password and confirm password do not match.',
      name: 'passwordNotMatching',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect username or password.`
  String get invalidCredentials {
    return Intl.message(
      'Incorrect username or password.',
      name: 'invalidCredentials',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign in now!`
  String get signInNow {
    return Intl.message(
      'Sign in now!',
      name: 'signInNow',
      desc: '',
      args: [],
    );
  }

  /// `Current Address`
  String get currentAddress {
    return Intl.message(
      'Current Address',
      name: 'currentAddress',
      desc: '',
      args: [],
    );
  }

  /// `Expertise`
  String get expertise {
    return Intl.message(
      'Expertise',
      name: 'expertise',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message(
      'Description',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `Citizen ID Image`
  String get citizenIdImage {
    return Intl.message(
      'Citizen ID Image',
      name: 'citizenIdImage',
      desc: '',
      args: [],
    );
  }

  /// `Please upload 2 images of the front and back of your Citizen ID card.`
  String get citizenIdHint {
    return Intl.message(
      'Please upload 2 images of the front and back of your Citizen ID card.',
      name: 'citizenIdHint',
      desc: '',
      args: [],
    );
  }

  /// `Add Personal Images`
  String get personalImages {
    return Intl.message(
      'Add Personal Images',
      name: 'personalImages',
      desc: '',
      args: [],
    );
  }

  /// `Note:`
  String get note {
    return Intl.message(
      'Note:',
      name: 'note',
      desc: '',
      args: [],
    );
  }

  /// `Do not upload revealing images. The images should be clear, well-lit, and professional.`
  String get noteOne {
    return Intl.message(
      'Do not upload revealing images. The images should be clear, well-lit, and professional.',
      name: 'noteOne',
      desc: '',
      args: [],
    );
  }

  /// `Do not upload revealing images. The images should be clear, well-lit, and professional.`
  String get noteTwo {
    return Intl.message(
      'Do not upload revealing images. The images should be clear, well-lit, and professional.',
      name: 'noteTwo',
      desc: '',
      args: [],
    );
  }

  /// `Please add at least 2 images`
  String get personalImageWarning {
    return Intl.message(
      'Please add at least 2 images',
      name: 'personalImageWarning',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get gender {
    return Intl.message(
      'Gender',
      name: 'gender',
      desc: '',
      args: [],
    );
  }

  /// `Birthday`
  String get birthday {
    return Intl.message(
      'Birthday',
      name: 'birthday',
      desc: '',
      args: [],
    );
  }

  /// `City of Work`
  String get cityOfWork {
    return Intl.message(
      'City of Work',
      name: 'cityOfWork',
      desc: '',
      args: [],
    );
  }

  /// `District of Work`
  String get districtOfWork {
    return Intl.message(
      'District of Work',
      name: 'districtOfWork',
      desc: '',
      args: [],
    );
  }

  /// `Describe Yourself`
  String get yourselfDescription {
    return Intl.message(
      'Describe Yourself',
      name: 'yourselfDescription',
      desc: '',
      args: [],
    );
  }

  /// `SIGN IN`
  String get signIn {
    return Intl.message(
      'SIGN IN',
      name: 'signIn',
      desc: '',
      args: [],
    );
  }

  /// `Username`
  String get username {
    return Intl.message(
      'Username',
      name: 'username',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get dontHaveAnAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign up now!`
  String get signUpNow {
    return Intl.message(
      'Sign up now!',
      name: 'signUpNow',
      desc: '',
      args: [],
    );
  }

  /// `Or sign in with`
  String get or {
    return Intl.message(
      'Or sign in with',
      name: 'or',
      desc: '',
      args: [],
    );
  }

  /// `Confirm OTP Code`
  String get confirmOTPCode {
    return Intl.message(
      'Confirm OTP Code',
      name: 'confirmOTPCode',
      desc: '',
      args: [],
    );
  }

  /// `Enter the OTP Code sent to your phone number\n******{tel03} to register.`
  String enterTheOTPCode(String tel03) {
    return Intl.message(
      'Enter the OTP Code sent to your phone number\n******$tel03 to register.',
      name: 'enterTheOTPCode',
      desc: '入力してください',
      args: [tel03],
    );
  }

  /// `Didn't receive the OTP code?`
  String get didNotReceiveTheOTPCode {
    return Intl.message(
      'Didn\'t receive the OTP code?',
      name: 'didNotReceiveTheOTPCode',
      desc: '',
      args: [],
    );
  }

  /// `Resend code now!`
  String get resendCodeNow {
    return Intl.message(
      'Resend code now!',
      name: 'resendCodeNow',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get succeed {
    return Intl.message(
      'Success',
      name: 'succeed',
      desc: '',
      args: [],
    );
  }

  /// `Your application to become a technician has been submitted. We will notify you once your application is approved.`
  String get yourApplicationHasBeenSubmitted {
    return Intl.message(
      'Your application to become a technician has been submitted. We will notify you once your application is approved.',
      name: 'yourApplicationHasBeenSubmitted',
      desc: '',
      args: [],
    );
  }

  /// `Forgot your password?`
  String get forgotYourPassword {
    return Intl.message(
      'Forgot your password?',
      name: 'forgotYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter your registered phone number below to receive the OTP for password reset.`
  String get enterYourPhoneNumberToReceiveCode {
    return Intl.message(
      'Enter your registered phone number below to receive the OTP for password reset.',
      name: 'enterYourPhoneNumberToReceiveCode',
      desc: '',
      args: [],
    );
  }

  /// `Submit information`
  String get sendYourInformation {
    return Intl.message(
      'Submit information',
      name: 'sendYourInformation',
      desc: '',
      args: [],
    );
  }

  /// `Wrong OTP Code`
  String get wrongOTPCode {
    return Intl.message(
      'Wrong OTP Code',
      name: 'wrongOTPCode',
      desc: '',
      args: [],
    );
  }

  /// `You entered the wrong OTP code. Please check again!`
  String get wrongOTPCodePleaseCheckAgain {
    return Intl.message(
      'You entered the wrong OTP code. Please check again!',
      name: 'wrongOTPCodePleaseCheckAgain',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get resetPassword {
    return Intl.message(
      'Reset Password',
      name: 'resetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please re-enter the new password for your account!`
  String get pleaseReEnterTheNewPassword {
    return Intl.message(
      'Please re-enter the new password for your account!',
      name: 'pleaseReEnterTheNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully changed your password!\nLog in to use the service.`
  String get changedPasswordSucceed {
    return Intl.message(
      'You have successfully changed your password!\nLog in to use the service.',
      name: 'changedPasswordSucceed',
      desc: '',
      args: [],
    );
  }

  /// `Log in now`
  String get loginNow {
    return Intl.message(
      'Log in now',
      name: 'loginNow',
      desc: '',
      args: [],
    );
  }

  /// `{numOfItems} used`
  String numOfItemsUsed(int numOfItems) {
    return Intl.message(
      '$numOfItems used',
      name: 'numOfItemsUsed',
      desc: 'numOfItems',
      args: [numOfItems],
    );
  }

  /// `Only from`
  String get onlyFrom {
    return Intl.message(
      'Only from',
      name: 'onlyFrom',
      desc: '',
      args: [],
    );
  }

  /// `{numOfMoney} đ`
  String vnd(String numOfMoney) {
    return Intl.message(
      '$numOfMoney đ',
      name: 'vnd',
      desc: 'numOfMoney',
      args: [numOfMoney],
    );
  }

  /// `Services`
  String get service {
    return Intl.message(
      'Services',
      name: 'service',
      desc: '',
      args: [],
    );
  }

  /// `View all`
  String get viewAll {
    return Intl.message(
      'View all',
      name: 'viewAll',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get services {
    return Intl.message(
      'Services',
      name: 'services',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get orders {
    return Intl.message(
      'Orders',
      name: 'orders',
      desc: '',
      args: [],
    );
  }

  /// `Chat`
  String get chat {
    return Intl.message(
      'Chat',
      name: 'chat',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `Monday`
  String get monday {
    return Intl.message(
      'Monday',
      name: 'monday',
      desc: '',
      args: [],
    );
  }

  /// `Tuesday`
  String get tuesday {
    return Intl.message(
      'Tuesday',
      name: 'tuesday',
      desc: '',
      args: [],
    );
  }

  /// `Wednesday`
  String get wednesday {
    return Intl.message(
      'Wednesday',
      name: 'wednesday',
      desc: '',
      args: [],
    );
  }

  /// `Thursday`
  String get thursday {
    return Intl.message(
      'Thursday',
      name: 'thursday',
      desc: '',
      args: [],
    );
  }

  /// `Friday`
  String get friday {
    return Intl.message(
      'Friday',
      name: 'friday',
      desc: '',
      args: [],
    );
  }

  /// `Saturday`
  String get saturday {
    return Intl.message(
      'Saturday',
      name: 'saturday',
      desc: '',
      args: [],
    );
  }

  /// `Sunday`
  String get sunday {
    return Intl.message(
      'Sunday',
      name: 'sunday',
      desc: '',
      args: [],
    );
  }

  /// `Price List`
  String get priceList {
    return Intl.message(
      'Price List',
      name: 'priceList',
      desc: '',
      args: [],
    );
  }

  /// `{time} minutes:`
  String numOfMinutes(int time) {
    return Intl.message(
      '$time minutes:',
      name: 'numOfMinutes',
      desc: 'time',
      args: [time],
    );
  }

  /// `Promotion`
  String get promotion {
    return Intl.message(
      'Promotion',
      name: 'promotion',
      desc: '',
      args: [],
    );
  }

  /// `Small Savings Add Up`
  String get savingTitle {
    return Intl.message(
      'Small Savings Add Up',
      name: 'savingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Lucky Spin`
  String get luckyDrawTitle {
    return Intl.message(
      'Lucky Spin',
      name: 'luckyDrawTitle',
      desc: '',
      args: [],
    );
  }

  /// `Customer Reviews`
  String get customerReview {
    return Intl.message(
      'Customer Reviews',
      name: 'customerReview',
      desc: '',
      args: [],
    );
  }

  /// `{numOfReviews} reviews`
  String numOfReviews(int numOfReviews) {
    return Intl.message(
      '$numOfReviews reviews',
      name: 'numOfReviews',
      desc: 'numOfReviews',
      args: [numOfReviews],
    );
  }

  /// `See More Comments`
  String get seeMoreComments {
    return Intl.message(
      'See More Comments',
      name: 'seeMoreComments',
      desc: '',
      args: [],
    );
  }

  /// `Selected`
  String get selected {
    return Intl.message(
      'Selected',
      name: 'selected',
      desc: '',
      args: [],
    );
  }

  /// `{numOfServices} services`
  String numOfSelectedServices(String numOfServices) {
    return Intl.message(
      '$numOfServices services',
      name: 'numOfSelectedServices',
      desc: 'numOfServices',
      args: [numOfServices],
    );
  }

  /// `Service Hours`
  String get serveTime {
    return Intl.message(
      'Service Hours',
      name: 'serveTime',
      desc: '',
      args: [],
    );
  }

  /// `Order Management`
  String get orderManagement {
    return Intl.message(
      'Order Management',
      name: 'orderManagement',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message(
      'Filter',
      name: 'filter',
      desc: '',
      args: [],
    );
  }

  /// `Clear All`
  String get clearAllFilter {
    return Intl.message(
      'Clear All',
      name: 'clearAllFilter',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get apply {
    return Intl.message(
      'Apply',
      name: 'apply',
      desc: '',
      args: [],
    );
  }

  /// `Time`
  String get time {
    return Intl.message(
      'Time',
      name: 'time',
      desc: '',
      args: [],
    );
  }

  /// `Staff`
  String get staff {
    return Intl.message(
      'Staff',
      name: 'staff',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Order`
  String get cancelOrder {
    return Intl.message(
      'Cancel Order',
      name: 'cancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `Reorder`
  String get reOrder {
    return Intl.message(
      'Reorder',
      name: 'reOrder',
      desc: '',
      args: [],
    );
  }

  /// `Leave a Review`
  String get takeReview {
    return Intl.message(
      'Leave a Review',
      name: 'takeReview',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status {
    return Intl.message(
      'Status',
      name: 'status',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message(
      'All',
      name: 'all',
      desc: '',
      args: [],
    );
  }

  /// `Received`
  String get received {
    return Intl.message(
      'Received',
      name: 'received',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get inProgress {
    return Intl.message(
      'In Progress',
      name: 'inProgress',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get completed {
    return Intl.message(
      'Completed',
      name: 'completed',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get cancelled {
    return Intl.message(
      'Cancelled',
      name: 'cancelled',
      desc: '',
      args: [],
    );
  }

  /// `Reviewed`
  String get reviewed {
    return Intl.message(
      'Reviewed',
      name: 'reviewed',
      desc: '',
      args: [],
    );
  }

  /// `Ordered`
  String get ordered {
    return Intl.message(
      'Ordered',
      name: 'ordered',
      desc: '',
      args: [],
    );
  }

  /// `Order Details`
  String get orderDetail {
    return Intl.message(
      'Order Details',
      name: 'orderDetail',
      desc: '',
      args: [],
    );
  }

  /// `Order Information`
  String get orderInfo {
    return Intl.message(
      'Order Information',
      name: 'orderInfo',
      desc: '',
      args: [],
    );
  }

  /// `Order Code`
  String get orderCode {
    return Intl.message(
      'Order Code',
      name: 'orderCode',
      desc: '',
      args: [],
    );
  }

  /// `Order Time`
  String get orderTime {
    return Intl.message(
      'Order Time',
      name: 'orderTime',
      desc: '',
      args: [],
    );
  }

  /// `View Order Journey`
  String get viewOrderJourney {
    return Intl.message(
      'View Order Journey',
      name: 'viewOrderJourney',
      desc: '',
      args: [],
    );
  }

  /// `Order Journey`
  String get orderJourney {
    return Intl.message(
      'Order Journey',
      name: 'orderJourney',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message(
      'Address',
      name: 'address',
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

  /// `Payment Details`
  String get paymentDetail {
    return Intl.message(
      'Payment Details',
      name: 'paymentDetail',
      desc: '',
      args: [],
    );
  }

  /// `Total Service Fees`
  String get servicePrice {
    return Intl.message(
      'Total Service Fees',
      name: 'servicePrice',
      desc: '',
      args: [],
    );
  }

  /// `Promotion`
  String get promotionPrice {
    return Intl.message(
      'Promotion',
      name: 'promotionPrice',
      desc: '',
      args: [],
    );
  }

  /// `Surcharge`
  String get surchargePrice {
    return Intl.message(
      'Surcharge',
      name: 'surchargePrice',
      desc: '',
      args: [],
    );
  }

  /// `Total Payment`
  String get totalPrice {
    return Intl.message(
      'Total Payment',
      name: 'totalPrice',
      desc: '',
      args: [],
    );
  }

  /// `Chat with Technician`
  String get chatWithKTV {
    return Intl.message(
      'Chat with Technician',
      name: 'chatWithKTV',
      desc: '',
      args: [],
    );
  }

  /// `Complain About This Order`
  String get complainAboutOrder {
    return Intl.message(
      'Complain About This Order',
      name: 'complainAboutOrder',
      desc: '',
      args: [],
    );
  }

  /// `Order Confirmation`
  String get orderConfirm {
    return Intl.message(
      'Order Confirmation',
      name: 'orderConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Technician Received the Order`
  String get technicianReceived {
    return Intl.message(
      'Technician Received the Order',
      name: 'technicianReceived',
      desc: '',
      args: [],
    );
  }

  /// `Technician In Progress`
  String get technicianInProgressed {
    return Intl.message(
      'Technician In Progress',
      name: 'technicianInProgressed',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to cancel this order?`
  String get areUSureCancelOrder {
    return Intl.message(
      'Are you sure you want to cancel this order?',
      name: 'areUSureCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueCancelOrder {
    return Intl.message(
      'Continue',
      name: 'continueCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get back {
    return Intl.message(
      'Back',
      name: 'back',
      desc: '',
      args: [],
    );
  }

  /// `Back to Home`
  String get backToHome {
    return Intl.message(
      'Back to Home',
      name: 'backToHome',
      desc: '',
      args: [],
    );
  }

  /// `View Order`
  String get viewOrder {
    return Intl.message(
      'View Order',
      name: 'viewOrder',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Order`
  String get cancelOrderForm {
    return Intl.message(
      'Cancel Order',
      name: 'cancelOrderForm',
      desc: '',
      args: [],
    );
  }

  /// `Reason for Cancellation`
  String get cancelOrderReason {
    return Intl.message(
      'Reason for Cancellation',
      name: 'cancelOrderReason',
      desc: '',
      args: [],
    );
  }

  /// `Urgent`
  String get urgent {
    return Intl.message(
      'Urgent',
      name: 'urgent',
      desc: '',
      args: [],
    );
  }

  /// `Don't Want to Use This Service Anymore`
  String get dontWannaUseService {
    return Intl.message(
      'Don\'t Want to Use This Service Anymore',
      name: 'dontWannaUseService',
      desc: '',
      args: [],
    );
  }

  /// `Need to Change Service/Coupon`
  String get changeCoupon {
    return Intl.message(
      'Need to Change Service/Coupon',
      name: 'changeCoupon',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get other {
    return Intl.message(
      'Other',
      name: 'other',
      desc: '',
      args: [],
    );
  }

  /// `Details of the Issue`
  String get reasonDetail {
    return Intl.message(
      'Details of the Issue',
      name: 'reasonDetail',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Order Cancellation`
  String get confirmCancelOrder {
    return Intl.message(
      'Confirm Order Cancellation',
      name: 'confirmCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully canceled this order!\nThe amount paid will be refunded to your Family Health wallet within 24 working hours!`
  String get cancelOrderSucceed {
    return Intl.message(
      'You have successfully canceled this order!\nThe amount paid will be refunded to your Family Health wallet within 24 working hours!',
      name: 'cancelOrderSucceed',
      desc: '',
      args: [],
    );
  }

  /// `Order Completed`
  String get completedOrder {
    return Intl.message(
      'Order Completed',
      name: 'completedOrder',
      desc: '',
      args: [],
    );
  }

  /// `Total Amount`
  String get totalAmount {
    return Intl.message(
      'Total Amount',
      name: 'totalAmount',
      desc: '',
      args: [],
    );
  }

  /// `Pay`
  String get pay {
    return Intl.message(
      'Pay',
      name: 'pay',
      desc: '',
      args: [],
    );
  }

  /// `Select Promotion`
  String get selectPromotion {
    return Intl.message(
      'Select Promotion',
      name: 'selectPromotion',
      desc: '',
      args: [],
    );
  }

  /// `Change Payment Method`
  String get changePaymentMethod {
    return Intl.message(
      'Change Payment Method',
      name: 'changePaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `For pre-orders (more than 3 days ahead of the current date), a deposit of {percent} on the total payment is required.`
  String depositForPreOrder(String percent) {
    return Intl.message(
      'For pre-orders (more than 3 days ahead of the current date), a deposit of $percent on the total payment is required.',
      name: 'depositForPreOrder',
      desc: '% deposit',
      args: [percent],
    );
  }

  /// `Payment in advance required`
  String get paymentInAdvanceRequired {
    return Intl.message(
      'Payment in advance required',
      name: 'paymentInAdvanceRequired',
      desc: '',
      args: [],
    );
  }

  /// `Voucher`
  String get voucher {
    return Intl.message(
      'Voucher',
      name: 'voucher',
      desc: '',
      args: [],
    );
  }

  /// `Choose`
  String get choose {
    return Intl.message(
      'Choose',
      name: 'choose',
      desc: '',
      args: [],
    );
  }

  /// `Add Payment Method`
  String get addNewPaymentMethod {
    return Intl.message(
      'Add Payment Method',
      name: 'addNewPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Choose Payment Method`
  String get choosePaymentMethod {
    return Intl.message(
      'Choose Payment Method',
      name: 'choosePaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Bank`
  String get bank {
    return Intl.message(
      'Bank',
      name: 'bank',
      desc: '',
      args: [],
    );
  }

  /// `Cardholder Name`
  String get cardholderName {
    return Intl.message(
      'Cardholder Name',
      name: 'cardholderName',
      desc: '',
      args: [],
    );
  }

  /// `Account Number`
  String get cardAccountNumber {
    return Intl.message(
      'Account Number',
      name: 'cardAccountNumber',
      desc: '',
      args: [],
    );
  }

  /// `Service Used Time`
  String get serviceUsedTime {
    return Intl.message(
      'Service Used Time',
      name: 'serviceUsedTime',
      desc: '',
      args: [],
    );
  }

  /// `Select Calendar`
  String get selectCalendar {
    return Intl.message(
      'Select Calendar',
      name: 'selectCalendar',
      desc: '',
      args: [],
    );
  }

  /// `For technicians more than {distance} away, an additional charge of {price} will be applied`
  String additionalChargeFree(String distance, String price) {
    return Intl.message(
      'For technicians more than $distance away, an additional charge of $price will be applied',
      name: 'additionalChargeFree',
      desc: '% deposit',
      args: [distance, price],
    );
  }

  /// `Cash Payment`
  String get cashPayment {
    return Intl.message(
      'Cash Payment',
      name: 'cashPayment',
      desc: '',
      args: [],
    );
  }

  /// `Pay After Using the Service`
  String get payAfterUsingTheService {
    return Intl.message(
      'Pay After Using the Service',
      name: 'payAfterUsingTheService',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Order`
  String get confirmPayment {
    return Intl.message(
      'Confirm Order',
      name: 'confirmPayment',
      desc: '',
      args: [],
    );
  }

  /// `Cart`
  String get cart {
    return Intl.message(
      'Cart',
      name: 'cart',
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
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'vi'),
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

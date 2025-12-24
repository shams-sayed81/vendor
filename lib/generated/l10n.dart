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

  /// `Required Field `
  String get requiredField {
    return Intl.message(
      'Required Field ',
      name: 'requiredField',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back`
  String get welcomeBack {
    return Intl.message(
      'Welcome Back',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email and password`
  String get enterEmailPassword {
    return Intl.message(
      'Enter your email and password',
      name: 'enterEmailPassword',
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

  /// `Sign In`
  String get login {
    return Intl.message('Sign In', name: 'login', desc: '', args: []);
  }

  /// `Enter your password`
  String get enterYourPassword {
    return Intl.message(
      'Enter your password',
      name: 'enterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Or continue with`
  String get orContinueWith {
    return Intl.message(
      'Or continue with',
      name: 'orContinueWith',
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

  /// `Sign up`
  String get signUp {
    return Intl.message('Sign up', name: 'signUp', desc: '', args: []);
  }

  /// `I agree to the Terms of Service and Privacy Policy.`
  String get agreeTerms {
    return Intl.message(
      'I agree to the Terms of Service and Privacy Policy.',
      name: 'agreeTerms',
      desc: '',
      args: [],
    );
  }

  /// `Create New Account`
  String get createAccount {
    return Intl.message(
      'Create New Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Personal Info`
  String get personalInfo {
    return Intl.message(
      'Personal Info',
      name: 'personalInfo',
      desc: '',
      args: [],
    );
  }

  /// `Account Setup`
  String get accountSetup {
    return Intl.message(
      'Account Setup',
      name: 'accountSetup',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation`
  String get confirmation {
    return Intl.message(
      'Confirmation',
      name: 'confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Full Name (English) *`
  String get fullNameEn {
    return Intl.message(
      'Full Name (English) *',
      name: 'fullNameEn',
      desc: '',
      args: [],
    );
  }

  /// `Full Name in Arabic – Optional`
  String get fullNameArOptional {
    return Intl.message(
      'Full Name in Arabic – Optional',
      name: 'fullNameArOptional',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number *`
  String get phoneNumber {
    return Intl.message(
      'Phone Number *',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `+966 5X XXX XXXX`
  String get phoneNumberHint {
    return Intl.message(
      '+966 5X XXX XXXX',
      name: 'phoneNumberHint',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueText {
    return Intl.message('Continue', name: 'continueText', desc: '', args: []);
  }

  /// `Back`
  String get backText {
    return Intl.message('Back', name: 'backText', desc: '', args: []);
  }

  /// `Review & Confirm`
  String get reviewConfirm {
    return Intl.message(
      'Review & Confirm',
      name: 'reviewConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Review your information before creating the account`
  String get reviewInfoDesc {
    return Intl.message(
      'Review your information before creating the account',
      name: 'reviewInfoDesc',
      desc: '',
      args: [],
    );
  }

  /// `Account Summary`
  String get accountSummary {
    return Intl.message(
      'Account Summary',
      name: 'accountSummary',
      desc: '',
      args: [],
    );
  }

  /// `Create Your Account`
  String get createAccountTitle {
    return Intl.message(
      'Create Your Account',
      name: 'createAccountTitle',
      desc: '',
      args: [],
    );
  }

  /// `Join the MarketPro community today`
  String get joinCommunity {
    return Intl.message(
      'Join the MarketPro community today',
      name: 'joinCommunity',
      desc: '',
      args: [],
    );
  }

  /// `Why MarketPro?`
  String get whyMarketPro {
    return Intl.message(
      'Why MarketPro?',
      name: 'whyMarketPro',
      desc: '',
      args: [],
    );
  }

  /// `Thousands of Products`
  String get thousandsOfProducts {
    return Intl.message(
      'Thousands of Products',
      name: 'thousandsOfProducts',
      desc: '',
      args: [],
    );
  }

  /// `Shop from 3 specialized sellers`
  String get shopFromSellers {
    return Intl.message(
      'Shop from 3 specialized sellers',
      name: 'shopFromSellers',
      desc: '',
      args: [],
    );
  }

  /// `Secure Shopping`
  String get secureShopping {
    return Intl.message(
      'Secure Shopping',
      name: 'secureShopping',
      desc: '',
      args: [],
    );
  }

  /// `100% secure & protected orders`
  String get secureProtectedOrders {
    return Intl.message(
      '100% secure & protected orders',
      name: 'secureProtectedOrders',
      desc: '',
      args: [],
    );
  }

  /// `Joint Orders`
  String get jointOrders {
    return Intl.message(
      'Joint Orders',
      name: 'jointOrders',
      desc: '',
      args: [],
    );
  }

  /// `Order from multiple sellers at once`
  String get orderMultipleSellers {
    return Intl.message(
      'Order from multiple sellers at once',
      name: 'orderMultipleSellers',
      desc: '',
      args: [],
    );
  }

  /// `Arabic & English`
  String get arabicEnglish {
    return Intl.message(
      'Arabic & English',
      name: 'arabicEnglish',
      desc: '',
      args: [],
    );
  }

  /// `Full bilingual platform support`
  String get fullBilingualSupport {
    return Intl.message(
      'Full bilingual platform support',
      name: 'fullBilingualSupport',
      desc: '',
      args: [],
    );
  }

  /// `Your data is safe with us`
  String get dataSafe {
    return Intl.message(
      'Your data is safe with us',
      name: 'dataSafe',
      desc: '',
      args: [],
    );
  }

  /// `We use advanced encryption to protect your personal information. We never share your data with third parties.`
  String get dataSafeDesc {
    return Intl.message(
      'We use advanced encryption to protect your personal information. We never share your data with third parties.',
      name: 'dataSafeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Sign In to Your Account`
  String get signInToYourAccount {
    return Intl.message(
      'Sign In to Your Account',
      name: 'signInToYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Weak`
  String get weak {
    return Intl.message('Weak', name: 'weak', desc: '', args: []);
  }

  /// `Fair`
  String get fair {
    return Intl.message('Fair', name: 'fair', desc: '', args: []);
  }

  /// `Good`
  String get good {
    return Intl.message('Good', name: 'good', desc: '', args: []);
  }

  /// `Strong`
  String get strong {
    return Intl.message('Strong', name: 'strong', desc: '', args: []);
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

  /// `name@example.com`
  String get emailHint {
    return Intl.message(
      'name@example.com',
      name: 'emailHint',
      desc: '',
      args: [],
    );
  }

  /// `Create a strong password`
  String get passwordHint {
    return Intl.message(
      'Create a strong password',
      name: 'passwordHint',
      desc: '',
      args: [],
    );
  }

  /// `مثال: أحمد علي`
  String get arabicNameHint {
    return Intl.message(
      'مثال: أحمد علي',
      name: 'arabicNameHint',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Ahmed Ali`
  String get englishNameHint {
    return Intl.message(
      'e.g. Ahmed Ali',
      name: 'englishNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Account Type`
  String get accountType {
    return Intl.message(
      'Account Type',
      name: 'accountType',
      desc: '',
      args: [],
    );
  }

  /// `Customer`
  String get customer {
    return Intl.message('Customer', name: 'customer', desc: '', args: []);
  }

  /// `Please enter a valid email`
  String get invalidEmail {
    return Intl.message(
      'Please enter a valid email',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get passwordTooShort {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'passwordTooShort',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDontMatch {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDontMatch',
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

  /// `Sign In`
  String get signIn {
    return Intl.message('Sign In', name: 'signIn', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Library`
  String get library {
    return Intl.message('Library', name: 'library', desc: '', args: []);
  }

  /// `Cart`
  String get cart {
    return Intl.message('Cart', name: 'cart', desc: '', args: []);
  }

  /// `My Library`
  String get myLibrary {
    return Intl.message('My Library', name: 'myLibrary', desc: '', args: []);
  }

  /// `profile`
  String get profile {
    return Intl.message('profile', name: 'profile', desc: '', args: []);
  }

  /// `Featured Books`
  String get featuredBooks {
    return Intl.message(
      'Featured Books',
      name: 'featuredBooks',
      desc: '',
      args: [],
    );
  }

  /// `New Arrivals`
  String get newArrivals {
    return Intl.message(
      'New Arrivals',
      name: 'newArrivals',
      desc: '',
      args: [],
    );
  }

  /// `Best Sellers`
  String get bestSellers {
    return Intl.message(
      'Best Sellers',
      name: 'bestSellers',
      desc: '',
      args: [],
    );
  }

  /// `Al-Mashreq`
  String get appName {
    return Intl.message('Al-Mashreq', name: 'appName', desc: '', args: []);
  }

  /// `Discover your next great read`
  String get tagline {
    return Intl.message(
      'Discover your next great read',
      name: 'tagline',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Search books, authors...`
  String get searchHint {
    return Intl.message(
      'Search books, authors...',
      name: 'searchHint',
      desc: '',
      args: [],
    );
  }

  /// `Fiction`
  String get fiction {
    return Intl.message('Fiction', name: 'fiction', desc: '', args: []);
  }

  /// `Non-Fiction`
  String get nonFiction {
    return Intl.message('Non-Fiction', name: 'nonFiction', desc: '', args: []);
  }

  /// `Technology`
  String get technology {
    return Intl.message('Technology', name: 'technology', desc: '', args: []);
  }

  /// `Science`
  String get science {
    return Intl.message('Science', name: 'science', desc: '', args: []);
  }

  /// `History`
  String get history {
    return Intl.message('History', name: 'history', desc: '', args: []);
  }

  /// `Biography`
  String get biography {
    return Intl.message('Biography', name: 'biography', desc: '', args: []);
  }

  /// `Business`
  String get business {
    return Intl.message('Business', name: 'business', desc: '', args: []);
  }

  /// `Self-Help`
  String get selfHelp {
    return Intl.message('Self-Help', name: 'selfHelp', desc: '', args: []);
  }

  /// `Book Details`
  String get book_details {
    return Intl.message(
      'Book Details',
      name: 'book_details',
      desc: '',
      args: [],
    );
  }

  /// `Pages`
  String get pages {
    return Intl.message('Pages', name: 'pages', desc: '', args: []);
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Preview`
  String get preview {
    return Intl.message('Preview', name: 'preview', desc: '', args: []);
  }

  /// `Reviews`
  String get reviews {
    return Intl.message('Reviews', name: 'reviews', desc: '', args: []);
  }

  /// `Publisher`
  String get publisher {
    return Intl.message('Publisher', name: 'publisher', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Format`
  String get format {
    return Intl.message('Format', name: 'format', desc: '', args: []);
  }

  /// `English`
  String get language_english {
    return Intl.message(
      'English',
      name: 'language_english',
      desc: '',
      args: [],
    );
  }

  /// `Added to favorites`
  String get added_to_favorites {
    return Intl.message(
      'Added to favorites',
      name: 'added_to_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Removed from favorites`
  String get removed_from_favorites {
    return Intl.message(
      'Removed from favorites',
      name: 'removed_from_favorites',
      desc: '',
      args: [],
    );
  }

  /// `Sample Preview`
  String get sample_preview {
    return Intl.message(
      'Sample Preview',
      name: 'sample_preview',
      desc: '',
      args: [],
    );
  }

  /// `Read the first chapter to get a feel for this book`
  String get read_first_chapter {
    return Intl.message(
      'Read the first chapter to get a feel for this book',
      name: 'read_first_chapter',
      desc: '',
      args: [],
    );
  }

  /// `Read Sample`
  String get read_sample {
    return Intl.message('Read Sample', name: 'read_sample', desc: '', args: []);
  }

  /// `Add to Cart`
  String get add_to_cart {
    return Intl.message('Add to Cart', name: 'add_to_cart', desc: '', args: []);
  }

  /// `Buy Now`
  String get buy_now {
    return Intl.message('Buy Now', name: 'buy_now', desc: '', args: []);
  }

  /// `Shopping Cart`
  String get shopping_cart {
    return Intl.message(
      'Shopping Cart',
      name: 'shopping_cart',
      desc: '',
      args: [],
    );
  }

  /// `Your cart is empty`
  String get your_cart_is_empty {
    return Intl.message(
      'Your cart is empty',
      name: 'your_cart_is_empty',
      desc: '',
      args: [],
    );
  }

  /// `Discover amazing books and add them to your cart to get started`
  String get empty_cart_description {
    return Intl.message(
      'Discover amazing books and add them to your cart to get started',
      name: 'empty_cart_description',
      desc: '',
      args: [],
    );
  }

  /// `start shopping`
  String get start_shopping {
    return Intl.message(
      'start shopping',
      name: 'start_shopping',
      desc: '',
      args: [],
    );
  }

  /// `Order Summary`
  String get order_summary {
    return Intl.message(
      'Order Summary',
      name: 'order_summary',
      desc: '',
      args: [],
    );
  }

  /// `Subtotal`
  String get subtotal {
    return Intl.message('Subtotal', name: 'subtotal', desc: '', args: []);
  }

  /// `Tax`
  String get tax {
    return Intl.message('Tax', name: 'tax', desc: '', args: []);
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Secure Checkout`
  String get secure_checkout {
    return Intl.message(
      'Secure Checkout',
      name: 'secure_checkout',
      desc: '',
      args: [],
    );
  }

  /// `Promo Code`
  String get promo_code {
    return Intl.message('Promo Code', name: 'promo_code', desc: '', args: []);
  }

  /// `Apply`
  String get apply {
    return Intl.message('Apply', name: 'apply', desc: '', args: []);
  }

  /// `Enter Promo Code`
  String get enter_promo_code {
    return Intl.message(
      'Enter Promo Code',
      name: 'enter_promo_code',
      desc: '',
      args: [],
    );
  }

  /// `Item`
  String get item {
    return Intl.message('Item', name: 'item', desc: '', args: []);
  }

  /// `Coupon Applied`
  String get coupon_applied {
    return Intl.message(
      'Coupon Applied',
      name: 'coupon_applied',
      desc: '',
      args: [],
    );
  }

  /// `Coupon Removed`
  String get coupon_removed {
    return Intl.message(
      'Coupon Removed',
      name: 'coupon_removed',
      desc: '',
      args: [],
    );
  }

  /// `To Free Shipping`
  String get to_free_shipping {
    return Intl.message(
      'To Free Shipping',
      name: 'to_free_shipping',
      desc: '',
      args: [],
    );
  }

  /// `Free Shipping`
  String get free_shipping {
    return Intl.message(
      'Free Shipping',
      name: 'free_shipping',
      desc: '',
      args: [],
    );
  }

  /// `My Profile`
  String get my_profile {
    return Intl.message('My Profile', name: 'my_profile', desc: '', args: []);
  }

  /// `Books`
  String get books {
    return Intl.message('Books', name: 'books', desc: '', args: []);
  }

  /// `Reading`
  String get reading {
    return Intl.message('Reading', name: 'reading', desc: '', args: []);
  }

  /// `Finished`
  String get finished {
    return Intl.message('Finished', name: 'finished', desc: '', args: []);
  }

  /// `Account Settings`
  String get accountSettings {
    return Intl.message(
      'Account Settings',
      name: 'accountSettings',
      desc: '',
      args: [],
    );
  }

  /// `Update your personal information`
  String get updateInfo {
    return Intl.message(
      'Update your personal information',
      name: 'updateInfo',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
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

  /// `Update your password to keep your account secure`
  String get updatePasswordDesc {
    return Intl.message(
      'Update your password to keep your account secure',
      name: 'updatePasswordDesc',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get currentPassword {
    return Intl.message(
      'Current Password',
      name: 'currentPassword',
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

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Order History`
  String get orderHistory {
    return Intl.message(
      'Order History',
      name: 'orderHistory',
      desc: '',
      args: [],
    );
  }

  /// `View your past purchases`
  String get orderHistoryDesc {
    return Intl.message(
      'View your past purchases',
      name: 'orderHistoryDesc',
      desc: '',
      args: [],
    );
  }

  /// `App Settings`
  String get appSettings {
    return Intl.message(
      'App Settings',
      name: 'appSettings',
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

  /// `Receive push notifications`
  String get notificationsDesc {
    return Intl.message(
      'Receive push notifications',
      name: 'notificationsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get darkMode {
    return Intl.message('Dark Mode', name: 'darkMode', desc: '', args: []);
  }

  /// `Toggle dark theme`
  String get darkModeDesc {
    return Intl.message(
      'Toggle dark theme',
      name: 'darkModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Choose your preferred language`
  String get text {
    return Intl.message(
      'Choose your preferred language',
      name: 'text',
      desc: '',
      args: [],
    );
  }

  /// `BookStore`
  String get bookStore {
    return Intl.message('BookStore', name: 'bookStore', desc: '', args: []);
  }

  /// `Search your library`
  String get searchYourLibrary {
    return Intl.message(
      'Search your library',
      name: 'searchYourLibrary',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message('Filter', name: 'filter', desc: '', args: []);
  }

  /// `Downloaded`
  String get downloaded {
    return Intl.message('Downloaded', name: 'downloaded', desc: '', args: []);
  }

  /// `Help & Support`
  String get helpSupport {
    return Intl.message(
      'Help & Support',
      name: 'helpSupport',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Service`
  String get termsOfService {
    return Intl.message(
      'Terms of Service',
      name: 'termsOfService',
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

  /// `About Al-Mashreq`
  String get aboutAlmashreq {
    return Intl.message(
      'About Al-Mashreq',
      name: 'aboutAlmashreq',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Dashboard`
  String get dashboard {
    return Intl.message('Dashboard', name: 'dashboard', desc: '', args: []);
  }

  /// `Admin Dashboard`
  String get adminDashboard {
    return Intl.message(
      'Admin Dashboard',
      name: 'adminDashboard',
      desc: '',
      args: [],
    );
  }

  /// `You have full access to manage the bookstore`
  String get adminAccessDesc {
    return Intl.message(
      'You have full access to manage the bookstore',
      name: 'adminAccessDesc',
      desc: '',
      args: [],
    );
  }

  /// `Total Revenue`
  String get totalRevenue {
    return Intl.message(
      'Total Revenue',
      name: 'totalRevenue',
      desc: '',
      args: [],
    );
  }

  /// `Total Users`
  String get totalUsers {
    return Intl.message('Total Users', name: 'totalUsers', desc: '', args: []);
  }

  /// `Total Books`
  String get totalBooks {
    return Intl.message('Total Books', name: 'totalBooks', desc: '', args: []);
  }

  /// `Total Sales`
  String get totalSales {
    return Intl.message('Total Sales', name: 'totalSales', desc: '', args: []);
  }

  /// `Revenue Analytics`
  String get revenueAnalytics {
    return Intl.message(
      'Revenue Analytics',
      name: 'revenueAnalytics',
      desc: '',
      args: [],
    );
  }

  /// `Manage Books`
  String get manageBooks {
    return Intl.message(
      'Manage Books',
      name: 'manageBooks',
      desc: '',
      args: [],
    );
  }

  /// `Manage Categories`
  String get manageCategories {
    return Intl.message(
      'Manage Categories',
      name: 'manageCategories',
      desc: '',
      args: [],
    );
  }

  /// `User Management`
  String get userManagement {
    return Intl.message(
      'User Management',
      name: 'userManagement',
      desc: '',
      args: [],
    );
  }

  /// `View Payment Analytics`
  String get viewPaymentAnalytics {
    return Intl.message(
      'View Payment Analytics',
      name: 'viewPaymentAnalytics',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Add New Book`
  String get addNewBook {
    return Intl.message('Add New Book', name: 'addNewBook', desc: '', args: []);
  }

  /// `Edit Book`
  String get editBook {
    return Intl.message('Edit Book', name: 'editBook', desc: '', args: []);
  }

  /// `Update book details`
  String get updateBookDetails {
    return Intl.message(
      'Update book details',
      name: 'updateBookDetails',
      desc: '',
      args: [],
    );
  }

  /// `Book Title`
  String get bookTitle {
    return Intl.message('Book Title', name: 'bookTitle', desc: '', args: []);
  }

  /// `Author`
  String get author {
    return Intl.message('Author', name: 'author', desc: '', args: []);
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `Category`
  String get category {
    return Intl.message('Category', name: 'category', desc: '', args: []);
  }

  /// `Upload eBook files`
  String get uploadEbookFiles {
    return Intl.message(
      'Upload eBook files',
      name: 'uploadEbookFiles',
      desc: '',
      args: [],
    );
  }

  /// `Choose File`
  String get chooseFile {
    return Intl.message('Choose File', name: 'chooseFile', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Fill in the book information`
  String get fillBookInfo {
    return Intl.message(
      'Fill in the book information',
      name: 'fillBookInfo',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Note: Files will be securely stored and made available to users after purchase. Unlimited storage - upload files of any size.`
  String get noteFilesStored {
    return Intl.message(
      'Note: Files will be securely stored and made available to users after purchase. Unlimited storage - upload files of any size.',
      name: 'noteFilesStored',
      desc: '',
      args: [],
    );
  }

  /// `Rate`
  String get rate {
    return Intl.message('Rate', name: 'rate', desc: '', args: []);
  }

  /// `Discount`
  String get discount {
    return Intl.message('Discount', name: 'discount', desc: '', args: []);
  }

  /// `Cover Image`
  String get cover_image {
    return Intl.message('Cover Image', name: 'cover_image', desc: '', args: []);
  }

  /// `Categories Management`
  String get categories_management {
    return Intl.message(
      'Categories Management',
      name: 'categories_management',
      desc: '',
      args: [],
    );
  }

  /// `Revenue Analytics`
  String get revenue_analytics {
    return Intl.message(
      'Revenue Analytics',
      name: 'revenue_analytics',
      desc: '',
      args: [],
    );
  }

  /// `Edit Book`
  String get edit_book {
    return Intl.message('Edit Book', name: 'edit_book', desc: '', args: []);
  }

  /// `Update Category Details`
  String get update_category_details {
    return Intl.message(
      'Update Category Details',
      name: 'update_category_details',
      desc: '',
      args: [],
    );
  }

  /// `Category Name`
  String get category_name {
    return Intl.message(
      'Category Name',
      name: 'category_name',
      desc: '',
      args: [],
    );
  }

  /// `Category Icon`
  String get category_icon {
    return Intl.message(
      'Category Icon',
      name: 'category_icon',
      desc: '',
      args: [],
    );
  }

  /// `Edit Category`
  String get edit_category {
    return Intl.message(
      'Edit Category',
      name: 'edit_category',
      desc: '',
      args: [],
    );
  }

  /// `Add Category`
  String get add_category {
    return Intl.message(
      'Add Category',
      name: 'add_category',
      desc: '',
      args: [],
    );
  }

  /// `Payment Analytics`
  String get payment_analytics {
    return Intl.message(
      'Payment Analytics',
      name: 'payment_analytics',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today {
    return Intl.message('Today', name: 'today', desc: '', args: []);
  }

  /// `Month`
  String get month {
    return Intl.message('Month', name: 'month', desc: '', args: []);
  }

  /// `Year`
  String get year {
    return Intl.message('Year', name: 'year', desc: '', args: []);
  }

  /// `Daily`
  String get daily {
    return Intl.message('Daily', name: 'daily', desc: '', args: []);
  }

  /// `Monthly`
  String get monthly {
    return Intl.message('Monthly', name: 'monthly', desc: '', args: []);
  }

  /// `Yearly`
  String get yearly {
    return Intl.message('Yearly', name: 'yearly', desc: '', args: []);
  }

  /// `Earnings Overview`
  String get earnings_overview {
    return Intl.message(
      'Earnings Overview',
      name: 'earnings_overview',
      desc: '',
      args: [],
    );
  }

  /// `By Category`
  String get by_category {
    return Intl.message('By Category', name: 'by_category', desc: '', args: []);
  }

  /// `By Book`
  String get by_book {
    return Intl.message('By Book', name: 'by_book', desc: '', args: []);
  }

  /// `Recent`
  String get recent {
    return Intl.message('Recent', name: 'recent', desc: '', args: []);
  }

  /// `Category Earnings`
  String get category_earnings {
    return Intl.message(
      'Category Earnings',
      name: 'category_earnings',
      desc: '',
      args: [],
    );
  }

  /// `Book Earnings`
  String get book_earnings {
    return Intl.message(
      'Book Earnings',
      name: 'book_earnings',
      desc: '',
      args: [],
    );
  }

  /// `Recent Payments`
  String get recent_payments {
    return Intl.message(
      'Recent Payments',
      name: 'recent_payments',
      desc: '',
      args: [],
    );
  }

  /// `Export`
  String get export {
    return Intl.message('Export', name: 'export', desc: '', args: []);
  }

  /// `AI Assistant`
  String get ai_assistant {
    return Intl.message(
      'AI Assistant',
      name: 'ai_assistant',
      desc: '',
      args: [],
    );
  }

  /// `Ask me about any book`
  String get ask_me_about_any_book {
    return Intl.message(
      'Ask me about any book',
      name: 'ask_me_about_any_book',
      desc: '',
      args: [],
    );
  }

  /// `Read Now`
  String get read_now {
    return Intl.message('Read Now', name: 'read_now', desc: '', args: []);
  }

  /// `Add to Library`
  String get add_to_library {
    return Intl.message(
      'Add to Library',
      name: 'add_to_library',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Previous`
  String get previous {
    return Intl.message('Previous', name: 'previous', desc: '', args: []);
  }

  /// `Choose your plan`
  String get choose_your_plan {
    return Intl.message(
      'Choose your plan',
      name: 'choose_your_plan',
      desc: '',
      args: [],
    );
  }

  /// `Invest in Your Knowledge`
  String get invest_in_your_knowledge {
    return Intl.message(
      'Invest in Your Knowledge',
      name: 'invest_in_your_knowledge',
      desc: '',
      args: [],
    );
  }

  /// `Get unlimited access to Al-Mashreq library`
  String get unlimited_access_library {
    return Intl.message(
      'Get unlimited access to Al-Mashreq library',
      name: 'unlimited_access_library',
      desc: '',
      args: [],
    );
  }

  /// `Premium Monthly`
  String get premium_monthly {
    return Intl.message(
      'Premium Monthly',
      name: 'premium_monthly',
      desc: '',
      args: [],
    );
  }

  /// `BEST SELLER`
  String get best_seller {
    return Intl.message('BEST SELLER', name: 'best_seller', desc: '', args: []);
  }

  /// `Unlimited reading of all books`
  String get unlimited_reading {
    return Intl.message(
      'Unlimited reading of all books',
      name: 'unlimited_reading',
      desc: '',
      args: [],
    );
  }

  /// `Download books for offline reading`
  String get offline_download {
    return Intl.message(
      'Download books for offline reading',
      name: 'offline_download',
      desc: '',
      args: [],
    );
  }

  /// `Customize reading experience`
  String get customize_reading {
    return Intl.message(
      'Customize reading experience',
      name: 'customize_reading',
      desc: '',
      args: [],
    );
  }

  /// `No advertisements`
  String get no_ads {
    return Intl.message(
      'No advertisements',
      name: 'no_ads',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe now`
  String get subscribe_now {
    return Intl.message(
      'Subscribe now',
      name: 'subscribe_now',
      desc: '',
      args: [],
    );
  }

  /// `Payment`
  String get payment {
    return Intl.message('Payment', name: 'payment', desc: '', args: []);
  }

  /// `Select Payment Method`
  String get select_payment_method {
    return Intl.message(
      'Select Payment Method',
      name: 'select_payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Pay`
  String get pay {
    return Intl.message('Pay', name: 'pay', desc: '', args: []);
  }

  /// `10 EGP / Month`
  String get price_per_month {
    return Intl.message(
      '10 EGP / Month',
      name: 'price_per_month',
      desc: '',
      args: [],
    );
  }

  /// `Cancel subscription anytime`
  String get cancel_subscription_anytime {
    return Intl.message(
      'Cancel subscription anytime',
      name: 'cancel_subscription_anytime',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe now - 10 EGP/mo`
  String get subscribe_now_price {
    return Intl.message(
      'Subscribe now - 10 EGP/mo',
      name: 'subscribe_now_price',
      desc: '',
      args: [],
    );
  }

  /// `Free Plan`
  String get free_plan {
    return Intl.message('Free Plan', name: 'free_plan', desc: '', args: []);
  }

  /// `Limited access - 1st page only`
  String get limited_access {
    return Intl.message(
      'Limited access - 1st page only',
      name: 'limited_access',
      desc: '',
      args: [],
    );
  }

  /// `Comments & Notes`
  String get comments_notes {
    return Intl.message(
      'Comments & Notes',
      name: 'comments_notes',
      desc: '',
      args: [],
    );
  }

  /// `Type your comment...`
  String get type_your_comment {
    return Intl.message(
      'Type your comment...',
      name: 'type_your_comment',
      desc: '',
      args: [],
    );
  }

  /// `Add note to`
  String get add_note_to {
    return Intl.message('Add note to', name: 'add_note_to', desc: '', args: []);
  }

  /// `Page`
  String get page {
    return Intl.message('Page', name: 'page', desc: '', args: []);
  }

  /// `No comments yet`
  String get no_comments_yet {
    return Intl.message(
      'No comments yet',
      name: 'no_comments_yet',
      desc: '',
      args: [],
    );
  }

  /// `No highlights yet`
  String get no_highlights_yet {
    return Intl.message(
      'No highlights yet',
      name: 'no_highlights_yet',
      desc: '',
      args: [],
    );
  }

  /// `Select text to highlight while reading`
  String get select_text_to_highlight {
    return Intl.message(
      'Select text to highlight while reading',
      name: 'select_text_to_highlight',
      desc: '',
      args: [],
    );
  }

  /// `Highlights`
  String get highlights {
    return Intl.message('Highlights', name: 'highlights', desc: '', args: []);
  }

  /// `Reading Settings`
  String get reading_settings {
    return Intl.message(
      'Reading Settings',
      name: 'reading_settings',
      desc: '',
      args: [],
    );
  }

  /// `Display`
  String get display {
    return Intl.message('Display', name: 'display', desc: '', args: []);
  }

  /// `Navigate`
  String get navigate {
    return Intl.message('Navigate', name: 'navigate', desc: '', args: []);
  }

  /// `Font Size`
  String get font_size {
    return Intl.message('Font Size', name: 'font_size', desc: '', args: []);
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Sepia`
  String get sepia {
    return Intl.message('Sepia', name: 'sepia', desc: '', args: []);
  }

  /// `Authors`
  String get authors {
    return Intl.message('Authors', name: 'authors', desc: '', args: []);
  }

  /// `Highest Rated`
  String get highest_rated {
    return Intl.message(
      'Highest Rated',
      name: 'highest_rated',
      desc: '',
      args: [],
    );
  }

  /// `Added to Library`
  String get added_to_library {
    return Intl.message(
      'Added to Library',
      name: 'added_to_library',
      desc: '',
      args: [],
    );
  }

  /// `Removed from Library`
  String get removed_from_library {
    return Intl.message(
      'Removed from Library',
      name: 'removed_from_library',
      desc: '',
      args: [],
    );
  }

  /// `In Library`
  String get in_library {
    return Intl.message('In Library', name: 'in_library', desc: '', args: []);
  }

  /// `User Management`
  String get user_management {
    return Intl.message(
      'User Management',
      name: 'user_management',
      desc: '',
      args: [],
    );
  }

  /// `Manage users, roles - permissions`
  String get manage_users_roles_permissions {
    return Intl.message(
      'Manage users, roles - permissions',
      name: 'manage_users_roles_permissions',
      desc: '',
      args: [],
    );
  }

  /// `Total Users`
  String get total_users {
    return Intl.message('Total Users', name: 'total_users', desc: '', args: []);
  }

  /// `Active`
  String get active {
    return Intl.message('Active', name: 'active', desc: '', args: []);
  }

  /// `Suspended`
  String get suspended {
    return Intl.message('Suspended', name: 'suspended', desc: '', args: []);
  }

  /// `Admins`
  String get admins {
    return Intl.message('Admins', name: 'admins', desc: '', args: []);
  }

  /// `search by name, email or phone...`
  String get search_placeholder {
    return Intl.message(
      'search by name, email or phone...',
      name: 'search_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Finance & Payouts`
  String get financePayouts {
    return Intl.message(
      'Finance & Payouts',
      name: 'financePayouts',
      desc: '',
      args: [],
    );
  }

  /// `Total Platform Revenue (5%)`
  String get totalPlatformRevenue {
    return Intl.message(
      'Total Platform Revenue (5%)',
      name: 'totalPlatformRevenue',
      desc: '',
      args: [],
    );
  }

  /// `Seller Payouts Due`
  String get sellerPayoutsDue {
    return Intl.message(
      'Seller Payouts Due',
      name: 'sellerPayoutsDue',
      desc: '',
      args: [],
    );
  }

  /// `Active Sellers`
  String get activeSellers {
    return Intl.message(
      'Active Sellers',
      name: 'activeSellers',
      desc: '',
      args: [],
    );
  }

  /// `Seller Financials`
  String get sellerFinancials {
    return Intl.message(
      'Seller Financials',
      name: 'sellerFinancials',
      desc: '',
      args: [],
    );
  }

  /// `Seller`
  String get seller {
    return Intl.message('Seller', name: 'seller', desc: '', args: []);
  }

  /// `Platform Fee (5%)`
  String get platformFee {
    return Intl.message(
      'Platform Fee (5%)',
      name: 'platformFee',
      desc: '',
      args: [],
    );
  }

  /// `Net Payout`
  String get netPayout {
    return Intl.message('Net Payout', name: 'netPayout', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `Action`
  String get action {
    return Intl.message('Action', name: 'action', desc: '', args: []);
  }

  /// `Mark as Paid`
  String get markAsPaid {
    return Intl.message('Mark as Paid', name: 'markAsPaid', desc: '', args: []);
  }

  /// `Payout History`
  String get payoutHistory {
    return Intl.message(
      'Payout History',
      name: 'payoutHistory',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `Paid`
  String get paid {
    return Intl.message('Paid', name: 'paid', desc: '', args: []);
  }

  /// `January payout`
  String get januaryPayout {
    return Intl.message(
      'January payout',
      name: 'januaryPayout',
      desc: '',
      args: [],
    );
  }

  /// `orders`
  String get orders {
    return Intl.message('orders', name: 'orders', desc: '', args: []);
  }

  /// `Super Admin Dashboard`
  String get superAdminDashboard {
    return Intl.message(
      'Super Admin Dashboard',
      name: 'superAdminDashboard',
      desc: '',
      args: [],
    );
  }

  /// `Full control of the platform`
  String get fullControlPlatform {
    return Intl.message(
      'Full control of the platform',
      name: 'fullControlPlatform',
      desc: '',
      args: [],
    );
  }

  /// `GMV`
  String get gmv {
    return Intl.message('GMV', name: 'gmv', desc: '', args: []);
  }

  /// `Total goods value`
  String get totalGoodsValue {
    return Intl.message(
      'Total goods value',
      name: 'totalGoodsValue',
      desc: '',
      args: [],
    );
  }

  /// `Platform Fees`
  String get platformFees {
    return Intl.message(
      'Platform Fees',
      name: 'platformFees',
      desc: '',
      args: [],
    );
  }

  /// `Seller Balance`
  String get sellerBalance {
    return Intl.message(
      'Seller Balance',
      name: 'sellerBalance',
      desc: '',
      args: [],
    );
  }

  /// `Total Products`
  String get totalProducts {
    return Intl.message(
      'Total Products',
      name: 'totalProducts',
      desc: '',
      args: [],
    );
  }

  /// `In Platform`
  String get inPlatform {
    return Intl.message('In Platform', name: 'inPlatform', desc: '', args: []);
  }

  /// `Sales Distribution`
  String get salesDistribution {
    return Intl.message(
      'Sales Distribution',
      name: 'salesDistribution',
      desc: '',
      args: [],
    );
  }

  /// `Revenue Trend`
  String get revenueTrend {
    return Intl.message(
      'Revenue Trend',
      name: 'revenueTrend',
      desc: '',
      args: [],
    );
  }

  /// `Seller Performance`
  String get sellerPerformance {
    return Intl.message(
      'Seller Performance',
      name: 'sellerPerformance',
      desc: '',
      args: [],
    );
  }

  /// `Seller Management`
  String get sellerManagement {
    return Intl.message(
      'Seller Management',
      name: 'sellerManagement',
      desc: '',
      args: [],
    );
  }

  /// `Add Seller`
  String get addSeller {
    return Intl.message('Add Seller', name: 'addSeller', desc: '', args: []);
  }

  /// `Commission Rate`
  String get commissionRate {
    return Intl.message(
      'Commission Rate',
      name: 'commissionRate',
      desc: '',
      args: [],
    );
  }

  /// `Payouts`
  String get payouts {
    return Intl.message('Payouts', name: 'payouts', desc: '', args: []);
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `All Orders`
  String get allOrders {
    return Intl.message('All Orders', name: 'allOrders', desc: '', args: []);
  }

  /// `Joint Order`
  String get jointOrder {
    return Intl.message('Joint Order', name: 'jointOrder', desc: '', args: []);
  }

  /// `Preparation Status`
  String get preparationStatus {
    return Intl.message(
      'Preparation Status',
      name: 'preparationStatus',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get completed {
    return Intl.message('Completed', name: 'completed', desc: '', args: []);
  }

  /// `Waiting`
  String get waiting {
    return Intl.message('Waiting', name: 'waiting', desc: '', args: []);
  }

  /// `Platform Stats`
  String get platformStats {
    return Intl.message(
      'Platform Stats',
      name: 'platformStats',
      desc: '',
      args: [],
    );
  }

  /// `Super Admin Mode`
  String get superAdminMode {
    return Intl.message(
      'Super Admin Mode',
      name: 'superAdminMode',
      desc: '',
      args: [],
    );
  }

  /// `Full Access`
  String get fullAccess {
    return Intl.message('Full Access', name: 'fullAccess', desc: '', args: []);
  }

  /// `Premium Marketplace`
  String get premiumMarketplace {
    return Intl.message(
      'Premium Marketplace',
      name: 'premiumMarketplace',
      desc: '',
      args: [],
    );
  }

  /// `Shop from top sellers. Competitive prices, premium quality`
  String get shopTopSellers {
    return Intl.message(
      'Shop from top sellers. Competitive prices, premium quality',
      name: 'shopTopSellers',
      desc: '',
      args: [],
    );
  }

  /// `Start Shopping`
  String get startShopping {
    return Intl.message(
      'Start Shopping',
      name: 'startShopping',
      desc: '',
      args: [],
    );
  }

  /// `Explore More`
  String get exploreMore {
    return Intl.message(
      'Explore More',
      name: 'exploreMore',
      desc: '',
      args: [],
    );
  }

  /// `Trusted Sellers`
  String get trustedSellers {
    return Intl.message(
      'Trusted Sellers',
      name: 'trustedSellers',
      desc: '',
      args: [],
    );
  }

  /// `Rating`
  String get rating {
    return Intl.message('Rating', name: 'rating', desc: '', args: []);
  }

  /// `Browse by Category`
  String get browseByCategory {
    return Intl.message(
      'Browse by Category',
      name: 'browseByCategory',
      desc: '',
      args: [],
    );
  }

  /// `Featured Sellers`
  String get featuredSellers {
    return Intl.message(
      'Featured Sellers',
      name: 'featuredSellers',
      desc: '',
      args: [],
    );
  }

  /// `Laptops`
  String get laptops {
    return Intl.message('Laptops', name: 'laptops', desc: '', args: []);
  }

  /// `Accessories`
  String get accessories {
    return Intl.message('Accessories', name: 'accessories', desc: '', args: []);
  }

  /// `Keyboards & Mice`
  String get keyboardsMice {
    return Intl.message(
      'Keyboards & Mice',
      name: 'keyboardsMice',
      desc: '',
      args: [],
    );
  }

  /// `Tools`
  String get tools {
    return Intl.message('Tools', name: 'tools', desc: '', args: []);
  }

  /// `Power Tools`
  String get powerTools {
    return Intl.message('Power Tools', name: 'powerTools', desc: '', args: []);
  }

  /// `My Orders`
  String get myOrders {
    return Intl.message('My Orders', name: 'myOrders', desc: '', args: []);
  }

  /// `Join`
  String get join {
    return Intl.message('Join', name: 'join', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Account`
  String get account {
    return Intl.message('Account', name: 'account', desc: '', args: []);
  }

  /// `Shipping`
  String get shipping {
    return Intl.message('Shipping', name: 'shipping', desc: '', args: []);
  }

  /// `Security`
  String get security {
    return Intl.message('Security', name: 'security', desc: '', args: []);
  }

  /// `Account Information`
  String get account_information {
    return Intl.message(
      'Account Information',
      name: 'account_information',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phone {
    return Intl.message('Phone Number', name: 'phone', desc: '', args: []);
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Weight Rates`
  String get weight_rates {
    return Intl.message(
      'Weight Rates',
      name: 'weight_rates',
      desc: '',
      args: [],
    );
  }

  /// `Set shipping price based on product weight`
  String get set_shipping_by_weight {
    return Intl.message(
      'Set shipping price based on product weight',
      name: 'set_shipping_by_weight',
      desc: '',
      args: [],
    );
  }

  /// `Box Prices`
  String get box_prices {
    return Intl.message('Box Prices', name: 'box_prices', desc: '', args: []);
  }

  /// `Set cost for each packaging box type`
  String get set_box_cost {
    return Intl.message(
      'Set cost for each packaging box type',
      name: 'set_box_cost',
      desc: '',
      args: [],
    );
  }

  /// `Regional Prices`
  String get regional_prices {
    return Intl.message(
      'Regional Prices',
      name: 'regional_prices',
      desc: '',
      args: [],
    );
  }

  /// `Set base price and multiplier for each region`
  String get set_region_price {
    return Intl.message(
      'Set base price and multiplier for each region',
      name: 'set_region_price',
      desc: '',
      args: [],
    );
  }

  /// `Payment Settings`
  String get payment_settings {
    return Intl.message(
      'Payment Settings',
      name: 'payment_settings',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get balance {
    return Intl.message('Balance', name: 'balance', desc: '', args: []);
  }

  /// `Visa`
  String get visa {
    return Intl.message('Visa', name: 'visa', desc: '', args: []);
  }

  /// `MasterCard`
  String get mastercard {
    return Intl.message('MasterCard', name: 'mastercard', desc: '', args: []);
  }

  /// `PayPal`
  String get paypal {
    return Intl.message('PayPal', name: 'paypal', desc: '', args: []);
  }

  /// `Update Password`
  String get update_password {
    return Intl.message(
      'Update Password',
      name: 'update_password',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get save_changes {
    return Intl.message(
      'Save Changes',
      name: 'save_changes',
      desc: '',
      args: [],
    );
  }

  /// `Name (English)`
  String get name_en {
    return Intl.message('Name (English)', name: 'name_en', desc: '', args: []);
  }

  /// `Name (Arabic)`
  String get name_ar {
    return Intl.message('Name (Arabic)', name: 'name_ar', desc: '', args: []);
  }

  /// `Phone Number`
  String get phone_number {
    return Intl.message(
      'Phone Number',
      name: 'phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Enter your address`
  String get enter_address {
    return Intl.message(
      'Enter your address',
      name: 'enter_address',
      desc: '',
      args: [],
    );
  }

  /// `Up to Weight (kg)`
  String get weight_limit {
    return Intl.message(
      'Up to Weight (kg)',
      name: 'weight_limit',
      desc: '',
      args: [],
    );
  }

  /// `Price (EGP)`
  String get price_egp {
    return Intl.message('Price (EGP)', name: 'price_egp', desc: '', args: []);
  }

  /// `Small Box (30×20×10 cm)`
  String get small_box {
    return Intl.message(
      'Small Box (30×20×10 cm)',
      name: 'small_box',
      desc: '',
      args: [],
    );
  }

  /// `Current Balance`
  String get current_balance {
    return Intl.message(
      'Current Balance',
      name: 'current_balance',
      desc: '',
      args: [],
    );
  }

  /// `Available Payment Methods`
  String get available_payment_methods {
    return Intl.message(
      'Available Payment Methods',
      name: 'available_payment_methods',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get current_password {
    return Intl.message(
      'Current Password',
      name: 'current_password',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get new_password {
    return Intl.message(
      'New Password',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Save Shipping Settings`
  String get save_shipping_settings {
    return Intl.message(
      'Save Shipping Settings',
      name: 'save_shipping_settings',
      desc: '',
      args: [],
    );
  }

  /// `Base Price (EGP)`
  String get base_price_egp {
    return Intl.message(
      'Base Price (EGP)',
      name: 'base_price_egp',
      desc: '',
      args: [],
    );
  }

  /// `Multiplier`
  String get multiplier {
    return Intl.message('Multiplier', name: 'multiplier', desc: '', args: []);
  }

  /// `Add Weight Range`
  String get add_weight_range {
    return Intl.message(
      'Add Weight Range',
      name: 'add_weight_range',
      desc: '',
      args: [],
    );
  }

  /// `Medium Box`
  String get medium_box {
    return Intl.message('Medium Box', name: 'medium_box', desc: '', args: []);
  }

  /// `Large Box`
  String get large_box {
    return Intl.message('Large Box', name: 'large_box', desc: '', args: []);
  }

  /// `Extra Large Box`
  String get extra_large_box {
    return Intl.message(
      'Extra Large Box',
      name: 'extra_large_box',
      desc: '',
      args: [],
    );
  }

  /// `Shipping Information`
  String get shipping_information {
    return Intl.message(
      'Shipping Information',
      name: 'shipping_information',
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

  /// `Cash on Delivery`
  String get cash_on_delivery {
    return Intl.message(
      'Cash on Delivery',
      name: 'cash_on_delivery',
      desc: '',
      args: [],
    );
  }

  /// `Pay when you receive the order`
  String get pay_when_receive {
    return Intl.message(
      'Pay when you receive the order',
      name: 'pay_when_receive',
      desc: '',
      args: [],
    );
  }

  /// `Credit Card (Coming soon)`
  String get credit_card_coming {
    return Intl.message(
      'Credit Card (Coming soon)',
      name: 'credit_card_coming',
      desc: '',
      args: [],
    );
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

  /// `Checkout`
  String get checkout {
    return Intl.message('Checkout', name: 'checkout', desc: '', args: []);
  }

  /// `By clicking "Confirm Order", you agree to our terms and conditions`
  String get billing_disclaimer {
    return Intl.message(
      'By clicking "Confirm Order", you agree to our terms and conditions',
      name: 'billing_disclaimer',
      desc: '',
      args: [],
    );
  }

  /// `You haven’t placed any orders yet`
  String get noOrdersYetSubtitle {
    return Intl.message(
      'You haven’t placed any orders yet',
      name: 'noOrdersYetSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Order #`
  String get orderIdPrefix {
    return Intl.message('Order #', name: 'orderIdPrefix', desc: '', args: []);
  }

  /// `Qty:`
  String get quantityPrefix {
    return Intl.message('Qty:', name: 'quantityPrefix', desc: '', args: []);
  }

  /// `Total:`
  String get totalPrefix {
    return Intl.message('Total:', name: 'totalPrefix', desc: '', args: []);
  }

  /// `Order Details #`
  String get orderDetailsPrefix {
    return Intl.message(
      'Order Details #',
      name: 'orderDetailsPrefix',
      desc: '',
      args: [],
    );
  }

  /// `Order Status`
  String get orderStatus {
    return Intl.message(
      'Order Status',
      name: 'orderStatus',
      desc: '',
      args: [],
    );
  }

  /// `Seller:`
  String get sellerPrefix {
    return Intl.message('Seller:', name: 'sellerPrefix', desc: '', args: []);
  }

  /// `each`
  String get each {
    return Intl.message('each', name: 'each', desc: '', args: []);
  }

  /// `Order Information`
  String get orderInformation {
    return Intl.message(
      'Order Information',
      name: 'orderInformation',
      desc: '',
      args: [],
    );
  }

  /// `Order ID:`
  String get orderIdLabel {
    return Intl.message('Order ID:', name: 'orderIdLabel', desc: '', args: []);
  }

  /// `Order Date:`
  String get orderDateLabel {
    return Intl.message(
      'Order Date:',
      name: 'orderDateLabel',
      desc: '',
      args: [],
    );
  }

  /// `Order Type:`
  String get orderTypeLabel {
    return Intl.message(
      'Order Type:',
      name: 'orderTypeLabel',
      desc: '',
      args: [],
    );
  }

  /// `Single Order`
  String get singleOrder {
    return Intl.message(
      'Single Order',
      name: 'singleOrder',
      desc: '',
      args: [],
    );
  }

  /// `Payment Status:`
  String get paymentStatusLabel {
    return Intl.message(
      'Payment Status:',
      name: 'paymentStatusLabel',
      desc: '',
      args: [],
    );
  }

  /// `New Order`
  String get newOrder {
    return Intl.message('New Order', name: 'newOrder', desc: '', args: []);
  }

  /// `Preparing`
  String get preparing {
    return Intl.message('Preparing', name: 'preparing', desc: '', args: []);
  }

  /// `Ready`
  String get ready {
    return Intl.message('Ready', name: 'ready', desc: '', args: []);
  }

  /// `On the Way`
  String get onTheWay {
    return Intl.message('On the Way', name: 'onTheWay', desc: '', args: []);
  }

  /// `Delivered`
  String get delivered {
    return Intl.message('Delivered', name: 'delivered', desc: '', args: []);
  }

  /// `In Transit`
  String get inTransit {
    return Intl.message('In Transit', name: 'inTransit', desc: '', args: []);
  }

  /// `Canceled`
  String get canceled {
    return Intl.message('Canceled', name: 'canceled', desc: '', args: []);
  }

  /// `Not Started Yet`
  String get notStartedYet {
    return Intl.message(
      'Not Started Yet',
      name: 'notStartedYet',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get inProgress {
    return Intl.message('In Progress', name: 'inProgress', desc: '', args: []);
  }

  /// `Stock: {count}`
  String stockCount(Object count) {
    return Intl.message(
      'Stock: $count',
      name: 'stockCount',
      desc: '',
      args: [count],
    );
  }

  /// `Specifications`
  String get specifications {
    return Intl.message(
      'Specifications',
      name: 'specifications',
      desc: '',
      args: [],
    );
  }

  /// `Add Your Review`
  String get addYourReview {
    return Intl.message(
      'Add Your Review',
      name: 'addYourReview',
      desc: '',
      args: [],
    );
  }

  /// `Write your review here...`
  String get reviewHint {
    return Intl.message(
      'Write your review here...',
      name: 'reviewHint',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Seller Details`
  String get sellerDetails {
    return Intl.message(
      'Seller Details',
      name: 'sellerDetails',
      desc: '',
      args: [],
    );
  }

  /// `Verified Seller`
  String get verifiedSeller {
    return Intl.message(
      'Verified Seller',
      name: 'verifiedSeller',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `All Products`
  String get allProducts {
    return Intl.message(
      'All Products',
      name: 'allProducts',
      desc: '',
      args: [],
    );
  }

  /// `{count} products available`
  String productsAvailable(Object count) {
    return Intl.message(
      '$count products available',
      name: 'productsAvailable',
      desc: '',
      args: [count],
    );
  }

  /// `Newest`
  String get newest {
    return Intl.message('Newest', name: 'newest', desc: '', args: []);
  }

  /// `Best Selling`
  String get bestSelling {
    return Intl.message(
      'Best Selling',
      name: 'bestSelling',
      desc: '',
      args: [],
    );
  }

  /// `{count} products`
  String productsCount(Object count) {
    return Intl.message(
      '$count products',
      name: 'productsCount',
      desc: '',
      args: [count],
    );
  }

  /// `No products found`
  String get noProductsFound {
    return Intl.message(
      'No products found',
      name: 'noProductsFound',
      desc: '',
      args: [],
    );
  }

  /// `Credit Card`
  String get creditCard {
    return Intl.message('Credit Card', name: 'creditCard', desc: '', args: []);
  }

  /// `Mahmoud Ahmed`
  String get nameHint {
    return Intl.message('Mahmoud Ahmed', name: 'nameHint', desc: '', args: []);
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Arabic`
  String get arabic {
    return Intl.message('Arabic', name: 'arabic', desc: '', args: []);
  }

  /// `Google`
  String get google {
    return Intl.message('Google', name: 'google', desc: '', args: []);
  }

  /// `Apple ID`
  String get appleID {
    return Intl.message('Apple ID', name: 'appleID', desc: '', args: []);
  }

  /// `My Favorites`
  String get myFavorites {
    return Intl.message(
      'My Favorites',
      name: 'myFavorites',
      desc: '',
      args: [],
    );
  }

  /// `Your wishlist is empty`
  String get wishlistEmpty {
    return Intl.message(
      'Your wishlist is empty',
      name: 'wishlistEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Start adding your favorite items to see them here!`
  String get wishlistEmptySubtitle {
    return Intl.message(
      'Start adding your favorite items to see them here!',
      name: 'wishlistEmptySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `No Orders Yet`
  String get noOrdersYet {
    return Intl.message(
      'No Orders Yet',
      name: 'noOrdersYet',
      desc: '',
      args: [],
    );
  }

  /// `Admin Panel`
  String get adminPanel {
    return Intl.message('Admin Panel', name: 'adminPanel', desc: '', args: []);
  }

  /// `Total Sellers`
  String get totalSellers {
    return Intl.message(
      'Total Sellers',
      name: 'totalSellers',
      desc: '',
      args: [],
    );
  }

  /// `Reports / Issues`
  String get reportsIssues {
    return Intl.message(
      'Reports / Issues',
      name: 'reportsIssues',
      desc: '',
      args: [],
    );
  }

  /// `Recent Activity`
  String get recentActivity {
    return Intl.message(
      'Recent Activity',
      name: 'recentActivity',
      desc: '',
      args: [],
    );
  }

  /// `Inventory`
  String get inventory {
    return Intl.message('Inventory', name: 'inventory', desc: '', args: []);
  }

  /// `Inventory Value`
  String get inventoryValue {
    return Intl.message(
      'Inventory Value',
      name: 'inventoryValue',
      desc: '',
      args: [],
    );
  }

  /// `Low Stock`
  String get lowStock {
    return Intl.message('Low Stock', name: 'lowStock', desc: '', args: []);
  }

  /// `Inventory Details`
  String get inventoryDetails {
    return Intl.message(
      'Inventory Details',
      name: 'inventoryDetails',
      desc: '',
      args: [],
    );
  }

  /// `Earnings`
  String get earnings {
    return Intl.message('Earnings', name: 'earnings', desc: '', args: []);
  }

  /// `Reports`
  String get reports {
    return Intl.message('Reports', name: 'reports', desc: '', args: []);
  }

  /// `Products`
  String get products {
    return Intl.message('Products', name: 'products', desc: '', args: []);
  }

  /// `Stock`
  String get stock {
    return Intl.message('Stock', name: 'stock', desc: '', args: []);
  }

  /// `Added to cart`
  String get added_to_cart {
    return Intl.message(
      'Added to cart',
      name: 'added_to_cart',
      desc: '',
      args: [],
    );
  }

  /// `Items`
  String get items {
    return Intl.message('Items', name: 'items', desc: '', args: []);
  }

  /// `Account Information`
  String get accountInformation {
    return Intl.message(
      'Account Information',
      name: 'accountInformation',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Verified`
  String get verified {
    return Intl.message('Verified', name: 'verified', desc: '', args: []);
  }

  /// `Account ID`
  String get accountId {
    return Intl.message('Account ID', name: 'accountId', desc: '', args: []);
  }

  /// `Member Since`
  String get memberSince {
    return Intl.message(
      'Member Since',
      name: 'memberSince',
      desc: '',
      args: [],
    );
  }

  /// `Customer Account`
  String get customerAccount {
    return Intl.message(
      'Customer Account',
      name: 'customerAccount',
      desc: '',
      args: [],
    );
  }

  /// `Quick Actions`
  String get quickActions {
    return Intl.message(
      'Quick Actions',
      name: 'quickActions',
      desc: '',
      args: [],
    );
  }

  /// `Go to Dashboard`
  String get goToDashboard {
    return Intl.message(
      'Go to Dashboard',
      name: 'goToDashboard',
      desc: '',
      args: [],
    );
  }

  /// `Sign Out`
  String get signOut {
    return Intl.message('Sign Out', name: 'signOut', desc: '', args: []);
  }

  /// `Security Note`
  String get securityNote {
    return Intl.message(
      'Security Note',
      name: 'securityNote',
      desc: '',
      args: [],
    );
  }

  /// `This is a demo account. In production, use strong passwords and enable two-factor authentication.`
  String get securityNoteContent {
    return Intl.message(
      'This is a demo account. In production, use strong passwords and enable two-factor authentication.',
      name: 'securityNoteContent',
      desc: '',
      args: [],
    );
  }

  /// `You can browse and purchase products`
  String get customerDescription {
    return Intl.message(
      'You can browse and purchase products',
      name: 'customerDescription',
      desc: '',
      args: [],
    );
  }

  /// `{count} total orders, {jointCount} are joint orders`
  String totalOrdersCount(Object count, Object jointCount) {
    return Intl.message(
      '$count total orders, $jointCount are joint orders',
      name: 'totalOrdersCount',
      desc: '',
      args: [count, jointCount],
    );
  }

  /// `Total Amount:`
  String get totalAmount {
    return Intl.message(
      'Total Amount:',
      name: 'totalAmount',
      desc: '',
      args: [],
    );
  }

  /// `Platform Fee:`
  String get platformFeeLabel {
    return Intl.message(
      'Platform Fee:',
      name: 'platformFeeLabel',
      desc: '',
      args: [],
    );
  }

  /// `{rate}%`
  String commissionRateValue(Object rate) {
    return Intl.message(
      '$rate%',
      name: 'commissionRateValue',
      desc: '',
      args: [rate],
    );
  }

  /// `EG {amount}`
  String amountWithCurrency(Object amount) {
    return Intl.message(
      'EG $amount',
      name: 'amountWithCurrency',
      desc: '',
      args: [amount],
    );
  }

  /// `{percent}%+`
  String percentWithPlus(Object percent) {
    return Intl.message(
      '$percent%+',
      name: 'percentWithPlus',
      desc: '',
      args: [percent],
    );
  }

  /// `{percent}%`
  String percentage(Object percent) {
    return Intl.message(
      '$percent%',
      name: 'percentage',
      desc: '',
      args: [percent],
    );
  }

  /// `Sellers:`
  String get sellersLabel {
    return Intl.message('Sellers:', name: 'sellersLabel', desc: '', args: []);
  }

  /// `{name}: EG {amount}`
  String sellerNameWithAmount(Object name, Object amount) {
    return Intl.message(
      '$name: EG $amount',
      name: 'sellerNameWithAmount',
      desc: '',
      args: [name, amount],
    );
  }

  /// `Add Product`
  String get addProduct {
    return Intl.message('Add Product', name: 'addProduct', desc: '', args: []);
  }

  /// `Edit Product`
  String get editProduct {
    return Intl.message(
      'Edit Product',
      name: 'editProduct',
      desc: '',
      args: [],
    );
  }

  /// `Basic Info`
  String get basicInfo {
    return Intl.message('Basic Info', name: 'basicInfo', desc: '', args: []);
  }

  /// `Additional`
  String get additional {
    return Intl.message('Additional', name: 'additional', desc: '', args: []);
  }

  /// `Media`
  String get media {
    return Intl.message('Media', name: 'media', desc: '', args: []);
  }

  /// `Features`
  String get features {
    return Intl.message('Features', name: 'features', desc: '', args: []);
  }

  /// `Product Name (English)`
  String get productNameEn {
    return Intl.message(
      'Product Name (English)',
      name: 'productNameEn',
      desc: '',
      args: [],
    );
  }

  /// `Product Name (Arabic)`
  String get productNameAr {
    return Intl.message(
      'Product Name (Arabic)',
      name: 'productNameAr',
      desc: '',
      args: [],
    );
  }

  /// `Brand`
  String get brand {
    return Intl.message('Brand', name: 'brand', desc: '', args: []);
  }

  /// `Manufacturer`
  String get manufacturer {
    return Intl.message(
      'Manufacturer',
      name: 'manufacturer',
      desc: '',
      args: [],
    );
  }

  /// `Model Number`
  String get modelNumber {
    return Intl.message(
      'Model Number',
      name: 'modelNumber',
      desc: '',
      args: [],
    );
  }

  /// `SKU Number`
  String get skuNumber {
    return Intl.message('SKU Number', name: 'skuNumber', desc: '', args: []);
  }

  /// `Barcode`
  String get barcode {
    return Intl.message('Barcode', name: 'barcode', desc: '', args: []);
  }

  /// `Condition`
  String get condition {
    return Intl.message('Condition', name: 'condition', desc: '', args: []);
  }

  /// `Cost Price (EGP)`
  String get costPrice {
    return Intl.message(
      'Cost Price (EGP)',
      name: 'costPrice',
      desc: '',
      args: [],
    );
  }

  /// `Selling Price (EGP)`
  String get sellingPrice {
    return Intl.message(
      'Selling Price (EGP)',
      name: 'sellingPrice',
      desc: '',
      args: [],
    );
  }

  /// `Discount (%)`
  String get discountPercent {
    return Intl.message(
      'Discount (%)',
      name: 'discountPercent',
      desc: '',
      args: [],
    );
  }

  /// `Stock Quantity`
  String get stockQuantity {
    return Intl.message(
      'Stock Quantity',
      name: 'stockQuantity',
      desc: '',
      args: [],
    );
  }

  /// `Low Stock Warning`
  String get lowStockWarning {
    return Intl.message(
      'Low Stock Warning',
      name: 'lowStockWarning',
      desc: '',
      args: [],
    );
  }

  /// `Description (English)`
  String get descriptionEn {
    return Intl.message(
      'Description (English)',
      name: 'descriptionEn',
      desc: '',
      args: [],
    );
  }

  /// `Description (Arabic)`
  String get descriptionAr {
    return Intl.message(
      'Description (Arabic)',
      name: 'descriptionAr',
      desc: '',
      args: [],
    );
  }

  /// `Technical Specifications`
  String get technicalSpecifications {
    return Intl.message(
      'Technical Specifications',
      name: 'technicalSpecifications',
      desc: '',
      args: [],
    );
  }

  /// `Processor`
  String get processor {
    return Intl.message('Processor', name: 'processor', desc: '', args: []);
  }

  /// `RAM`
  String get ram {
    return Intl.message('RAM', name: 'ram', desc: '', args: []);
  }

  /// `Storage`
  String get storage {
    return Intl.message('Storage', name: 'storage', desc: '', args: []);
  }

  /// `Screen Size & Type`
  String get screenSize {
    return Intl.message(
      'Screen Size & Type',
      name: 'screenSize',
      desc: '',
      args: [],
    );
  }

  /// `Graphics Card`
  String get graphicsCard {
    return Intl.message(
      'Graphics Card',
      name: 'graphicsCard',
      desc: '',
      args: [],
    );
  }

  /// `Battery`
  String get battery {
    return Intl.message('Battery', name: 'battery', desc: '', args: []);
  }

  /// `Operating System`
  String get operatingSystem {
    return Intl.message(
      'Operating System',
      name: 'operatingSystem',
      desc: '',
      args: [],
    );
  }

  /// `Shipping & Packaging Information`
  String get shippingPackagingInfo {
    return Intl.message(
      'Shipping & Packaging Information',
      name: 'shippingPackagingInfo',
      desc: '',
      args: [],
    );
  }

  /// `Product Weight`
  String get productWeight {
    return Intl.message(
      'Product Weight',
      name: 'productWeight',
      desc: '',
      args: [],
    );
  }

  /// `Product Dimensions`
  String get productDimensions {
    return Intl.message(
      'Product Dimensions',
      name: 'productDimensions',
      desc: '',
      args: [],
    );
  }

  /// `Packaging Box Type`
  String get packagingBoxType {
    return Intl.message(
      'Packaging Box Type',
      name: 'packagingBoxType',
      desc: '',
      args: [],
    );
  }

  /// `Weight (Kilograms)`
  String get weightKg {
    return Intl.message(
      'Weight (Kilograms)',
      name: 'weightKg',
      desc: '',
      args: [],
    );
  }

  /// `Length (cm)`
  String get lengthCm {
    return Intl.message('Length (cm)', name: 'lengthCm', desc: '', args: []);
  }

  /// `Width (cm)`
  String get widthCm {
    return Intl.message('Width (cm)', name: 'widthCm', desc: '', args: []);
  }

  /// `Height (cm)`
  String get heightCm {
    return Intl.message('Height (cm)', name: 'heightCm', desc: '', args: []);
  }

  /// `Small`
  String get small {
    return Intl.message('Small', name: 'small', desc: '', args: []);
  }

  /// `Medium`
  String get medium {
    return Intl.message('Medium', name: 'medium', desc: '', args: []);
  }

  /// `Large`
  String get large {
    return Intl.message('Large', name: 'large', desc: '', args: []);
  }

  /// `Extra Large`
  String get extraLarge {
    return Intl.message('Extra Large', name: 'extraLarge', desc: '', args: []);
  }

  /// `Additional Details`
  String get additionalDetails {
    return Intl.message(
      'Additional Details',
      name: 'additionalDetails',
      desc: '',
      args: [],
    );
  }

  /// `Warranty Period`
  String get warrantyPeriod {
    return Intl.message(
      'Warranty Period',
      name: 'warrantyPeriod',
      desc: '',
      args: [],
    );
  }

  /// `Country of Origin`
  String get countryOfOrigin {
    return Intl.message(
      'Country of Origin',
      name: 'countryOfOrigin',
      desc: '',
      args: [],
    );
  }

  /// `Product Images`
  String get productImages {
    return Intl.message(
      'Product Images',
      name: 'productImages',
      desc: '',
      args: [],
    );
  }

  /// `PDF Attachments`
  String get pdfAttachments {
    return Intl.message(
      'PDF Attachments',
      name: 'pdfAttachments',
      desc: '',
      args: [],
    );
  }

  /// `Add First Image`
  String get addFirstImage {
    return Intl.message(
      'Add First Image',
      name: 'addFirstImage',
      desc: '',
      args: [],
    );
  }

  /// `Add PDF File`
  String get addPdfFile {
    return Intl.message('Add PDF File', name: 'addPdfFile', desc: '', args: []);
  }

  /// `No images added yet`
  String get noImagesAdded {
    return Intl.message(
      'No images added yet',
      name: 'noImagesAdded',
      desc: '',
      args: [],
    );
  }

  /// `No PDF files added yet`
  String get noPdfAdded {
    return Intl.message(
      'No PDF files added yet',
      name: 'noPdfAdded',
      desc: '',
      args: [],
    );
  }

  /// `Save Product`
  String get saveProduct {
    return Intl.message(
      'Save Product',
      name: 'saveProduct',
      desc: '',
      args: [],
    );
  }

  /// `Product saved successfully`
  String get productSavedSuccess {
    return Intl.message(
      'Product saved successfully',
      name: 'productSavedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Please fill all required fields`
  String get pleaseFillRequired {
    return Intl.message(
      'Please fill all required fields',
      name: 'pleaseFillRequired',
      desc: '',
      args: [],
    );
  }

  /// `Hidden`
  String get hidden {
    return Intl.message('Hidden', name: 'hidden', desc: '', args: []);
  }

  /// `Out of Stock`
  String get outOfStock {
    return Intl.message('Out of Stock', name: 'outOfStock', desc: '', args: []);
  }

  /// `Key Features`
  String get keyFeatures {
    return Intl.message(
      'Key Features',
      name: 'keyFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Add the most important product features (bullet points)`
  String get featuresHint {
    return Intl.message(
      'Add the most important product features (bullet points)',
      name: 'featuresHint',
      desc: '',
      args: [],
    );
  }

  /// `Add New Feature`
  String get addNewFeature {
    return Intl.message(
      'Add New Feature',
      name: 'addNewFeature',
      desc: '',
      args: [],
    );
  }

  /// `Feature {index}`
  String featurePlaceholder(Object index) {
    return Intl.message(
      'Feature $index',
      name: 'featurePlaceholder',
      desc: '',
      args: [index],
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

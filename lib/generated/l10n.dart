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

  /// `Kapibara`
  String get appTitle {
    return Intl.message('Kapibara', name: 'appTitle', desc: '', args: []);
  }

  /// `Hello`
  String get hello {
    return Intl.message('Hello', name: 'hello', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Loading...`
  String get loading {
    return Intl.message('Loading...', name: 'loading', desc: '', args: []);
  }

  /// `No data available`
  String get noData {
    return Intl.message(
      'No data available',
      name: 'noData',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred`
  String get errorOccurred {
    return Intl.message(
      'An error occurred',
      name: 'errorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Social Map`
  String get socialMap {
    return Intl.message('Social Map', name: 'socialMap', desc: '', args: []);
  }

  /// `Connect with friends, explore the world`
  String get splashSubtitle {
    return Intl.message(
      'Connect with friends, explore the world',
      name: 'splashSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Connecting to map...`
  String get splashConnecting {
    return Intl.message(
      'Connecting to map...',
      name: 'splashConnecting',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Continue`
  String get next {
    return Intl.message('Continue', name: 'next', desc: '', args: []);
  }

  /// `Log in`
  String get login {
    return Intl.message('Log in', name: 'login', desc: '', args: []);
  }

  /// `Create account`
  String get createAccount {
    return Intl.message(
      'Create account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Connect with friends`
  String get onboardingTitle1 {
    return Intl.message(
      'Connect with friends',
      name: 'onboardingTitle1',
      desc: '',
      args: [],
    );
  }

  /// `Find and connect with your friends.`
  String get onboardingDesc1 {
    return Intl.message(
      'Find and connect with your friends.',
      name: 'onboardingDesc1',
      desc: '',
      args: [],
    );
  }

  /// `Always know where friends are`
  String get onboardingTitle2 {
    return Intl.message(
      'Always know where friends are',
      name: 'onboardingTitle2',
      desc: '',
      args: [],
    );
  }

  /// `Share your location and follow your friends' journeys in real time.`
  String get onboardingDesc2 {
    return Intl.message(
      'Share your location and follow your friends\' journeys in real time.',
      name: 'onboardingDesc2',
      desc: '',
      args: [],
    );
  }

  /// `Capture moments`
  String get onboardingTitle3 {
    return Intl.message(
      'Capture moments',
      name: 'onboardingTitle3',
      desc: '',
      args: [],
    );
  }

  /// `Check in at interesting places and share experiences with friends.`
  String get onboardingDesc3 {
    return Intl.message(
      'Check in at interesting places and share experiences with friends.',
      name: 'onboardingDesc3',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Kapibara!`
  String get welcomeTitle {
    return Intl.message(
      'Welcome to Kapibara!',
      name: 'welcomeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Connect with friends and explore the world around you.`
  String get welcomeDesc {
    return Intl.message(
      'Connect with friends and explore the world around you.',
      name: 'welcomeDesc',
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

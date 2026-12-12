import 'dart:async';

import 'package:material_ui/material_ui.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [Locale('sw'), Locale('en')];

  static const _values = <String, Map<String, String>>{
    'home': {'sw': 'Nyumbani', 'en': 'Home'},
    'categories': {'sw': 'Kategoria', 'en': 'Categories'},
    'marketplace': {'sw': 'Soko', 'en': 'Marketplace'},
    'community': {'sw': 'Jamii', 'en': 'Community'},
    'profile': {'sw': 'Wasifu', 'en': 'Profile'},
    'settings': {'sw': 'Mipangilio', 'en': 'Settings'},
    'language': {'sw': 'Lugha ya mfumo', 'en': 'App language'},
    'savings': {'sw': 'Faida', 'en': 'Profit'},
    'expenses': {'sw': 'Gharama', 'en': 'Expenses'},
    'sales': {'sw': 'Mauzo', 'en': 'Sales'},
    'harvests': {'sw': 'Mavuno', 'en': 'Harvests'},
    'tasks': {'sw': 'Kazi na kumbusho', 'en': 'Tasks and reminders'},
  };

  String tr(String key) =>
      _values[key]?[locale.languageCode] ?? _values[key]?['sw'] ?? key;

  static AppLocalizations of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations)!;
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any(
    (item) => item.languageCode == locale.languageCode,
  );

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}

extension AppLocalizationExtension on BuildContext {
  String tr(String key) => AppLocalizations.of(this).tr(key);
}

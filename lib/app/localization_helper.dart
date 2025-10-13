import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:eshop/app/app_prefs.dart';
import 'package:eshop/app/di.dart';

class LocalizationHelper {
  static const String englishCode = 'en';
  static const String arabicCode = 'ar';

  static const Locale englishLocale = Locale(englishCode);
  static const Locale arabicLocale = Locale(arabicCode);

  static const List<Locale> supportedLocales = [englishLocale, arabicLocale];

  static bool isRTL(BuildContext context) {
    return context.locale.languageCode == arabicCode;
  }

  static bool isEnglish(BuildContext context) {
    return context.locale.languageCode == englishCode;
  }

  static bool isArabic(BuildContext context) {
    return context.locale.languageCode == arabicCode;
  }

  static Future<void> changeLanguage(
    BuildContext context,
    Locale locale,
  ) async {
    await context.setLocale(locale);
    // Save language preference to AppPrefs
    final AppPrefs appPrefs = sl<AppPrefs>();
    await appPrefs.setAppLanguage(locale.languageCode);
  }

  static Future<void> toggleLanguage(BuildContext context) async {
    if (isEnglish(context)) {
      await changeLanguage(context, arabicLocale);
    } else {
      await changeLanguage(context, englishLocale);
    }
  }

  static String getCurrentLanguageCode(BuildContext context) {
    return context.locale.languageCode;
  }

  static String getCurrentLanguageName(BuildContext context) {
    return isEnglish(context) ? 'English' : 'العربية';
  }

  // Helper method to determine text direction
  static bool isLeftToRight(BuildContext context) {
    return !isRTL(context);
  }

  static Locale getDeviceLocale(BuildContext context) {
    // Get device locale from EasyLocalization
    final deviceLocale = context.deviceLocale;

    // Check if the device locale is supported
    for (final locale in supportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode) {
        return locale;
      }
    }

    // Default to English if device locale is not supported
    return englishLocale;
  }

  // Method to initialize locale based on saved preference or device locale
  static Future<void> initializeLocale(BuildContext context) async {
    try {
      final AppPrefs appPrefs = sl<AppPrefs>();

      // First, try to get saved language preference
      final String savedLanguage = await appPrefs.getAppLanguage();

      // If we have a saved language preference, use it
      if (savedLanguage.isNotEmpty) {
        final Locale savedLocale = savedLanguage == arabicCode
            ? arabicLocale
            : englishLocale;
        await context.setLocale(savedLocale);
        return;
      }

      // If no saved preference, use device locale
      final Locale deviceLocale = getDeviceLocale(context);

      // Check if device locale is supported
      if (supportedLocales.any(
        (locale) => locale.languageCode == deviceLocale.languageCode,
      )) {
        await context.setLocale(deviceLocale);
        // Save this as user's preference
        await appPrefs.setAppLanguage(deviceLocale.languageCode);
      } else {
        // Fall back to English if device locale is not supported
        await context.setLocale(englishLocale);
        await appPrefs.setAppLanguage(englishCode);
      }
    } catch (e) {
      // If anything fails, fall back to English
      await context.setLocale(englishLocale);
    }
  }

  // Switch between English and Arabic
  static Future<void> switchLanguage(BuildContext context) async {
    if (isEnglish(context)) {
      await changeLanguage(context, arabicLocale);
    } else {
      await changeLanguage(context, englishLocale);
    }
  }

  static Locale? getCurrentLocale(BuildContext context) {
    return context.locale;
  }

  // Get saved locale from AppPrefs
  static Future<Locale> getSavedLocale() async {
    try {
      final AppPrefs appPrefs = sl<AppPrefs>();
      final String savedLanguage = await appPrefs.getAppLanguage();
      return savedLanguage == arabicCode ? arabicLocale : englishLocale;
    } catch (e) {
      return englishLocale; // Default to English if error
    }
  }

  // Check if a specific language is saved in preferences
  static Future<bool> isLanguageSaved(String languageCode) async {
    try {
      final AppPrefs appPrefs = sl<AppPrefs>();
      final String savedLanguage = await appPrefs.getAppLanguage();
      return savedLanguage == languageCode;
    } catch (e) {
      return false;
    }
  }
}

// Extension for easy translation access
extension StringTranslation on String {
  String translate() => this.tr();
  String translateWithArgs(List<String> args) => this.tr(args: args);
  String translateWithNamedArgs(Map<String, String> namedArgs) =>
      this.tr(namedArgs: namedArgs);
}

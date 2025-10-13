import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'lib/app/app_prefs.dart';

/// Test file to verify language persistence functionality
void main() async {
  // Initialize test environment
  WidgetsFlutterBinding.ensureInitialized();

  // Setup shared preferences
  final prefs = await SharedPreferences.getInstance();
  final appPrefs = AppPrefs(prefs);

  print('Testing Language Persistence:');

  // Test 1: Default language should be 'en'
  final defaultLang = await appPrefs.getAppLanguage();
  print('1. Default language: $defaultLang');
  assert(defaultLang == 'en', 'Default language should be "en"');

  // Test 2: Save Arabic language
  await appPrefs.setAppLanguage('ar');
  final savedLang = await appPrefs.getAppLanguage();
  print('2. Saved language: $savedLang');
  assert(savedLang == 'ar', 'Saved language should be "ar"');

  // Test 3: Switch back to English
  await appPrefs.setAppLanguage('en');
  final switchedLang = await appPrefs.getAppLanguage();
  print('3. Switched language: $switchedLang');
  assert(switchedLang == 'en', 'Switched language should be "en"');

  print('✅ All language persistence tests passed!');
}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_strings.dart';

class LanguageProvider extends ChangeNotifier {
  // डिफॉल्ट भाषा English (कारण तुझ्या लिस्ट मध्ये ती पहिली आहे)
  String _currentLanguage = 'en'; 

  String get currentLanguage => _currentLanguage;

  // ॲप सुरू झाल्यावर आधी सेव्ह केलेली भाषा लोड करणे
  Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString('app_language') ?? 'en';
    AppStrings.currentLanguage = _currentLanguage;
    notifyListeners();
  }

  // नवीन भाषा निवडल्यावर ती सेव्ह करणे
  Future<void> changeLanguage(String langCode) async {
    if (_currentLanguage == langCode) return;
    
    _currentLanguage = langCode;
    AppStrings.currentLanguage = langCode;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_language', langCode);
    
    notifyListeners(); // संपूर्ण ॲप रिफ्रेश होईल
  }
}
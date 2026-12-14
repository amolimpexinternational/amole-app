import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart'; // ✅ नवीन इम्पोर्ट
import 'constants/app_colors.dart';
import 'constants/language_provider.dart';
import 'screens/common/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ ॲप सुरू होण्यापूर्वी Firebase चालू करा
  await Firebase.initializeApp();

  // ✅ ॲप सुरू होण्यापूर्वी युजरने आधी निवडलेली भाषा लोड करा
  final languageProvider = LanguageProvider();
  await languageProvider.loadLanguage();

  runApp(
    // ✅ संपूर्ण ॲपला LanguageProvider ची लिंक द्या
    ChangeNotifierProvider(
      create: (_) => languageProvider,
      child: const AmoleApp(),
    ),
  );
}

class AmoleApp extends StatelessWidget {
  const AmoleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return MaterialApp(
          title: 'AMOLE',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primaryBlue,
              primary: AppColors.primaryBlue,
              secondary: AppColors.primaryOrange,
            ),
            fontFamily: 'Roboto',
            useMaterial3: true,
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: AppColors.white,
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}
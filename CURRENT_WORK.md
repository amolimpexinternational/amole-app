# CURRENT WORK — STAGE 3 (REAL BACKEND)

## १. सध्याची स्थिती (डिसेंबर 2026)
- Stage 2 (UI) — 99% पूर्ण, APK बिल्ड यशस्वी.
- Stage 3 (Backend) — सुरू झाले.
- Firebase Project: `amole-app` (Spark Plan) वापरत आहोत.
  *(जुनं `amole-production` प्रोजेक्ट सुरक्षित ठेवलं आहे).*
- Android Package Name: `in.amole.amole`
- Firestore Location: `asia-south1 (Mumbai)` — Standard Edition, Test Mode.
- Cloud Storage: **Cloudflare R2** वापरणार (Firebase Storage ला Blaze लागतो, म्हणून बंद ठेवलं).

## २. पूर्ण झालेली Stage 3 सेटअप
- `android/app/google-services.json` जोडली.
- `android/build.gradle.kts` आणि `android/app/build.gradle.kts` मध्ये Google Services Plugin (`4.4.2`) जोडला.
- `lib/main.dart` मध्ये `Firebase.initializeApp()` चालू केलं.
- Firebase Console मध्ये **Phone Authentication** चालू + Test Number सेट केला.
- **`lib/services/auth_service.dart`** तयार केली (OTP पाठवणे, Verify करणे, Firestore मध्ये User सेव्ह करणे, Logout).
- **`mobile_number_screen.dart`** — खरं Firebase OTP + खालील टेस्ट शॉर्टकट नंबर जोडले:
  - `9999999999` → Firebase OTP (Test OTP: `123456`)
  - `8888888888` → थेट Seller Home
  - `7777777777` → थेट Franchise Home
  - `6666666666` → थेट CP Home
  - `9657741742` → थेट Admin Home
- **`otp_screen.dart`** — खरं Firebase OTP verification जोडलं.
- **`role_selection_screen.dart`** — Role निवडल्यावर Firestore `users` collection मध्ये + SharedPreferences मध्ये सेव्ह होतं.

## ३. पुढची पायरी (Next Steps)
1. **`splash_screen.dart` Auto-Login:** SharedPreferences मधून `selected_role` वाचून थेट संबंधित Home Screen वर पाठवणे. *(कोड तयार आहे, GitHub वर टाकायचा बाकी).*
2. संध्याकाळी लॅपटॉपवर `flutter build apk --release` करून OTP + Firestore टेस्ट करणे.
3. पुढे:
   - Products, Sellers, Orders चा डमी डेटा Firestore वर जोडणे.
   - Cloudflare R2 सेटअप करून इमेज अपलोड जोडणे.
   - Cashfree, Mapbox, Tracelet, Shiprocket जोडणे.

## ४. महत्त्वाचे नियम
- प्रत्येक बदल मोबाईलवरून GitHub वर सेव्ह करून मग Codespace मध्ये `git pull` करायचं.
- APK प्रत्येक वेळी बनवायची गरज नाही; फक्त टेस्टिंगच्या वेळी बनवायची.
- `git add .` कधीही नको.
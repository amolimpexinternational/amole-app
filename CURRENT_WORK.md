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

---

## ५. आजपर्यंतचे नवीन काम — १५ डिसेंबर २०२६

### A. Buyer GPS आणि #ZatPat Local Discovery — निश्चित निर्णय
- #ZatPat उघडताना Buyer चे त्या वेळचे Current GPS एकदाच घ्यायचे.
- त्या GPS पासून 10 km परिसरातील स्थानिक दुकाने / उत्पादने दाखवायची.
- स्क्रीन उघडी असताना सतत GPS tracking किंवा polling करायचे नाही.
- नवीन GPS फक्त #ZatPat पुन्हा उघडल्यावर किंवा Buyer ने Refresh केल्यावर घ्यायचे.
- GPS permission नाकारली किंवा location मिळाली नाही तर स्पष्ट सूचना दाखवायची; चुकीचे location शांतपणे वापरायचे नाही.
- Global Shopping साठी 10 km मर्यादा नाही; संपूर्ण भारत / जागतिक उत्पादने लागू.
- Seller च्या दुकानासाठी खरे Latitude, Longitude, पूर्ण पत्ता, State, District, Taluka आणि Pincode साठवायचे.
- Geohash candidate query नंतर अचूक अंतर तपासून 10 km मधील दुकानेच दाखवायची.
- Pagination, lazy loading, caching आणि कमीतकमी Firestore reads/data transfer वापरायचा.
- GPS, Geohash आणि अंतर मोजणी device वर; Google Maps Platform / Maps API / API key वापरायचे नाही.
- Directions आवश्यक असल्यास Seller coordinates/address वापरून सामान्य Google Maps Directions URL उघडायचा.
- Firestore वापर Spark quota मध्ये ठेवायचा; quota ओलांडल्यास खर्च लागू होऊ शकतो.
- Rider/Delivery/Cargo साठीचे विद्यमान Stand Location नियम वेगळे आहेत; त्यात बदल करायचा नाही.

### B. Seller Product Photo — Crop आणि Compression
- lib/screens/seller/add_product_screen.dart मध्ये Gallery/Camera मधून फोटो निवडण्याच्या flow मध्ये Crop UI जोडले.
- मूळ फोटोची कमाल मर्यादा: 5 MB. त्यापेक्षा मोठा फोटो नाकारायचा.
- Crop नंतर JPEG compression करून 200 KB हे लक्ष्य ठेवले.
- Compression quality आणि dimensions बदलून 200 KB पर्यंत आणण्याचा प्रयत्न होतो.
- 200 KB शक्य नसेल, पण अंतिम फोटो 500 KB किंवा त्यापेक्षा कमी असेल तर स्वीकारायचा.
- 500 KB पेक्षा मोठा compressed फोटो नाकारायचा.
- Main photo आणि जास्तीत जास्त 4 अतिरिक्त फोटो याच flow मधून निवडता येतात.
- Process केलेला फोटो सध्या device च्या temporary directory मध्ये सेव्ह होतो.
- **महत्त्वाचे: Cloudflare R2 upload अजून जोडलेले नाही.** फोटो निवडणे, Crop आणि Compression एवढेच या बदलात झाले आहे; remote storage/upload पूर्ण झालेले नाही.
- lib/models/product_model.dart बदलले नाही; त्यातील image field आणि map serialization आधीपासून उपलब्ध असल्याने या कामासाठी बदल आवश्यक नव्हता.

### C. या फोटो बदलासाठी जोडलेली Dependency
- pubspec.yaml मध्ये flutter_image_compress: ^2.5.1 जोडले.
- image_cropper dependency आधीपासून होती; आता add_product_screen.dart मध्ये वापरली.
- GitHub वरचे code commits:
  - pubspec.yaml — c122b35fcb28013c43617a1b209b454a328b3a54
  - lib/screens/seller/add_product_screen.dart — 88bc9850469bf850fd19d1ab72696359ab79850b

### D. Codespace Pull आणि तपासणी — १५ डिसेंबर २०२६
- git pull --no-rebase --no-edit यशस्वी; GitHub वरील फोटो Crop/Compression बदल Codespace मध्ये आले.
- flutter pub get यशस्वी; flutter_image_compress 2.5.1 आणि त्याच्या आवश्यक dependencies install झाल्या.
- flutter analyze 2>&1 | grep "error •" | head -20 चालवले; output रिकामा होता, म्हणजे या filter ला कोणतीही error • ओळ मिळाली नाही. पूर्ण analyzer summary/exit code स्वतंत्रपणे तपासलेला नाही.
- git status --short मध्ये खालील दोन स्थानिक बदल दिसले:
  - M macos/Flutter/GeneratedPluginRegistrant.swift
  - M pubspec.lock
- git diff --stat: एकूण 2 files changed, 50 insertions(+). हे flutter pub get नंतरचे बदल आहेत.
- हे दोन बदल अजून commit केलेले नाहीत. git add . वापरायचे नाही; पुढे आवश्यक असल्यास फक्त संबंधित files stage करायच्या.

### E. तात्काळ पुढील काम
1. Android Release APK तयार करणे: flutter build apk --release.
2. APK Android फोनवर install करून प्रत्यक्ष Crop आणि Compression तपासणे:
   - 5 MB पेक्षा मोठा मूळ फोटो reject होतो का.
   - Crop UI व्यवस्थित उघडते आणि crop सेव्ह होतो का.
   - फोटो 200 KB पर्यंत compress होतो का; न झाल्यास 500 KB च्या आत स्वीकारतो का.
   - 500 KB पेक्षा मोठा output योग्यरीत्या reject होतो का.
   - Main photo आणि अतिरिक्त 4 फोटो निवडता येतात का.
3. APK Build/फोन चाचणी यशस्वी झाल्यावरच पुढील upload/R2 कामाचे नियोजन करणे.
4. R2 bucket आणि secure upload flow स्वतंत्रपणे सेटअप/मंजूर होईपर्यंत फोटो remote upload झाल्याचा दावा करू नये.

### F. नवीन निर्णयांनी supersede झालेले जुने संदर्भ
- या फाइलच्या जुन्या Next Steps विभागात Mapbox/Tracelet आणि इतर integrations नमूद आहेत. नवीन पुष्टी केलेल्या निर्णयानुसार Buyer local discovery साठी Google Maps Platform / Maps API वापरायचे नाही; directions साठी सामान्य external URL पुरेसा आहे.
- Cloudflare R2 हेच नियोजित media storage आहे; Firebase Storage वापरायचे नाही.
- Firebase Spark plan कायम ठेवायचा; Firebase Blaze upgrade वापरकर्त्याच्या स्वतंत्र स्पष्ट परवानगीशिवाय करायचा नाही.

---

## ६. अद्ययावत स्थिती — १६ डिसेंबर २०२६ (सर्वात नवीन नोंद)

ही नोंद या फाइलमधील जुन्या Next Steps पेक्षा नवीन आणि प्राधान्याची आहे.

### A. पूर्ण झालेले / प्रत्यक्ष तपासलेले
- Android Release APK यशस्वीपणे build झाली.
- Seller test login वापरून Add Product मधून फोटो निवडणे, Crop, preview आणि Save action फोनवर तपासले; वापरकर्त्याने यशस्वी असल्याचे कळवले.
- flutter_image_compress 2.5.1 जोडले; crop flow मध्ये आधीपासून असलेले image_cropper वापरले.
- फोटो मर्यादा: मूळ फोटो max 5 MB; compression target 200 KB; hard max 500 KB; main photo + जास्तीत जास्त 4 अतिरिक्त फोटो.
- फोटो सध्या device temporary directory मध्येच आहे. R2 upload किंवा permanent CDN URL अजून नाही.
- flutter analyze 2>&1 | grep "error •" | head -20 याचा output रिकामा होता. पूर्ण analyzer summary/exit code स्वतंत्रपणे तपासलेला नाही.
- Cloudflare R2 सुरू करून amole-products bucket तयार: APAC, Standard, Private/Public Access Disabled. Public Development URL बंद; Custom Domain आणि CORS अजून configure नाहीत.
- Cloudflare Workers मध्ये amole-upload-api Hello World template तयार करण्याच्या टप्प्यावर आहे; Worker अजून Deploy नाही. R2 binding/upload code नाही.
- स्वतंत्र R2 API Token तयार केलेला नाही. Bucket Binding वापरण्याचा मार्ग विचाराधीन.
- Firestore Console मध्ये वापरकर्त्याने पुष्टी केलेली एकमेव Collection users आहे. एका document मध्ये createdAt, phone, role=buyer, uid fields आहेत. products/sellers/orders collections नाहीत.
- Seller Save action UI मधून यशस्वी झाला; परंतु Firestore मध्ये Product document तयार/जतन झाला आहे याची खात्री नाही. स्वतंत्र verification बाकी.

### B. Firestore Rules ची सध्याची स्थिती — १६ डिसेंबर
वापरकर्त्याने Console मधील पूर्ण Rules दिले. सध्याची मुख्य अट:

    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2027, 1, 13);
    }

- 13 जानेवारी 2027 पूर्वी सर्व Firestore paths साठी सर्वांना read/write परवानगी आहे; authentication, role किंवा ownership तपासणी नाही.
- हे Production साठी असुरक्षित temporary test rules आहेत. Rules अजून बदललेले नाहीत.
- Firestore मधील client-editable users/{uid}.role हा field एकटाच Worker authorization साठी trusted source मानू नये.

### C. सध्या सुरू असलेले काम
- Firebase Auth ID Token ची server-side verification आणि trusted Seller role/ownership ठरवण्याची रचना तपासणे.
- Firestore Rules, Users schema आणि Cloudflare Worker upload architecture चे सुरक्षा परीक्षण.
- Seller ने Save केलेला Product Firestore मध्ये प्रत्यक्ष जातो का आणि Buyer screen ला का दिसत नाही हे तपासणे.
- R2 bucket Private ठेवणे; सुरक्षित upload आणि CDN/custom domain तयार होईपर्यंत public access सुरू करू नये.

### D. पुढील कामाचा क्रम
1. Current branch मधील ProductService, ProductModel, Seller Add Product आणि Seller Products screen पुन्हा inspect करून Firestore write/read समजून घ्या.
2. products collection नसल्याने Seller Save action चा वास्तविक परिणाम शोधा; demo/local save आणि Firestore save वेगळे ओळखा.
3. आधी मंजूर Global Shopping integration करा: lib/screens/buyer/global_shopping_home_screen.dart आणि आवश्यक असल्यास lib/services/product_service.dart. Cart, Product Detail आणि demo fallback न मोडता Buyer ला Firestore products दाखवा. प्रत्येक code edit आधी Marathi explanation आणि स्पष्ट OK घ्या.
4. Seller → Firestore Product → Buyer Global Shopping end-to-end test करा.
5. Firestore schema/ownership आणि default-deny Security Rules design करा; production आधी लागू करा.
6. Firebase ID Token + trusted Seller authorization नंतरच Worker upload endpoint, R2 Bucket Binding, MIME/size validation आणि CDN domain करा.
7. त्यानंतर Cart/Orders, payment sandbox व इतर Stage 3 modules.

### E. R2, खर्च आणि AI साठी सूचना
- Firebase Spark plan कायम ठेवायचा; Blaze किंवा Firebase Storage साठी स्वतंत्र स्पष्ट मंजुरी आवश्यक.
- Flutter App मध्ये R2 secret/API token ठेवायचा नाही. Bucket Private ठेवायचा. Worker Paid किंवा इतर paid feature साठी मंजुरी आवश्यक.
- amole.in domain खरेदी झाले आहे; DNS/custom domain/CDN अजून configure नाही. Nameserver/DNS बदलण्यापूर्वी plan समजावून परवानगी घ्या.
- आधी AGENTS.md, CURRENT_WORK.md, PROJECT_STATUS.md, STAGE_3_FULL_PROMPT.md आणि TESTING_PLAN.md वाचा. १६ डिसेंबरची नोंद जुन्या backend-pending/R2-not-created नोंदींपेक्षा नवीन आहे.
- Codespaces/GitHub free usage जपा; Codespace फक्त Flutter analyze/build/device testing साठी. Login/OTP/logout flow विनाकारण बदलू नका.

---

## ७. Seller Profile + Permanent Seller Public ID — १८ डिसेंबर २०२६

### Code changes committed to main
- `workers/seller-id/src/index.js`: Worker आता Firebase Phone Auth ID Token ची signature, issuer, audience, expiry आणि verified phone number तपासतो. Custom Claim role=seller ची अट काढली; हा endpoint फक्त स्वतःची Seller नोंदणी/Profile save करण्यासाठी आहे. तो Admin/Franchise/CP अधिकार देत नाही.
- Worker एका Firestore transaction मध्ये `sellerProfiles/{uid}`, `users/{uid}` मधील `role: seller`, आणि `counters/sellerPublicId` update करतो. Counter नसल्यास पहिला क्रमांक 1 पासून transaction मध्ये तयार होतो. Existing Seller ID पुन्हा वापरला जातो.
- `lib/services/seller_store_service.dart`: direct client Firestore Profile write ऐवजी Worker ला Firebase ID Token सह Profile पाठवतो आणि Seller Public ID परत घेतो.
- `lib/screens/seller/seller_profile_detail_screen.dart`: save success message मध्ये Seller Public ID दाखवतो.
- `pubspec.yaml` / `pubspec.lock`: विद्यमान transitive http 1.6.0 dependency direct dependency म्हणून नोंदवली.
- `workers/seller-id/README.md`: नवीन endpoint request/response आणि setup checklist नोंदवली.

### अजून पूर्ण/तपासायचे
- Worker Deploy केलेला नाही; Service Account secrets configure केलेले नाहीत.
- Google Cloud Firestore API/IAM/billing परिणाम तपासून स्वतंत्र मंजुरी आवश्यक. कोणताही paid upgrade करू नये.
- Flutter build साठी प्रत्यक्ष Worker URL `--dart-define=AMOLE_SELLER_ID_WORKER_URL=...` द्यावा लागेल.
- Codespace मधून `flutter pub get`, `flutter analyze` आणि Worker runtime/test अजून चालवलेले नाहीत.
- Worker rate limiting, token revocation check आणि production abuse monitoring बाकी आहेत.
- Existing `users/{uid}` document मध्ये role आधीपासून buyer/इतर असल्यास त्याच UID ला Seller म्हणून बदलण्याऐवजी Worker नोंदणी नाकारतो; one mobile = one role नियम जपला जातो.
- Public Profile मध्ये फक्त सार्वजनिक fields ठेवायचे; KYC/बँक/आधार/PAN माहिती या Worker मध्ये पाठवायची नाही.

**स्थिती: Code integration committed; deployment आणि runtime verification pending. याला अजून production-ready किंवा tested म्हणू नये.**

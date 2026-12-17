# 🤖 AGENTS.md — Amole App AI Rulebook

> **हे फाईल कोणत्याही AI (Claude, ChatGPT, DeepSeek, Cursor, इ.) ने सर्वात आधी वाचायची.**
> हे फाईल = नियम + प्रोजेक्ट माहिती + व्यवसाय नियम + तंत्रज्ञान.
> शेवटचं अपडेट: नोव्हेंबर 2026 | शेवटचा commit: `ce900e2`

---

## ०. AI ला सर्वात आधी हे समजलं पाहिजे

### ०.१ कोण काम करतं
- **नाव:** Amol (Amol Impex International)
- **Coding knowledge:** नाही — complete beginner
- **Device:** Android mobile (GitHub app) + Codespace (browser, जुन्या Windows 7 लॅपटॉपवर)
- **भाषा:** मराठी. English technical terms चालतील.
- **Team:** Amol + १ सहकारी

### ०.२ काम कसं चालतं (STRICT)
1. **Amol file चा कोड देतो** (किंवा बदल सांगतो)
2. **AI बदल करून पूर्ण file देतो** (भाग नाही — संपूर्ण!)
3. **Amol copy-paste करतो** (select all → delete → paste → save)
4. **प्रत्येक बदलापूर्वी AI थोडक्यात सांगतो:** कोणती file, का बदलणार
5. **Amol "OK" / "हो" म्हणाल तेव्हाच कोड**
6. **एका वेळी एकच बदल** — एकत्र कधीही नको

### ०.३ भाषा
- **मराठीत** समजाव — technical terms English मध्ये चालतील
- Coding jargon टाळ — सोप्या शब्दांत सांग

---

## १. GOLDEN RULES — कधीही मोडू नका

| # | नियम |
|---|---|
| १ | **`git add .` कधीही नको** — फक्त बदललेल्या files |
| २ | **जुनं code नव्याला overwrite होऊ नये** — हा सर्वोच्च नियम |
| ३ | **`git reset --hard`, `git revert`, branch मागे नेणे — कधीही नको** |
| ४ | **`flutter analyze` errors 0 नसल्यावर commit नको** |
| ५ | **Amol ने test करून OK केल्यावरच commit** |
| ६ | **दुसऱ्याची file duplicate करू नको** — आधी existing तपास |
| ७ | **Dummy data ला real backend ने replace करू नको** — Stage 3 पर्यंत |
| ८ | **फक्त सांगितलेलंच बदल** — unrelated screens बदलू नको |
| ९ | **प्रत्येक बदलापूर्वी विचार + OK माग** |
| १० | **Conflict आला तर स्वतः काही नको** — Amol ला सांग |

---

## २. प्रोजेक्ट — Amole App

**नाव:** Amole
**कंपनी:** Amol Impex International
**Tagline:** "माझा पैसा माझ्या खिशात, आपल्या लोकांचा आपला बाजार"
**Website:** amole.in
**GitHub:** `amolimpexinternational/amole-app` | Branch: `main`
**Platform:** Flutter (Dart) — Android first
**Flutter SDK:** v3.47.1

**काय आहे:** Maharashtra-based Local Social Commerce Super App — JioMart + Paytm + Instagram + Rapido + Swiggy + Porter + Urban Company + IndiaMart सारखं — पण १००% local focus.

---

## ३. ६ User Roles

| Role | काय करतो | Level |
|---|---|---|
| **Buyer** | ग्राहक — खरेदी, ऑर्डर, रिवॉर्ड | User |
| **Seller** | विक्रेता — sub-types खाली | Area |
| **Franchise** | एरिया प्रमुख — seller KYC, ads approval | Pincode/Taluka |
| **Channel Partner (CP)** | जिल्हा प्रमुख — multiple franchises | District |
| **Admin** | सुपर — संपूर्ण प्लॅटफॉर्म | National |
| **Promoter** | Buyer जो mini-seller झाला — catalog share करतो | User |

**Seller sub-types:** Local/ZatPat, Global Shopping, Service Provider, Hotel, Cargo, Delivery Boy, Rider

**Hierarchy:** Admin → CP → Franchise → Seller → Buyer
**Promoter** — Franchise अंतर्गत, seller products promote करतो

---

## ४. १२ मुख्य Modules (Grid Icons)

| # | Module | काय | स्थिती |
|---|---|---|---|
| १ | **Global Shopping** | देशभर products, Shiprocket shipping | ✅ Demo |
| २ | **Taxi/Rikshaw** | Ride booking, GPS driver | ✅ Demo |
| ३ | **ZatPat** | 10km local quick delivery | ✅ Demo |
| ४ | **Hotel Food** | Restaurant food delivery | ✅ Demo |
| ५ | **Services & Repair** | Plumber, electrician, इ. | ✅ Demo |
| ६ | **Parcel Cargo** | Cargo/luggage transport | ✅ Demo |
| ७ | **Resale/Rent** | Used goods + rent | ✅ Demo |
| ८ | **Kirana Mart** | Grocery (ZatPat चं variant) | ✅ Demo |
| ९ | **Jobs** | Job portal (seeker + employer) | ✅ Demo |
| १० | **Mom's Miracle** | Baby/kids products | ✅ Demo |
| ११ | **Manufacturer** | B2B (IndiaMart सारखं) | ⏳ Coming Soon |
| १२ | **Farmers & Vegetable** | शेतकरी थेट विक्री | ⏳ Coming Soon |

### ४.१ Module तपशील

**Global Shopping:**
- Buyer-facing e-commerce home
- Product grid (2 col), category filter, search, offers slider
- Product detail → Add to cart → Checkout
- Shipping: Shiprocket (Stage 3)
- Delivery: देशभर

**ZatPat / Kirana Mart:**
- 10km radius local shops
- Product list sorted by distance
- Delivery charge: 3km ₹30, 5km ₹45, 7km ₹60, 10km ₹100
- Cart bar at bottom
- Same file — `initialCategory` + `title` parameters

**Hotel Food:**
- 10km hotels list
- Menu per hotel
- Shared cart with other modules
- Hotel orders screen for seller

**Taxi/Rikshaw:**
- Vehicle type: Bike, Rickshaw, Car5, Car7, SUV
- GPS pickup + area name (Geocoding)
- Google Maps button
- Fare chart per vehicle
- Driver nearby (Stage 3)

**Services & Repair:**
- Service categories (electrician, plumber, etc.)
- Requirement form
- Provider accepts (Demo buttons)
- Report, bill, code (7359 demo)

**Parcel Cargo:**
- Vehicle types (Three Wheeler, 1-ton, 2-ton, Container)
- 30km = ₹465 (Three Wheeler)
- GPS pickup
- Real rates pending (Stage 3)

**Resale/Rent/Jobs:**
- Post fee ₹50
- My posts (Edit/Delete)
- 30 days expiry
- Jobs (separate detailed portal)

**Mom's Miracle:**
- Baby/kids products (5 demo)
- Chips filter, search
- Same product card as Global Shopping

**Jobs (मोठं):**
- ३ tabs: नोकऱ्या शोधा / माझे प्रोफाइल / कर्मचारी शोधा
- Apply fee: ₹30
- Resume builder (free)
- Post requirement (free)

---

## ५. व्यवसाय नियम (Business Rules)

### ५.१ Commission Split
- **Company: 10%**
- **Promoter: 5%** (reward points मध्ये)
- **Referral: 0.25%**
- **Franchise: 1%**
- **CP: 0.25%**
- **Seller: बाकी** (delivery charge वजा करून)

### ५.२ Reward Points
- 1 pt = ₹1
- 3 महिन्यांत expire
- Checkout मध्ये वापरता येईल
- Transfer होत नाहीत
- मिळतात: खरेदीवर 2%, referral 0.25%, ad poll answer, lucky draw

### ५.३ Settlement
- **Buyer → Amole (full amount)**
- **Return window (7 दिवस) संपल्यावर → Seller ला payment** (Amazon सारखं)
- Delivery charge वजा करून
- Cashfree (Stage 3)

### ५.४ पेमेंट
- संपूर्ण रक्कम Amole कंपनीकडे
- 7 दिवसांनंतर seller ला
- ZatPat/Hotel: 100% online (Stage 3)

### ५.५ Ads (जाहिरात) — २ प्रकार

**फ्री ऑफर (Create Offer Free):**
- फक्त **Seller**
- **फक्त स्वतःच्या जिल्ह्यात** दिसते (आपोआप)
- फ्री

**पेड ऑफर (Create Top Offer):**
- **Seller, Franchise, CP, Admin**
- **देशात कुठेही** (राज्य→जिल्हा→तालुका→पिनकोड)
- फी लागते
- वैधता: **कमाल 7 दिवस** (auto-delete)
- Preview → Edit → Approval/Live

**Ads (जाहिरात तयार करा):**
- **Seller** → Franchise → CP → Admin approval
- **Franchise/CP/Admin** → **थेट Live** (approval नाही)
- Admin = संपूर्ण edit + delete
- Content: Text/Photo/Video
- Budget: किमान ₹100
- Duration: 1-7 दिवस
- Poll question + Age/Gender/Time targeting
- Hierarchical location (राज्य→जिल्हा→तालुका→पिनकोड)

**Ads Revenue Split (poll reply):**
- Buyer 35%, Franchise 15%, CP 5%, Referrer 5%, Ad Generator 10%, Company 30%
- Cost per poll: ₹0.10 text, ₹0.25 photo, ₹0.50 video

### ५.६ आठवडी बाजार (Weekly Market)
- दर **शनिवारी 3-12 PM**
- CP/Admin create करतात (तारीख, वेळ, परिसर)
- Seller/Promoter/Franchise/CP/Admin catalog तयार करतात
- **₹50 fee** (promoter साठी) — seller फ्री
- **30 दिवस auto delete**
- ON/OFF toggle प्रत्येक catalog ला

### ५.७ Lucky Draw
- तिकीट ₹5
- Draw: **दररोज 4:00 PM**
- Cutoff: 3:50 PM
- Winner: priority (90 days purchase history)
- 50% company, 50% winners (20% participants) — reward points मध्ये

### ५.८ KYC
- **Seller:** आधार, पॅन, बँक, पत्ता, फोटो, सेल्फी, GPS (Franchise verify — 72hrs)
- **Franchise:** आधार, पॅन, बँक, पत्ता (CP verify)
- **Promoter:** आधार, पॅन, पत्ता (Franchise verify)

### ५.९ Subscription Plans
| Plan | किंमत | कालावधी | Products | Ads Free |
|---|---|---|---|---|
| 1 | Free | कायम | 5 | 1 |
| 2 | ₹499 | 5 महिने | 10 | 5 |
| 3 | ₹999 | 1 वर्ष | 20 | - |
| 4 | ₹1,500 | 1 वर्ष | 100 | - |

### ५.१० Jobs
- **Apply fee: ₹30** (contact दिसण्यासाठी)
- **Resume builder: Free**
- **Post requirement: Free**
- **Post कोणी केली** — फक्त Franchise/CP/Admin बघू शकतात

### ५.११ Delivery Charge
- ZatPat/Hotel: 3km ₹30, 5km ₹45, 7km ₹60, 10km ₹100
- Global Shopping: Shiprocket (Stage 3 — स्थानिक charge नाही)
- Parcel Cargo: वाहन नुसार वेगळं

### ५.१२ रद्दबातल नियम
- **Order return window:** 7 दिवस
- **Settlement:** 7 दिवसांनंतर
- **Ads validity:** 1-7 दिवस (auto-delete)
- **Weekly Market catalog:** 30 दिवस (auto-delete)
- **Reward points:** 3 महिने (expire)

---

## ६. तंत्रज्ञान (Tech Stack)

### ६.१ सध्याचं (Stage 2 — Demo)
- Flutter 3.47.1, Dart
- Static in-memory data (dummy)
- **Firebase packages आहेत पण initialize नाही**
- `services/` folder नाही
- **कोणतंही backend नाही**

### ६.२ Stage 3 (भविष्य — user म्हणाल तेव्हाच)
| Technology | कशासाठी | पर्याय |
|---|---|---|
| **Firebase** | Auth (Phone OTP), Firestore, Storage, Functions, FCM | — |
| **Cashfree** | Payment (Easy Split) | Razorpay |
| **Shiprocket** | Global Shopping shipping | NimbusPost (स्वस्त) |
| **Mapbox** | Maps (Google पेक्षा स्वस्त) | Google Maps |
| **Tracelet** | 250m location tracking | — |
| **GeoFlutterFire** | जवळचे drivers | Geohash |
| **Cloud Functions** | Settlement, Lucky Draw, Weekly Market, TTL | — |

### ६.३ Installed Packages
firebase_core, firebase_auth, cloud_firestore, google_sign_in,
shared_preferences, flutter_svg, cached_network_image, intl,
image_picker, file_picker, geolocator, geocoding, wakelock_plus,
share_plus 13.3.1, url_launcher


### ६.४ Firebase Firestore Collections (Stage 3 साठी तयार)

users, sellers, franchises, channel_partners, promoters, buyers,
products, orders, order_groups, ads, offers, weekly_market,
weekly_market_catalogs, ads_watched, transactions, wallets,
notifications, chats, lucky_draw



---

## ७. Stage strategy

| Stage | काय | स्थिती |
|---|---|---|
| **Stage 1** | UI/Screen development | ✅ पूर्ण |
| **Stage 2** | Demo (dummy data, navigation, user flow) | 🟡 **सध्या इथे** |
| **Stage 3** | Real backend (Firebase + Cashfree + Shiprocket + Mapbox + Tracelet) | ⏳ **user म्हणाल तेव्हाच** |

**⚠️ Stage 3 user म्हणाल तेव्हाच सुरू कर — स्वतःहून नको.**

---

## ८. Project Structure


lib/
├── constants/      app_colors, app_strings
├── data/           ads, buyer_*, delivery_rates, listings, parcel,
│                   product_database, ride_rates, services, transactions,
│                   zatpat_data, kids_demo
├── models/         ad, business_profile, notification, product,
│                   seller, subscription, transaction
├── screens/
│   ├── admin/      (~22 + weekly_market_create)
│   ├── buyer/      (~40 + promoter_kyc)
│   ├── channel_partner/
│   ├── common/
│   ├── delivery/
│   ├── franchise/
│   ├── rider/
│   ├── seller/     (+ expenses_wallet, registration/)
│   ├── shared/     (chat, top_offer_create, weekly_market_catalog)
│   └── user/
├── services/       (stand_location_service — active)
├── widgets/        ad_feed, home_services_grid, notification_list,
│                   offers_slider, seller_delivery_tiles
├── main.dart
└── main_demo_franchise.dart




---

## ९. नवीन task कसा handle करायचा

### प्रत्येक task साठी हे क्रम पाळा:

**Step 1:** Amol चा request सोप्या शब्दांत समजून घे
**Step 2:** संबंधित existing code तपास (file मागून वाच)
**Step 3:** थोडक्यात सांग:
- आधी काय आहे
- काय बदलणार
- कोणती file
- बदलाचा उद्देश
**Step 4:** Amol "OK" / "हो" म्हणाल तेव्हाच **पूर्ण file चा कोड** दे (भाग नको)
**Step 5:** Amol copy-paste करेल → test करेल
**Step 6:** OK म्हणाल तेव्हाच पुढचा बदल
**Step 7:** Important feature झाल्यावर `PROJECT_STATUS.md` update सांग

---

## १०. महत्त्वाचे patterns (आधीच्या कामातून)

### १०.१ ElevatedButton Row मध्ये
```dart
ElevatedButton(
  style: ElevatedButton.styleFrom(minimumSize: const Size(0, 44)),
  ...
)


का: main.dart theme मध्ये minimumSize: Size(double.infinity, 52) आहे — Row मध्ये पूर्ण रुंदी घेऊन मजकूर मोडतो.

actionsPadding: const EdgeInsets.only(right: 8),
actions: [
  IconButton(favorite) — 40x40, iconSize 22,
  SizedBox(width: 2),
  Padding(right: 16,
    Badge(child: IconButton(cart, 40x40, iconSize 24))
  ),
]


१०.३ Hierarchical Location Picker

Reference file: admin_create_ad_screen.dart

· _locationData — Map<State, Map<District, Map<Taluka, List<Pincode>>>>
· _selectedStates, _selectedDistricts, _selectedTalukas, _selectedPincodes — Sets
· _showLocationPicker() — BottomSheet with CheckboxListTile
· _locationChip() — Display + count
· "सर्व निवडा" / "सर्व काढा" toggle

१०.४ ON/OFF Toggle Pattern

```dart
'active': true,  // field
// Card border based on active
// Switch → _toggleX(index, value)
// Status auto-adjust (Active ↔ Inactive)
// Snackbar feedback
```

१०.५ Tabs Pattern

```dart
int _selectedTab = 0;
List<Map<String, dynamic>> get _filtered {
  switch (_selectedTab) { ... }
}
Widget _buildTab(int index, String label, int count) { ... }
// AppBar bottom: PreferredSize + Row of _buildTab
```

१०.६ Preview + Edit pattern

· Primary button = Preview (dialog)
· Icon button = Edit (full screen)
· Icon button = Delete (confirm)

१०.७ Quick Action pattern (franchise/CP/Admin)

```dart
Card(
  child: ListTile(
    leading: Icon,
    title: Text,
    subtitle: Text,
    trailing: chevron_right,
    onTap: Navigator.push
  )
)
```

---

११. Terminal commands (Codespace)

```bash
# Pull
git pull --no-rebase --no-edit

# Packages
flutter pub get

# Analyze
flutter analyze 2>&1 | grep "error •" | head -20

# Run demo
flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0 --release

# Build APK
flutter build apk --release
# → build/app/outputs/flutter-apk/app-release.apk

# Map regenerate (commit आधी)
python3 tools/make_map.py
```

⚠️ q दाबू नको (--release मध्ये) — Ctrl+C वापर
⚠️ gradle 8G नको — 2048m ठेव (android/gradle.properties)

---

१२. Git safety (आवश्यक)

✅ करा:

· फक्त बदललेल्या files git add <file1> <file2>
· Amol OK नंतरच commit
· python3 tools/make_map.py commit आधी
· PROJECT_STATUS.md update मोठ्या बदलानंतर

❌ कधीही नको:

· git add .
· git reset --hard
· git revert
· Branch मागे नेणे
· जुना commit checkout
· स्वतः conflict resolve

Conflict असल्यास:

1. स्वतः काही नको
2. Amol ला सोप्या भाषेत सांग
3. Amol च्या परवानगीनेच पुढे

मोबाईल → Codespace conflict:

```bash
git stash push -u -m "backup"
git pull --no-rebase --no-edit
git stash pop
# Conflict: git checkout --theirs <file> → git add <file> → git stash drop
```

---

१३. सध्याची स्थिती (नोव्हेंबर 2026)

· Stage 2 (Demo) — बहुतेक पूर्ण
· शेवटचा commit: ce900e2
· flutter analyze: 0 errors ✅
· APK: Build बाकी
· Warnings: ~२०८ (deprecated/unused — Stage 3 पर्यंत नको)

बाकी काम:

· Codespace मध्ये APK build
· Mobile वर सर्व screens test
· Codespace मध्ये APK build

---

१४. अजून वाचायच्या फाइल्स (या फाईल नंतर)

File काय
PROJECT_STATUS.md सविस्तर बदलांची नोंद
PROJECT_MAP.md प्रत्येक file काय करते
STAGE_3_FULL_PROMPT.md Stage 3 पूर्ण योजना

---

१५. मदत हवी असल्यास

· File नावं confusion: PROJECT_MAP.md बघ
· काय बदललं: PROJECT_STATUS.md बघ
· कसं बदलायचं: हे फाईल (AGENTS.md)
· भविष्य: STAGE_3_FULL_PROMPT.md

हे फाईल = AI साठी "संविधान". यात बदल केल्याशिवाय काहीही नियम मोडू नका.

```

---

---

## १६. अंतिम व्यवसाय नियम — Unique ID, Pincode Mapping, Hierarchy, Admin Fallback आणि Referral

**महत्त्वाचे:** या विभागातील नियम हे Amole च्या नवीन आणि अंतिम Business Rules आहेत. जुन्या विभागात यांच्याशी विसंगत असा सामान्य Hierarchy उल्लेख असल्यास या विभागातील तपशीलवार नियम प्राधान्याने लागू होतील. कोणताही AI Agent किंवा Developer याच्या विरुद्ध स्वतःहून नियम, Mapping किंवा Reward पद्धत बदलणार नाही. बदल करण्यापूर्वी Amol ची स्पष्ट परवानगी घ्यावी.

### १६.१ Roles आणि मुख्य Hierarchy

मुख्य Roles:
- Buyer (ग्राहक)
- Seller (विक्रेता)
- Franchise
- Channel Partner (CP)
- Admin
- Promoter (Buyer जो products promote करतो)

सामान्य कार्यपद्धती:
**Admin → Channel Partner → Franchise → Pincode → Buyer / Seller**

Promoter हा Franchise च्या कार्यक्षेत्रातील mini-seller आहे. Promoter ची ही भूमिका Buyer/Seller च्या Pincode आणि Referral नियमांना बदलत नाही.

### १६.२ Pincode आणि Franchise Mapping

1. प्रत्येक Buyer आणि Seller हा स्वतःच्या Pincode शी जोडलेला असेल.
2. प्रत्येक Pincode ला सामान्य परिस्थितीत एकच Franchise आणि एकच CP जोडलेला असेल.
3. एका Franchise कडे किमान १ आणि कमाल ५ Pincode असू शकतात.
4. त्या Pincode मध्ये Registration झालेले Buyer आणि Seller संबंधित Franchise च्या कार्यक्षेत्रात येतील.
5. Franchise Registration Screen मध्ये Pincode निवडण्याची/जोडण्याची सध्याची सुविधा कायम ठेवावी; ती विनाकारण काढू नये.
6. Pincode, Franchise आणि CP यांचे संबंध Database मध्ये स्वतंत्रपणे जतन करावेत.

### १६.३ जिल्हा आणि CP मर्यादा

1. एका जिल्ह्यात किमान १ आणि कमाल ५ Channel Partners असू शकतात.
2. CP साठी CP-1, CP-2, CP-3, CP-4 आणि CP-5 असे जिल्हास्तरीय पर्याय/slots असावेत.
3. एका CP कडे किमान १ आणि कमाल २०० Franchise असू शकतात. **२०० ही मर्यादा Franchise ची आहे; Pincode ची नाही.**
4. कोणत्या CP कडे कोणत्या Franchise असतील हे Admin ठरवेल आणि बदलू शकेल.
5. CP-1 ते CP-5 हे जिल्ह्यातील allocation slots आहेत; त्यांचा वापर कायमस्वरूपी User Unique ID म्हणून करू नये.

### १६.४ Admin Fallback — Franchise किंवा CP नसले तरी कामकाज सुरू राहिले पाहिजे

**मुख्य नियम: कोणत्याही भागात Franchise किंवा CP नसल्यामुळे Buyer/Seller Registration, व्यवहार किंवा इतर उपलब्ध App Operations थांबता कामा नयेत.**

**A. Pincode मध्ये Franchise नियुक्त नाही किंवा Franchise OFF आहे:**
- त्या Pincode मधील Buyer आणि Seller यांचे कामकाज सुरू राहील.
- ते थेट Admin च्या व्यवस्थापनाखाली राहतील.
- CP अस्तित्वात आणि ON असल्यास CP चे स्वतंत्र कामकाज सुरू राहील; Franchise नसल्यामुळे CP किंवा इतर भाग बंद करू नयेत.
- नवीन Franchise नियुक्त होईपर्यंत किंवा विद्यमान Franchise पुन्हा ON होईपर्यंत Admin Fallback लागू राहील.

**B. जिल्ह्यात CP नियुक्त नाही किंवा CP OFF आहे:**
- त्या जिल्ह्यातील ON असलेल्या Franchise चे कामकाज सुरू राहील; त्या थेट Admin च्या व्यवस्थापनाखाली राहतील.
- Buyer आणि Seller यांचे Registration व व्यवहार सुरू राहतील आणि आवश्यकतेनुसार ते Admin च्या व्यवस्थापनाखाली राहतील.
- नवीन CP नियुक्त होईपर्यंत किंवा विद्यमान CP पुन्हा ON होईपर्यंत Admin Fallback लागू राहील.

**C. Status बदलताना आवश्यक संरक्षण:**
- CP OFF झाला म्हणून त्याच्या अंतर्गत असलेल्या Franchise आपोआप OFF करू नयेत.
- Franchise OFF झाला म्हणून त्या Pincode मधील Buyer किंवा Seller OFF करू नयेत.
- Franchise/CP नसणे किंवा OFF असणे यामुळे Buyer/Seller चे खाते, Login, Products, Orders, Transactions किंवा Rewards बंद/डिलीट करू नयेत.
- नवीन CP/Franchise नियुक्त झाल्यावर Admin नवीन Mapping लागू करू शकतो. Mapping बदलल्यामुळे User ची जुनी ओळख किंवा व्यवहार बदलू नयेत.
- Admin Fallback ही प्रत्यक्ष कार्यरत व्यवस्था असावी; फक्त UI मधील label नसावा.

### १६.५ Unique ID — कायमस्वरूपी ओळख

1. प्रत्येक Buyer, Seller, Franchise, CP आणि Admin यांना स्वतंत्र, Unique आणि कायमस्वरूपी ID द्यावा.
2. उदाहरणार्थ ID formats:
   - Buyer: AM-BYR-000001
   - Seller: AM-SEL-000001
   - Franchise: AM-FRN-000001
   - CP: AM-CP-000001
   - Admin: AM-ADM-000001
3. वरील formats ही उदाहरणे आहेत; प्रत्यक्ष ID तयार करताना Duplicate होणार नाही याची Database/Backend स्तरावर खात्री करावी.
4. Unique ID एकदा तयार झाल्यावर बदलू नये.
5. Pincode, Franchise, CP, जिल्हा किंवा Admin Mapping बदलले तरी User चा Unique ID बदलू नये.
6. Pincode, assignedFranchiseId, assignedCpId, managementType आणि status यांसारखी बदलू शकणारी माहिती Unique ID मध्ये Embed करू नये; ती स्वतंत्र Database Fields मध्ये ठेवावी.
7. Admin Fallback लागू असल्यास संबंधित व्यवस्थापनाची नोंद स्पष्टपणे ठेवावी.

### १६.६ Referral Link / Code आणि Referral Reward Points

Referral चे दोन स्वतंत्र प्रकार आहेत. त्यांची नोंद आणि Reward Eligibility एकमेकांत मिसळू नये.

**A. Buyer → नवीन Buyer (Reward पात्र Referral):**
1. फक्त आधीपासून Platform वर असलेला Buyer नवीन Buyer ला स्वतःच्या Referral Code/Link ने जोडू शकतो.
2. नवीन Buyer चा Mobile Number पहिल्यांदाच Amole Platform शी जोडला गेला पाहिजे.
3. पात्र Referral झाल्यास Referrer म्हणून त्या जुन्या Buyer चा Unique ID कायम जतन करावा.
4. या Buyer-to-Buyer Referral नियमांतर्गतच Referral Reward Points मिळू शकतात.
5. त्याच Mobile Number साठी पुन्हा Registration किंवा Referral करून दुसऱ्यांदा Reward मिळू नये.
6. Referral Relationship एकदा निश्चित झाल्यावर सामान्य Profile Edit मधून बदलता येऊ नये.
7. Reward Points ची प्रत्येक पात्र नोंद स्वतंत्र Reward Ledger मध्ये ठेवावी, जेणेकरून पुढील व्यवहार, तपासणी आणि Audit करता येईल.

**B. Seller / Franchise / CP → नवीन Buyer (Admin Referral; Reward नाही):**
1. Seller, Franchise आणि CP त्यांच्या App मधून कोणत्याही नवीन Buyer ला Join होण्यासाठी Link/Code देऊ शकतात.
2. या उद्देशासाठी वापरली जाणारी Link/Code ही **Admin ची** असेल.
3. अशा Link/Code वरून आलेला नवीन Buyer थेट Admin च्या Referral खाली जोडला जाईल.
4. Link/Code देणाऱ्या Seller, Franchise किंवा CP ला या Join मुळे Referral Reward Points मिळणार नाहीत.
5. आवश्यक असल्यास Link कोणी Share केली याची माहिती फक्त Reporting/Audit साठी स्वतंत्रपणे ठेवता येईल; पण त्यामुळे Referral Owner किंवा Reward Owner बदलणार नाही. Referral Owner Admin च राहील.
6. या प्रकाराला Buyer-to-Buyer Reward Referral समजू नये.

**C. Referral Data आणि सुरक्षा:**
- referredById / referralOwnerId, referralType, rewardEligible, registeredAt आणि आवश्यक inviter/reporting माहिती स्वतंत्रपणे साठवावी.
- Mobile Number प्रथमच जोडला गेला आहे का हे Backend/Database स्तरावर तपासावे; फक्त UI वर अवलंबून राहू नये.
- Referral Owner आणि Reward Eligibility बाबत Client App ला स्वतःहून मनमानी बदल करता येऊ नयेत.
- Referral Reward Points ची पात्रता आणि प्रत्यक्ष Reward Credit या दोन स्वतंत्र नोंदी असाव्यात.
- आधीपासून असलेल्या Commission Split नियमांमध्ये बदल करायचा असल्यास Amol ची स्वतंत्र परवानगी आवश्यक आहे. या Referral नियमांमुळे Commission Split आपोआप बदलत नाही.

### १६.७ AI Agent / Developer साठी अंमलबजावणीचे नियम

1. कोणताही Unique ID, Pincode Mapping, CP/Franchise Assignment, Admin Fallback किंवा Referral बदल करण्यापूर्वी संबंधित विद्यमान Files आणि Database Structure तपासावी.
2. आधीपासून तयार असलेल्या Screens, Login, OTP, Registration किंवा इतर काम करणाऱ्या सुविधांना विनाकारण बदलू किंवा बंद करू नये.
3. Demo/Mock Data आणि प्रत्यक्ष Firebase Data यांत फरक स्पष्ट ठेवावा. Demo Data ला Real Data असल्याचे दाखवू नये.
4. Firebase/Firestore मध्ये नियम लागू करताना आवश्यक Backend Validation आणि Security Rules लक्षात घ्यावेत.
5. नवीन नियमांची अंमलबजावणी करण्यापूर्वी Amol ला कोणत्या Files बदलणार आणि का हे मराठीत सांगून स्पष्ट OK घ्यावे.
6. एका वेळी एकच बदल करावा. Amol ने दिलेली संपूर्ण File तपासूनच पूर्ण Updated File द्यावी.
7. या विभागातील नियमांबाबत शंका किंवा परस्परविरोध आढळल्यास स्वतःहून निर्णय न घेता Amol ला विचारावे.



## १७.६ FINAL REFERRAL RULE — AMOL CONFIRMED (१४ DECEMBER २०२६)
हा नियम Section १६.६ मधील Referral नियमांवर प्राधान्याने लागू होईल:
- Referral देणारा (Referrer) Buyer, Seller, Franchise, CP किंवा Admin असू शकतो.
- मात्र Referral Reward Points मिळण्याचा अधिकार फक्त Referrer म्हणून असलेल्या Buyer ला आहे. Seller, Franchise, CP आणि Admin यांना Referral Reward Points कधीही मिळणार नाहीत.
- उदाहरण: X हा Buyer स्वतःची Referral Link/Code Y या नवीन Buyer ला देतो. Y ने केलेल्या प्रत्येक पात्र खरेदीवर X Buyer ला Referral Reward Points मिळतील.
- Seller/Franchise/CP/Admin ने Link/Code share करून नवीन Buyer जोडला तरी attribution नोंदवता येईल; पण त्या non-Buyer referrer ला कोणतेही Referral Reward Points मिळणार नाहीत.
- Referral attribution नवीन Buyer च्या registration वेळी validate करून कायमचा/immutable ठेवायचा. पुढे Buyer/Seller चा Pincode, Franchise किंवा CP mapping बदलला तरी referral owner बदलणार नाही.
- Duplicate/pre-existing mobile किंवा self-referral ला नवीन referral reward देऊ नये. Reward ledger मध्ये प्रत्येक पात्र खरेदीचा स्वतंत्र, auditable entry ठेवावा; duplicate order/payment callbacks मुळे दुहेरी reward नको.
- Reward फक्त पात्र खरेदीवर द्यायचा; cancelled/refunded/returned orders बाबत reward reversal/eligibility चे अचूक timing Finance/Reward implementation आधी Amol कडून निश्चित करायचे.
- आधीच्या business rule मधील Referral 0.25% दराचा संदर्भ कायम आहे; तो प्रत्येक खरेदीच्या reward calculation मध्ये वापरण्यापूर्वी commission/reward ledger शी जुळवून तपासायचा. दर बदलल्याचे Amol ने सांगितलेले नाही.
- Referral Code/Link हा Public Unique ID पेक्षा वेगळा secure token असू शकतो; user ID आणि referral attribution वेगळे fields/records म्हणून ठेवायचे.


---

# १७. DECEMBER २०२६ — सध्याचे अधिकृत निर्णय व नियम

हा विभाग जुन्या विसंगत तांत्रिक/Referral नोंदींपेक्षा प्राधान्याने लागू होईल. जुने विभाग इतिहास म्हणून ठेवले आहेत.

## १७.१ सध्याचा टप्पा — संपूर्ण App Testing
- सुमारे २५ लोकांच्या मोबाईलवर संपूर्ण Amole App End-to-End Testing करायचे.
- फक्त Login किंवा Screens नाहीत; Buyer, Seller, Franchise, CP आणि Admin यांचे संपूर्ण workflows तपासायचे.
- Seller किमान १० Products List करेल; फोटो, Buyer ला Product दिसणे, Cart, Checkout, Order, Seller Order Handling, status आणि notifications तपासायचे.
- Payment फक्त Sandbox/Test किंवा simulated mode मध्ये. Amol ची स्वतंत्र परवानगी नसताना खरे पैसे नाहीत.
- १०–२० मोबाईलवर प्रत्यक्ष OTP; उर्वरितांसाठी Firebase Test Phone Numbers. Test Numbers हे Production OTP नाहीत.
- सर्व issues नोंदवून दुरुस्त करायचे. Amol च्या प्रत्यक्ष OK शिवाय workflow पूर्ण मानू नये.

## १७.२ Tech Stack आणि खर्च मर्यादा
| काम | अधिकृत निवड |
|---|---|
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| Images / Files | Cloudflare R2 only |
| Notifications | Firebase Cloud Messaging |
| Payments | Cashfree |
| Maps | Mapbox |
| Location | Tracelet |

- Firebase Spark Plan वरच राहायचे. Amol ची स्वतंत्र परवानगी नसताना Blaze Upgrade नाही.
- Firebase Storage वापरायचे किंवा Enable करायचे नाही. Images/Files साठी Cloudflare R2.
- Firebase Functions deployment ला billing लागू होऊ शकते. Spark वर राहून Cloudflare Workers सारखा सुरक्षित Backend पर्याय तपासता येईल; अंतिम निवड Amol च्या मंजुरीशिवाय नाही.
- Production OTP provider, SMS खर्च आणि DLT बाबी आधी स्पष्ट करायच्या. १०–२० OTP मोफत असतील असे गृहीत धरू नये.
- R2 secret/access keys Flutter App मध्ये ठेवायच्या नाहीत. Secure Backend/Worker मधून authenticated upload करावा.
- Paid plan, SMS credits, Cloud Billing किंवा इतर खर्च सुरू करण्यापूर्वी परवानगी घ्यावी.

## १७.३ User Scale आणि Product Capacity Targets
- १ CP → १० Franchise.
- १ Franchise → १,००० Seller आणि ५,००० Buyer.
- प्रत्येक Seller किमान १० Products List करेल.
- ६ महिन्यांत १० CP आणि १२ महिन्यांत ३६ CP हे लक्ष्य.

| टप्पा | CP | Franchise | Seller | Buyer | किमान Products |
|---|---:|---:|---:|---:|---:|
| १ CP | १ | १० | १०,००० | ५०,००० | १,००,००० |
| ६ महिने | १० | १०० | १,००,००० | ५,००,००० | १०,००,००० |
| १२ महिने | ३६ | ३६० | ३,६०,००० | १८,००,००० | ३६,००,००० |

ही capacity-planning targets आहेत; हमी दिलेली संख्या नाही. Database, media, search, pagination, indexes, security आणि खर्च या scale नुसार तपासायचे.

## १७.४ Permanent Unique ID
- प्रत्येक Buyer, Seller, Franchise, CP आणि Admin ला स्वतंत्र, कायमस्वरूपी Public Unique ID.
- उदाहरण formats: AM-BYR-000001, AM-SEL-000001, AM-FRN-000001, AM-CP-000001, AM-ADM-000001.
- Firebase Auth UID हा authentication identity; Public ID हा वेगळा readable identifier.
- Public ID सुरक्षित Backend मधून atomic/transactional पद्धतीने तयार करावा; Client App ने sequence स्वतः वाढवू नये.
- Pincode, District, assignedFranchiseId, assignedCpId आणि status हे स्वतंत्र बदलणारे mapping fields; Unique ID मध्ये embed करू नयेत.
- CP-1 ते CP-5 हे District allocation slots आहेत; permanent User IDs नाहीत.
- Referral Code/Link हा Public Unique ID पेक्षा वेगळा secure token असू शकतो.


### १७.४.१ One Mobile Number — One Account — One Role (Amol-confirmed)
- एक मोबाइल नंबर = एक Firebase Authentication account = एक Public Unique ID = एक Role.
- एकाच मोबाइल नंबरवर Buyer आणि Seller किंवा इतर दोन वेगवेगळे Role/Profile तयार करता येणार नाहीत.
- Buyer ने Seller व्हायचे असल्यास किंवा Seller ने Buyer म्हणून खरेदी करायची असल्यास, सध्याच्या account मधून Logout करून दुसऱ्या मोबाइल नंबरने नोंदणीकृत account मध्ये Login करायचे.
- Buyer, Seller, Franchise आणि CP यांसह प्रत्येक Role account चे स्वतंत्र Profile, कायमस्वरूपी Public Unique ID आणि लागू असल्यास स्वतंत्र Public Share Link असतील.
- मोबाइल नंबर, नाव, पत्ता, Pincode, District किंवा Subscription बदलल्याने आधीचा Public Unique ID बदलू नये.
- Role uniqueness आणि mobile-number uniqueness फक्त UI वर अवलंबून ठेवू नयेत; Authentication/Backend आणि Firestore Security Rules मध्येही enforce करायचे.
- विद्यमान account चा Role बदलणे, दोन accounts merge करणे किंवा एका मोबाइल नंबरला दुसरा Role जोडणे Amol च्या स्पष्ट मंजुरीशिवाय करू नये.


### १७.४.२ Seller Public Profile, Catalog आणि Individual Product/Service Links (Amol-confirmed)
- Seller ला स्वतःची Public Profile Link वेबसाइटसारखी वापरता आणि WhatsApp/इतर माध्यमांत share करता आली पाहिजे.
- Seller Profile मध्ये दुकान/व्यवसायाची माहिती आणि त्याच्या Catalog कडे जाण्याचा पर्याय असावा.
- Seller ला स्वतंत्र Catalog Link share करता आली पाहिजे; त्या Catalog मध्ये त्याचे Products आणि Services एकत्र दाखवता येतील.
- Catalog मधील प्रत्येक Product किंवा Service साठी स्वतंत्र permanent ID आणि स्वतंत्र shareable detail link असावी.
- Profile, Catalog आणि Individual Product/Service या तिन्ही public links login शिवाय पाहता याव्यात. Add to Cart, Order किंवा booking सारख्या कृतींसाठी Login आवश्यक.
- प्रत्येक Seller ची Profile Link आणि Catalog Link एकाच Seller account/Public ID शी जोडलेली असावी; प्रत्येक Product/Service link योग्य item ID शी जोडलेली असावी.
- जुनी `/store/{UID}` link compatibility साठी चालू ठेवायची; ती बंद किंवा तोडायची नाही. नवीन Seller Public ID आधारित Profile/Catalog links जोडताना जुन्या links योग्य Seller कडेच उघडल्या पाहिजेत.
- Individual Product/Service link साठी `/product/{PRODUCT_ID}` किंवा योग्य item-type route वापरता येईल; अंतिम URL routing/website fallback/app links implementation आधी तपासायचे.
- Link उघडल्यावर login नसलेल्या व्यक्तीला संबंधित public details दिसावेत. Login/Sign Up पूर्ण झाल्यावर निवडलेल्या Role च्या Home screen वरच जायचे; आधी उघडलेल्या Product/Service details कडे आपोआप परत redirect करायचे नाही.
- Public links, website routing, Android App Links आणि website fallback प्रत्यक्ष कार्यरत आहेत असे code व domain configuration तपासल्याशिवाय गृहीत धरू नये. Domain/DNS/assetlinks किंवा production deployment बदलण्यापूर्वी Amol ची स्वतंत्र मंजुरी घ्यावी.
- हे नियम architecture requirements आहेत; याचा अर्थ सर्व share links/website routes आधीच implement झाले आहेत असा नाही. संबंधित code तपासून Amol ची मंजुरी घेतल्यावरच implementation करायचे.

## १७.५ Referral — अंतिम नियम
Section १७.६ मधील Amol-confirmed नियम अंतिम आहेत. Referrer कोणत्याही भूमिकेतील असू शकतो; पण Referral Reward Points फक्त Buyer Referrer ला. Buyer X ने नवीन Buyer Y ला जोडल्यास Y च्या प्रत्येक पात्र खरेदीवर X ला Points. Seller/Franchise/CP/Admin Referrer ला Points नाहीत. Referral attribution immutable ठेवायचे. Return/refund नंतर reward reversal/timing लागू करण्यापूर्वी Amol ची policy घ्यायची.

## १७.७ Stage 3 कामाचा क्रम
1. TESTING_PLAN.md नुसार २५ लोकांची पूर्ण App E2E Testing.
2. Critical issues दुरुस्त करून Amol ची मंजुरी.
3. Authentication/OTP/Splash Auto-login security.
4. Registration, Permanent IDs, Pincode/Franchise/CP Mapping आणि Admin fallback.
5. Firestore schema, Security Rules आणि role access.
6. Seller Products आणि Buyer discovery.
7. Cloudflare R2 secure media.
8. Cart, Checkout, Orders, Returns.
9. Cashfree Sandbox आणि payment verification.
10. Wallet, Commission, Referral, Ads, FCM आणि इतर modules.
11. Performance/security/load testing आणि limited rollout.

प्रत्येक कामापूर्वी विद्यमान code तपासावा. Login किंवा चालू screens विनाकारण बदलू नयेत. Demo आणि Production data वेगळे ठेवावेत.

## 18. FINAL ORDER COMPLETION AND REFERRAL REWARD TIMING — AMOL CONFIRMED

ही policy Order Completed कधी मानायची आणि Referral Reward Points कधी द्यायचे यासाठी अंतिम आहे. जुन्या generic referral/order wording शी विसंगती असल्यास हा विभाग प्राधान्याने लागू.

### 18.1 मुख्य नियम
- Referral Reward Points ऑर्डर **Completed** झाल्यानंतरच द्यायचे. Order Booked, Confirmed, Accepted, Packed, Dispatched किंवा फक्त Payment Pending/Initiated असताना Points देऊ नयेत.
- पात्र Referrer हा Buyer असल्यासच Referral Reward Points मिळतील. Seller, Franchise, CP किंवा Admin Referrer असल्यास attribution/reporting ठेवता येईल; त्यांना Referral Reward Points नाहीत.
- प्रत्येक पात्र Completed Order/व्यवहारासाठी reward ledger entry एकदाच तयार करायची. Duplicate callback/event मुळे Points पुन्हा मिळू नयेत.
- Payment success backend/provider कडून verify करायचे; फक्त App मधील client-side success message पुरेसा नाही.

### 18.2 सेवा-निहाय Order Completion
1. **Global Shopping:** वस्तू ग्राहकाला deliver झाल्यानंतर 7 दिवसांचा Return Period पूर्ण झाला आणि त्या कालावधीत Return झाले नाही, तर Order Completed. त्यानंतर पात्र Buyer Referrer चे Points द्यायचे.
2. **Mom's Miracle:** Global Shopping चाच भाग; वरील 7 दिवसांचा Return Period आणि No-Return नियम लागू.
3. **#ZatPat:** ग्राहकाला वस्तू प्रत्यक्ष मिळाल्यानंतर Delivery Boy ने ग्राहकाचा OTP App मध्ये verify/submit करायचा आणि Payment यशस्वी असणे आवश्यक. दोन्ही अटी पूर्ण झाल्यावर Order Completed.
4. **Kirana Mart:** #ZatPat चाच भाग; Payment success + वस्तू प्रत्यक्ष मिळाल्याचा Delivery OTP verification झाल्यावर Order Completed.
5. **थेट दुकानातील QR Code Payment:** ग्राहकाने दुकानाचा QR Code scan करून Amole द्वारे Payment केले आणि Payment यशस्वी verify झाले की संबंधित व्यवहार Completed. फक्त QR scan किंवा payment initiation पुरेसे नाही.
6. **Cargo Service:** Payment यशस्वी verify झालेले असावे आणि सेवा/मालाची delivery पूर्ण झाल्यावर आवश्यक Delivery OTP verify झालेला असावा. दोन्ही पूर्ण झाल्यावर Order Completed.
7. **Rider Service:** Payment यशस्वी verify झालेले असावे आणि ride/service प्रत्यक्ष पूर्ण झाल्यावर लागू OTP verification पूर्ण झालेले असावे. दोन्ही पूर्ण झाल्यावर Order Completed.

### 18.3 Referral Reward देण्याची अट
- वरच्या संबंधित सेवा-नियमांनुसार Order/व्यवहार Completed झाल्यानंतरच पात्र Buyer Referrer ला Referral Reward Points द्यायचे.
- Mom's Miracle साठी Global Shopping चेच नियम; Kirana Mart साठी #ZatPat चेच नियम.
- QR व्यवहारासाठी Payment verified झाल्यावरच Completion व पात्र Referral Reward विचारात घ्यायचा.
- Order/transaction ID वर idempotency ठेवायची; एकाच व्यवहारावर एकापेक्षा जास्त reward credit होऊ नये.
- Cancelled, failed किंवा incomplete व्यवहारावर reward देऊ नये. Refund/return नंतर आधी दिलेले reward reverse करायचे का आणि नेमके केव्हा, याची स्वतंत्र अंतिम policy Amol कडून घ्यायची; स्वतःहून नियम गृहीत धरू नये.


## 19. BUYER GPS, LOCAL SHOP DISCOVERY AND MAP COST — AMOL CONFIRMED (15 DEC 2026)

हा विभाग Location/Maps बाबतच्या जुन्या generic तंत्रज्ञान नोंदींपेक्षा प्राधान्याने लागू. कोणताही GPS/Maps paid service सुरू करण्यापूर्वी Amol ची स्वतंत्र परवानगी आवश्यक.

### 19.1 Buyer current GPS for Local Shops / #ZatPat
- Buyer ने Local Shops / #ZatPat screen उघडल्यावर त्या वेळी मोबाईलचे current GPS location एकदा घ्यायचे.
- त्या current GPS coordinates पासून 10 km radius मधील पात्र दुकानदार आणि त्यांची उपलब्ध Products शोधून दाखवायची.
- Screen उघडी असताना सतत GPS polling किंवा live tracking करायचे नाही.
- Buyer पुन्हा #ZatPat उघडेल किंवा स्पष्टपणे Refresh करेल तेव्हा नवीन current GPS घ्यायचे.
- GPS permission नसेल/Location unavailable असेल तर योग्य सूचना द्यायची; पर्यायी Pincode/Taluka fallback ची अंतिम UX/नीती implementation आधी ठरवायची. परवानगीशिवाय background location वापरू नये.
- GPS coordinates घेणे, Geohash तयार करणे आणि दोन coordinates मधील अंतर मोजणे हे device वर करता येते; यासाठी Google Maps API लागत नाही.

### 19.2 Seller shop location and geographic profile
- Seller profile/registration मध्ये State, District, Taluka, Pincode, पूर्ण shop address आणि दुकानाच्या प्रत्यक्ष जागेचे Latitude/Longitude गोळा करून योग्य प्रकारे सेव्ह करायचे.
- Coordinates Seller च्या दुकानाच्या ठिकाणाचे असावेत; फक्त शहराचा अंदाज किंवा hard-coded/demo coordinates वापरू नयेत.
- Geohash हे Latitude/Longitude वरून तयार करता येणारे search helper field आहे; final 10 km result साठी exact distance तपासणे आवश्यक.
- विद्यमान registration/profile code आधी तपासल्याशिवाय नवीन flow किंवा duplicate location capture बनवू नये. विद्यमान Stand Location system वेगळ्या Rider/Delivery/Cargo workflow साठी आहे; त्यात बदल करू नये.

### 19.3 Global Shopping
- Global Shopping साठी 10 km radius किंवा Buyer current GPS restriction लागू नाही. तो all-India/global discovery flow राहील.

### 19.4 Maps and zero-API approach
- Amole मध्ये स्वतःचा map UI बनवायचा नाही आणि Google Maps Platform/Maps API key वापरायची नाही.
- Buyer ला दुकानापर्यंत जायचे असल्यास Seller ने दिलेली shop coordinates/address वापरून सामान्य Google Maps Directions URL/link उघडता येईल (उदा. url_launcher); Maps API integration करू नये.
- फोनमध्ये Google Maps उपलब्ध नसेल तर device/browser चा supported map handler वापरता येईल; दिशा दाखवण्याची हमी Google Maps app install असल्यावर अवलंबून.
- GPS access, local distance calculation आणि Geohash calculation यांना स्वतंत्र Maps fee नाही. मात्र Firestore reads/writes व data transfer हे Firebase Spark Free quota च्या अधीन आहेत; quota ओलांडल्यास किंवा भविष्यात paid backend/service निवडल्यास खर्च होऊ शकतो. त्यामुळे पूर्ण platform चा खर्च कायम शून्य असेल अशी हमी देऊ नये.

### 19.5 Read and data efficiency
- 10 km search साठी Geohash candidate bounds वापरता येतील; candidate records वर exact distance <= 10 km तपासायचे.
- फक्त आवश्यक Seller/Product fields व page fetch करायचे; cursor pagination, lazy loading आणि cache वापरायचे.
- प्रत्येक screen rebuild वर GPS किंवा Firestore query पुन्हा चालवू नये. एका screen session मधील location/query reuse करायचे; स्पष्ट refresh/re-entry वरच नवीन location घ्यायचे.
- Search index/schema आणि Firestore composite indexes implementation आधी प्रत्यक्ष query नुसार ठरवायचे; अनावश्यक पूर्ण collection reads करू नयेत.

### 19.6 Implementation status
हा निर्णय/architecture rule आहे; याचा अर्थ GPS-to-Firestore persistence किंवा 10 km product discovery आधीच implement झाले आहे असा नाही. संबंधित Seller/Buyer registration, model, Firestore schema, security rules आणि product query प्रत्यक्ष तपासून Amol ची मंजुरी घेतल्यावरच code बदलायचा.

---

## २०. CURRENT PROJECT STATE OVERRIDE — १६ डिसेंबर २०२६

खालील नोंद या Rulebook मधील जुन्या Stage 2 / backend-pending / technology notes पेक्षा नवीन आहे.
- Amole Stage 3 backend प्रत्यक्ष सुरू आहे: Firebase Auth/Firestore वापरात; Cloudflare R2 bucket तयार; Cloudflare Worker Hello World template तयार पण Deploy नाही.
- Seller Add Product मधील photo crop/compression Android APK वर तपासले आणि यशस्वी झाले. R2 upload झालेले नाही; फोटो temporary local storage मध्येच असतो.
- Firestore मध्ये वापरकर्त्याने पुष्टी केलेली एकमेव collection users; products, sellers, orders collections तयार नाहीत.
- Firestore Rules temporary open आहेत: सर्व documents साठी 13 Jan 2027 पर्यंत unrestricted read/write. Production साठी असुरक्षित; Rules अजून बदललेले नाहीत.
- R2 bucket amole-products Private, APAC, Standard. Public access off; custom domain/CORS configure नाही.
- Firebase Spark plan कायम; Firebase Storage/Blaze वापरकर्त्याच्या स्पष्ट परवानगीशिवाय नाही.
- तातडीचे priority: Seller Product प्रत्यक्ष Firestore मध्ये save होतो का verify; नंतर आधी मंजूर Global Shopping Buyer screen ला Firestore products जोडणे; त्यानंतर Security Rules/Worker/R2 secure upload.
- नवीन स्थितीसाठी CURRENT_WORK.md आणि PROJECT_STATUS.md मधील १६ डिसेंबर २०२६ नोंदी वाचा.
- GitHub/Codespaces free usage जपा; Codespace फक्त आवश्यक Flutter analyze/build/device test साठी. प्रत्येक code edit पूर्वी Marathi explanation + स्पष्ट OK, one change at a time.
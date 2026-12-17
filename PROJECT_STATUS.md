# AMOLE APP — PROJECT STATUS & AI DEVELOPMENT INSTRUCTIONS

## 1. PROJECT PURPOSE

This file is the main project-status and development-instruction document for the Amole Flutter application.

Any AI/developer who starts working on this project must read this file FIRST and understand the existing project before changing code.

The project is a multi-role local commerce/social/advertising application with:
- Buyer
- Seller
- Franchise
- Channel Partner
- Admin

The application is currently being developed and tested primarily as a DEMO using dummy/mock/local data.

---

# 2. IMPORTANT INSTRUCTIONS FOR AI / DEVELOPERS

## 2.1 Understand the existing project first

Before writing or changing code:
1. Read this file.
2. Inspect the existing relevant files.
3. Understand the existing screen, navigation, widgets, models and data.
4. Check whether the requested functionality already exists.
5. Do NOT recreate an existing screen or feature.
6. Do NOT duplicate existing navigation/routes/widgets.
7. Do NOT overwrite existing working functionality unnecessarily.
8. Preserve existing folder structure and naming conventions.

If existing code must be changed, explain WHY before making the change.

## 2.2 User is new to coding

The user is relatively new to software development.

Therefore AI must:
- Explain technical work in simple language.
- Do not assume the user understands programming terminology.
- Before making a significant change, briefly explain:
  - what will be changed,
  - which file(s) will be changed,
  - why the change is needed,
  - what the user should test.
- Give exact copy-paste terminal commands when a terminal command is required.
- Prefer one command at a time when possible.
- After the user runs/tests something, wait for the result before moving to the next step.
- Do not give unnecessarily long or risky terminal commands.
- Avoid commands that may hang or produce uncontrolled large output.

## 2.3 User controls the requested changes

The user will describe the improvements/corrections they want.

AI should implement the requested change while preserving the rest of the application.

If there are multiple possible approaches, explain them briefly and let the user understand what is being changed.

Do not independently redesign unrelated parts of the application.

---

# 3. CURRENT DEVELOPMENT STRATEGY

The development is intentionally divided into stages.

## STAGE 1 — UI / SCREEN DEVELOPMENT
Status: Largely completed

Most role-based screens have already been created.

## STAGE 2 — DEMO / NAVIGATION / USER FLOW
Status: In progress / being tested

The current priority is:

BUILD AND TEST THE COMPLETE DEMO APP USING DUMMY DATA.

The user will run the screens and identify:
- UI problems
- wrong navigation
- missing buttons/actions
- incorrect information
- layout problems
- workflow problems
- wording/text problems
- other corrections

AI should make those corrections according to the user's instructions.

## STAGE 3 — REAL BACKEND
Status: Pending

Only AFTER the demo application is satisfactorily completed and the user approves the demo should the project move to the backend stage.

Expected backend technologies/tasks include:
- Firebase Authentication
- Firestore
- Firebase Storage
- Firebase Cloud Messaging
- Real-time data
- Real transactions
- Real revenue calculations
- Real advertisements
- Real chat/notifications
- Other required production integrations

DO NOT prematurely replace all demo data with backend data unless the user specifically starts the backend stage.

---

# 4. CURRENT APP STRUCTURE

Main directories include:

lib/
  constants/
  data/
  models/
  screens/
  widgets/
  main.dart
  main_demo_franchise.dart

Role-based screen folders:

lib/screens/admin/
lib/screens/buyer/
lib/screens/channel_partner/
lib/screens/common/
lib/screens/franchise/
lib/screens/seller/
lib/screens/shared/

---

# 5. EXISTING SCREENS

## ADMIN

- admin_add_franchise_screen.dart
- admin_add_seller_screen.dart
- admin_approvals_screen.dart
- admin_buyer_list_screen.dart
- admin_channel_partners_screen.dart
- admin_create_ad_screen.dart
- admin_edit_ad_screen.dart
- admin_edit_profile_screen.dart
- admin_entity_transactions_screen.dart
- admin_franchise_list_screen.dart
- admin_home_screen.dart
- admin_live_ads_screen.dart
- admin_notification_screen.dart
- admin_profile_screen.dart
- admin_revenue_screen.dart
- admin_seller_list_screen.dart
- admin_send_notification_screen.dart
- admin_settlement_screen.dart
- admin_subadmin_screen.dart
- admin_view_dashboard_screen.dart
- admin_viral_posts_screen.dart
- admin_wallet_screen.dart

## BUYER

- all_categories_screen.dart
- buyer_home_screen.dart
- buyer_notification_screen.dart
- buyer_profile_screen.dart
- buyer_search_screen.dart
- cart_screen.dart
- coming_soon_screen.dart
- lucky_draw_screen.dart
- my_wall_screen.dart
- new_post_screen.dart
- order_tracking_screen.dart
- pincode_shops_screen.dart
- product_detail_screen.dart
- qr_payment_screen.dart
- referred_users_screen.dart
- reward_wallet_screen.dart
- seller_profile_screen.dart

## CHANNEL PARTNER

- add_franchise_screen.dart
- channel_partner_home_screen.dart
- cp_ads_screen.dart
- cp_approvals_screen.dart
- cp_buyer_screen.dart
- cp_create_ad_screen.dart
- cp_franchise_screen.dart
- cp_notification_screen.dart
- cp_profile_screen.dart
- cp_revenue_screen.dart
- cp_seller_revenue_screen.dart
- cp_seller_screen.dart

## FRANCHISE

- franchise_ad_screen.dart
- franchise_add_seller_screen.dart
- franchise_buyer_list_screen.dart
- franchise_create_ad_screen.dart
- franchise_home_screen.dart
- franchise_kyc_screen.dart
- franchise_notification_screen.dart
- franchise_profile_screen.dart
- franchise_revenue_screen.dart
- franchise_seller_list_screen.dart
- franchise_seller_profile_screen.dart
- franchise_wallet_screen.dart

## SELLER

- add_product_screen.dart
- customer_orders_screen.dart
- edit_product_screen.dart
- my_shopping_screen.dart
- seller_advertisement_screen.dart
- seller_advertisements_screen.dart
- seller_analytics_screen.dart
- seller_community_screen.dart
- seller_customer_profile_screen.dart
- seller_discount_offer_screen.dart
- seller_home_screen.dart
- seller_loyalty_setup_screen.dart
- seller_notification_screen.dart
- seller_orders_screen.dart
- seller_products_screen.dart
- seller_profile_detail_screen.dart
- seller_qr_screen.dart
- seller_revenue_detail_screen.dart
- seller_subscription_screen.dart
- seller_support_screen.dart
- stock_management_screen.dart
- registration/seller_registration_screen.dart

## COMMON

- contact_screen.dart
- language_screen.dart
- mobile_number_screen.dart
- notification_screen.dart
- otp_screen.dart
- role_selection_screen.dart
- splash_screen.dart
- terms_screen.dart
- welcome_screen.dart

## SHARED

- chat_screen.dart

---

# 6. EXISTING DATA / MODELS

Important existing data files:

- lib/data/ads_data.dart
- lib/data/local_posts_data.dart
- lib/data/product_database.dart
- lib/data/transactions_data.dart

Important existing models:

- ad_model.dart
- business_profile_model.dart
- notification_model.dart
- product_model.dart
- seller_model.dart
- subscription_model.dart
- transaction_model.dart

Existing shared widgets include:
- ad_feed_widget.dart
- notification_list_view.dart

---

# 7. IMPORTANT EXISTING NAVIGATION

The application already contains extensive navigation between existing screens.

Examples:

COMMON FLOW:
Splash -> Welcome -> Language -> Mobile Number -> OTP -> Role Selection -> Terms/Contact -> Role Home

BUYER FLOW includes:
- Search
- Categories
- Pincode shops
- Product detail
- Cart
- Order tracking
- Notifications
- Profile
- Reward wallet
- Lucky draw
- Referrals
- My Wall
- QR payment
- Seller profile

SELLER FLOW includes:
- Products
- Add/Edit product
- Stock management
- Orders
- Customer profiles
- Revenue
- Advertisements
- Subscription
- Notifications
- Profile
- Analytics
- Community
- Loyalty
- Discounts
- QR
- Support

FRANCHISE FLOW includes:
- KYC
- Sellers
- Buyers
- Revenue
- Wallet
- Advertisements
- Notifications
- Profile
- Add seller

CHANNEL PARTNER FLOW includes:
- Sellers
- Buyers
- Franchises
- Advertisements
- Approvals
- Revenue
- Notifications
- Profile

ADMIN FLOW includes:
- Wallet
- Approvals
- Channel partners
- Franchises
- Sellers
- Buyers
- Revenue
- Live ads
- Viral posts
- Settlement
- Notifications
- Profile
- Dashboard
- Sub-admin
- Entity transactions

IMPORTANT:
Existing navigation must be preserved unless the user specifically asks for a navigation change.

---

# 8. DEMO / DUMMY DATA

The application is currently being tested with demo/mock/local data.

Known demo areas:

- main_demo_franchise.dart
- seller advertisement photo selection
- buyer lucky draw winners
- franchise profile avatar
- franchise revenue calculation

Example:
franchise_revenue_screen.dart currently uses a demo calculation:
mockRangeEarning = days * 610

This is intentional demo behavior and should NOT be treated as real financial/business data.

During the current demo stage:
- Keep dummy data working.
- Use existing dummy data where appropriate.
- Do not unnecessarily replace dummy data.
- The user will report corrections after testing.
- Fix the reported demo issues first.

---

# 9. BACKEND TODO / PENDING WORK

Backend integration is largely pending.

## DATA

- ads_data.dart -> Firestore advertisements
- transactions_data.dart -> Firestore transactions
- local_posts_data.dart -> Firestore wall_posts

## CHANNEL PARTNER

- Profile camera/gallery upload -> Firebase Storage
- Seller revenue -> real Firestore aggregation
- Advertisement approvals -> Firestore
- Advertisement reject/live status -> Firestore
- Seller/franchise approval data -> Firestore
- Create advertisement -> Storage + Firestore

## SELLER

- Customer purchase history -> Firestore
- Seller discount offers -> Firestore seller_offers
- Advertisement uploads -> Firebase Storage
- Other real seller data integrations

## ADMIN

- Send notification -> Firestore + Firebase Cloud Messaging
- Add seller -> Firestore
- Add franchise -> Firestore
- Add channel partner -> Firestore
- Wallet -> company_ledger
- Notifications -> admin_notifications
- Create/edit advertisements -> Firestore + Storage
- Sub-admin -> Firestore
- Dashboard -> Firestore
- Viral post delete -> Firestore

## BUYER

- New post -> Firebase Storage + Firestore
- All categories/seller query -> Firestore
- Other real buyer data integrations

## FRANCHISE

- Profile photo -> Firebase Storage
- Advertisement edit -> Firestore
- Seller list -> Firestore
- Add seller -> Firestore
- Revenue -> real Firestore
- Advertisement media upload -> Firebase Storage
- Video duration validation

## SHARED

- Chat -> Firebase Cloud Messaging / Firestore
- Real VoIP integration -> future stage

---

# 10. CURRENT GIT / PROJECT HISTORY

Current branch:
main

Recent important commits:

1. 1f411a5
   Fix: remove extra padding around splash screen logo so it displays at full size

2. bb35669
   Restore Local Connect/Most Viral tabs in ad_feed_widget
   (These tabs had accidentally been overwritten by an old file on 30 Aug.)

These commits show that existing functionality can accidentally be overwritten, therefore AI must be particularly careful when modifying files.

---

# 11. CURRENT UNCOMMITTED CHANGES

At the time this status was created, Git showed changes involving:

- Android launcher icons
- assets/images/logo.png
- lib/screens/common/splash_screen.dart
- pubspec.yaml
- pubspec.lock
- Android drawable/mipmap resources
- values/colors.xml
- project_status.sh

These changes must NOT be blindly discarded or overwritten.

Before committing, inspect the changes and make sure the current splash/logo work is preserved.

---

# 12. KNOWN FLUTTER ANALYSIS WARNINGS

Previous flutter analyze output reported approximately 132 issues.

The output was mainly warnings/info such as:
- deprecated withOpacity
- unnecessary underscores
- unused variables
- deprecated activeColor
- deprecated value parameters

These are NOT currently the main development priority.

Do not perform a broad cleanup/refactor while working on an unrelated requested feature.

Only fix such warnings when:
- the user asks for cleanup, OR
- they directly prevent the requested functionality/build.

---

# 13. DEMO TESTING RULE

CURRENT PRIMARY GOAL:

Make the complete DEMO application satisfactory before starting backend development.

Testing cycle:

1. AI understands existing code.
2. AI explains proposed change.
3. AI makes only the requested change.
4. User runs the app.
5. User checks the relevant screen/workflow.
6. User reports problems/corrections.
7. AI fixes those reported problems.
8. Repeat until the demo is satisfactory.
9. Then move to the next demo feature/screen.
10. Only after the overall demo is satisfactory, begin backend integration.

The user's reported UI/demo corrections take priority over unnecessary redesign.

---

# 14. HOW AI SHOULD RESPOND TO NEW TASKS

For each new task:

### Step 1
Understand the request in simple terms.

### Step 2
Check existing relevant code.

### Step 3
Tell the user briefly:
- What already exists
- What needs changing
- Which files are involved
- What the change will do

### Step 4
Make the smallest appropriate code change.

### Step 5
Tell the user exactly how to test it.

### Step 6
Do not move to unrelated work until the user confirms the result.

### Step 7
After an important feature is confirmed working, update this PROJECT_STATUS.md with the completed work.

---

# 15. STATUS UPDATE RULE

This file should be treated as a living project document.

It should be updated when an important feature/screen/workflow is:
- completed,
- significantly changed,
- tested,
- approved,
- or intentionally postponed.

Do NOT fill this file with every tiny code change.

Git commits remain the detailed code history.

PROJECT_STATUS.md is the current project map for humans and AI.

---

# 16. BACKUP / CODESPACE SAFETY

The GitHub repository is the primary persistent source for the project code.

Important work must be committed and pushed to GitHub.

Do not rely only on files existing inside a Codespace.

Before ending a development session:
1. Check Git status.
2. Review important changes.
3. Commit completed work.
4. Push the commit to the remote repository.
5. Then the Codespace can safely be stopped when necessary.

If the user is going to be away from the Codespace for a long period, make sure all important work is committed and pushed first.

Do not assume a particular calendar date for the next session. The user may resume work at any later date.

When the user returns:
1. Open/resume the Codespace if available.
2. Run git status.
3. Run git pull if appropriate.
4. Read PROJECT_STATUS.md.
5. Continue from the documented current status.
6. Do not restart or recreate completed work.

---

# 17. CURRENT DEVELOPMENT PRIORITY

Priority order:

1. Complete and improve existing DEMO screens.
2. Test navigation and user flows.
3. Fix UI/functional issues reported by the user.
4. Ensure dummy data gives realistic demo behavior.
5. Complete all important demo workflows.
6. User approves the overall demo.
7. Only then begin Firebase/backend architecture and implementation.

DO NOT jump to Stage 3 simply because TODO comments exist.

---

# 18. GOLDEN RULE

The most important rule for this project:

READ FIRST.
UNDERSTAND EXISTING WORK.
EXPLAIN TO THE USER.
CHANGE ONLY WHAT IS REQUESTED.
PRESERVE EXISTING FUNCTIONALITY.
TEST WITH DUMMY DATA.
FIX USER-REPORTED DEMO ISSUES.
COMPLETE THE DEMO.
THEN MOVE TO BACKEND.


---

# 19. CURRENT DEMO STATUS — OCTOBER 2026

## Completed Buyer Demo Work

The following buyer demo functionality has been completed and pushed to GitHub:

- Buyer order history demo with dummy past orders.
- Buyer social profile demo.
- Buyer public social profile demo.
- Buyer search for products and buyers.
- Buyer favourites demo.
- Buyer cart demo with quantity controls and final amount summary.
- Product detail demo with quantity controls, favourite, add-to-cart and buy-now actions.
- Existing dummy product database and shared shopping data are being reused.
- Dedicated Global Shopping Home implemented with product search, categories, offers, product cards, cart and favourites.
- Global Shopping header includes a Home button that returns to the main Buyer Home screen.
- Four demo products (IDs 5-8) added to ProductDatabase; six active, in-stock products are available for the shopping grid.

Latest pushed commit:
- 254199a — Add buyer shopping and social demo updates

Current Git branch:
- main

Current remote:
- origin/main

## Next Planned Demo Work

Create a dedicated:

Global Shopping Home

This must be separate from the main Amole App Home.

Important navigation rule:

- Notification -> Home must continue to open the complete Amole App Buyer Home.
- Global Shopping -> Global Shopping Home must open a dedicated e-commerce shopping home.
- Global Shopping Home should show products directly on the main screen, along with shopping search, categories, offers/deals and other professional e-commerce elements.
- Do NOT copy Amazon's exact code, screen design or branding.
- Build an Amole-branded professional e-commerce experience inspired by common marketplace UX.
- Reuse the existing ProductDetailScreen, CartScreen, ProductDatabase and BuyerShoppingData wherever appropriate.
- Do not recreate existing product detail or cart functionality unnecessarily.

Global Shopping Home demo implementation is complete and has been tested by the user. Backend integration is not included.

## Update - Global Shopping header
- Global Shopping Home header compacted (padding, icon sizes, AMOLE font) - commit f788ffc, pushed.
- buyer_home_screen.dart was accidentally damaged in Codespace and restored from commit 8368d35. No code lost.

## Update - Buyer Home redesign
- Buyer Home redesigned (commit 207f33f): Search icon moved to header next to Cart, auto-sliding offers (offers_slider_widget.dart), 4x3 grid of 12 service icons (home_services_grid.dart), Gavatil Dukane banner and Lucky Draw below the grid, Nearby Sellers section removed.
- Local Connect and Most Viral tabs in ad_feed_widget.dart now slide left-right with full-height posts.
- Grid icons linked to ComingSoonScreen for now: Taxi, Services and Repair, Parcel Cargo, Resale or Rent, Jobs, Moms Miracle, Manufacturer. Grid icon colors are temporary, final colors pending from user.

## Update - Project map for AI
- AI/developers: after PROJECT_STATUS.md, also read PROJECT_MAP.md (auto-generated map of every Dart file). Regenerate it before committing with: python3 tools/make_map.py
- Note: firebase packages are listed in pubspec.yaml but Firebase is NOT initialized yet. Backend is still Stage 3.
- Seller list (PincodeShopsScreen) now one continuous list ordered by buyer pincode, then taluka, then district, nearest first. Buyer location is a fixed demo value (411028, Haveli, Pune). Dummy shops only.
- Update (Oct 2026): Global Shopping Home: एका screen वर 6 products (2x3), अखंड फिरणारी यादी, प्रत्येक product वर - 1 + आणि Cart मध्ये टाका. File: global_shopping_home_screen.dart. Commit: Global Shopping 6 products grid. बाकी: ZatPat/Hotel Food/Mom's Miracle चा कापणारा मजकूर, Buyer Home चे offer tabs.

---

# 20. UPDATE — 20 OCTOBER 2026 (मोबाईल modules जोडले आणि जोडणी पूर्ण)

## 20.1 काय झाले
मोबाईलवरून GitHub app द्वारे नवीन Demo modules जोडले होते (HANDOFF प्रमाणे). Codespace मध्ये `flutter analyze` चालवून जोडणी पूर्ण केली. सर्व Demo/dummy डेटा आहे, Stage 3 नाही.

नवीन modules: ZatPat, Hotel Food, Kirana Mart (ZatPat screen चे दुसरे रूप), Taxi/Rikshaw, Services & Repair, Resale/Rent/Jobs, Parcel Cargo, Mom's Miracle, Delivery Boy.

## 20.2 दुरुस्त केलेले
- `lib/screens/seller/parcel_provider_screen.dart` आणि `service_provider_screen.dart` मोबाईलवर paste करताना अर्ध्यावर तुटल्या होत्या (build error). दोन्ही पूर्ण code ने बदलल्या. आता 676 आणि 626 ओळी, शेवट `}`.
- बाकी सर्व नवीन files पूर्ण आहेत (शेवटची ओळ तपासली).

## 20.3 HANDOFF चे बदल (सर्व पूर्ण, `flutter analyze` मध्ये error शून्य)
- **A:** `zatpat_home_screen.dart` ला पर्यायी `initialCategory` आणि `title` (Kirana Mart साठी).
- **B:** त्याच file मध्ये दुकानदाराचा ON/OFF (`ZatPatData.isOn`) आणि डिलिव्हरी चार्ज `DeliveryRates.chargeForKm`. जुना `_chargeForKm` function अजून file मध्ये आहे (वापरात नाही, काढला तरी चालेल).
- **C:** `lib/widgets/home_services_grid.dart` पूर्ण बदलली. 12 icon खऱ्या screens ला जोडले. फक्त Manufacturer आणि Farmers & Vegetable "Coming Soon" आहेत.
- **D:** `seller_registration_screen.dart` मध्ये category `RT` (रिक्षा / टॅक्सी सेवा) आणि `KD` (लहान मुले) जोडल्या.
- **E:** `CartScreen` ला पर्यायी `deliveryCharge` (डिफॉल्ट 0) आणि `orderTitle`. ZatPat/Hotel Food मधून उघडल्यास Cart मध्ये "डिलिव्हरी चार्ज" ओळ दिसते, ती Final Amount मध्ये जोडली जाते, आणि "ऑर्डर नक्की करा" ने `ZatPatOrderStatusScreen` उघडते (पर्यायी `title`, Hotel Food साठी "Hotel Food ऑर्डर"). इतर ठिकाणांहून (Global Shopping) Cart जुन्यासारखाच चालतो आणि जुना `OrderTrackingScreen` उघडतो.
- **F:** तिन्ही `_testMode` = `false` तपासले.

## 20.4 अजून बाकी
- **App चालवून तपासणी अजून झालेली नाही** (HANDOFF §5 ची यादी). ही सर्वात आधी करायची.
- रिक्षा सेलरच्या नोंदणीत वाहन आणि ड्रायव्हिंग लायसन्सची माहिती घेणारे फील्ड.
- निर्णय बाकी: जुना `order_tracking_screen.dart` आणि `ZatPatOrderStatusScreen` एकत्र करायचे का.
- Demo मर्यादा: Cart मधील डिलिव्हरी चार्ज Cart उघडतानाच काढला जातो. Cart मध्ये गेल्यावर वस्तू काढल्या तर तो बदलत नाही.
- `kids_demo_products.dart` खरे प्रॉडक्ट आल्यावर काढायची.
- `PROJECT_MAP.md` जुना आहे (17 ऑक्टोबर, 121 files). commit आधी `python3 tools/make_map.py` चालवायचे.

## 20.5 व्यवसाय निर्णय (Stage 3 साठी, आत्ता करू नका)
- **Global Shopping:** देशभर ऑर्डर पाठवण्यासाठी Shiprocket सारख्या शिपिंग कंपन्यांशी व्यावसायिक करार. त्यांचे शिपिंग शुल्क Stage 3 मध्ये येईल. स्थानिक डिलिव्हरी चार्ज Global Shopping ला लागू नाही.
- **ZatPat, Hotel Food, Kirana Mart:** स्थानिक डिलिव्हरी बॉय Amole वर सेलर म्हणून (category `DB`) जोडले जातील.
- Stage 3 ची बाकी यादी HANDOFF §7 प्रमाणेच आहे (tracelet लोकेशन, Firebase, Cashfree पेमेंट, शहरानुसार दर screens, Parcel चे मोठ्या वाहनांचे दर).

## 20.6 फॉलो-अप — 21 ऑक्टोबर 2026 (app चालवून तपासणी आणि दुरुस्त्या)

**तपासणीत सापडलेले कारण:** `lib/main.dart` ओळ 27 ते 31 मध्ये सामायिक theme मध्ये सर्व `ElevatedButton` ला `minimumSize: Size(double.infinity, 52)` आहे. म्हणून Row मध्ये ठेवलेले कोणतेही `ElevatedButton` पूर्ण रुंदी घेते आणि शेजारचा मजकूर अक्षरा-अक्षराने खाली मोडतो. theme बदलला नाही (इतर शेकडो ठिकाणी पूर्ण रुंदीची बटणे बरोबर आहेत). नियम: Row मध्ये `ElevatedButton` वापरल्यास त्याच्या `styleFrom` मध्ये `minimumSize: const Size(0, 44)` द्या.

**दुरुस्त केलेले (बटण रुंदी):**
- `zatpat_home_screen.dart` तळाचा "Cart बघा" बार (हाताने)
- `hotel_food_home_screen.dart` `_CartBar`, `moms_miracle_screen.dart` `_bottomBar`, `services_home_screen.dart` "संपर्क" बटण (`apply_buttons.py` स्क्रिप्टने)

**प्रयत्न करून परत घेतले:** `fix_global.py` (Global Shopping चे कार्ड बदलणारी स्क्रिप्ट) चालवल्यावर `_pick`, `_selectedQty`, `_changePick`, `_addSelected` आधीच file मध्ये असल्याने duplicate error आले. `git checkout -- lib/screens/buyer/global_shopping_home_screen.dart` ने file मूळ स्थितीत परत आणली. Global Shopping मध्ये +/− आधीपासून आहे. त्या स्क्रिप्टची गरज नाही, ती commit करायची नाही.

**ZatPat:** बटण दुरुस्तीनंतर screen वापरकर्त्याला योग्य वाटली (Kirana Mart ही त्याच screen चे रूप आहे).

## 20.7 अजून बाकी UI दुरुस्त्या (वापरकर्त्याने सांगितलेल्या)
1. **Global Shopping:** प्रॉडक्ट कार्ड लहान करून एका ओळीत दोन दिसावेत, वर स्क्रोल करत पुढचे दिसावेत. कार्डवर "कार्ट मध्ये टाका" आणि +/− (किंमतही बदलावी). ही दुरुस्ती फक्त आकाराची आहे.
2. **Hotel Food (`HotelMenuScreen`), Mom's Miracle, Services च्या सेवा screens:** प्रॉडक्ट Global Shopping सारखे दिसावेत (फोटो, नाव, किंमत, कार्ट मध्ये टाका, +/− ने किंमत बदलणे). बार दुरुस्त झाल्यावर किती राहते ते तपासायचे, उरलेले screenshot पाहून करायचे. Mom's Miracle मध्ये कार्डची उंची `mainAxisExtent: 290` ठोक आहे.
3. **Services:** icon चा grid (`_categoryGrid`) खाली सरकवता यावा. तो `shrinkWrap` आणि `NeverScrollableScrollPhysics` सह आहे, म्हणून आजूबाजूची रचना (`build`, ओळ सुमारे 270 ते 340) वाचून ठरवायचे.
4. **Stage 3 साठी:** सेलर म्हणून नोंदणी केलेले सर्व सेवा प्रोव्हायडर आणि "डिलिव्हरी बॉय" सेवा Services मध्ये दिसणे. आत्ता Demo मध्ये Delivery Boy चा icon जोडता येईल, ते वापरकर्ता सांगेल तेव्हा.
- Update (Oct 2026): Buyer Home मध्ये Extra Income टॅब जोडला. नवीन screens: extra_income_screen.dart, promoter_profile_screen.dart, promoter_dashboard_screen.dart. Promoter Dashboard मध्ये उत्पादन search जोडला. File: buyer_home_screen.dart (बदल). Demo/dummy data. बाकी: ZatPat/Hotel Food/Mom's Miracle चा कापणारा मजकूर, Buyer Home चे offer tabs.
- Global Shopping व Mom's Miracle: Cart Bar + +/- UI पूर्ण (commit ID)
- Expenses Wallet, Seller Type, GPS Tracking (250m), Promoter Logic, ZatPat Fixes पूर्ण

# 21. UPDATE — NOVEMBER 2026 (नवीन बदल पूर्ण)

## 21.1 काय पूर्ण झालं (७ बदल)
- Seller Dashboard — आठवडी बाजार कार्ड + "वस्तू जोडा" बटण
- Buyer "माझे मेसेज" — ५ सेलर मेसेज + "महत्त्वाचे नोटिफिकेशन" टॅब
- प्रमोटर KYC स्क्रीन (आधार, पॅन, पत्ता) — `lib/screens/buyer/promoter_kyc_screen.dart`
- प्रमोटर डॅशबोर्ड — KYC लिंक + "आठवडी बाजार ₹50"
- प्रमोटर कॅटलॉग — "माझा प्रमोटर कॅटलॉग" + उपलब्ध प्रॉडक्ट्स (max 50)
- आठवडी बाजार कॅटलॉग — `lib/screens/shared/weekly_market_catalog_screen.dart`
- आठवडी बाजार क्रिएट — `lib/screens/admin/weekly_market_create_screen.dart`
- Top Offer Create Screen — `lib/screens/shared/top_offer_create_screen.dart` (टार्गेटिंगसह)
- Seller/Franchise/CP/Admin — "क्रिएट टॉप ऑफर" KPI

## 21.2 नवीन फाईल्स
- `lib/screens/buyer/promoter_kyc_screen.dart`
- `lib/screens/shared/weekly_market_catalog_screen.dart`
- `lib/screens/shared/top_offer_create_screen.dart`
- `lib/screens/admin/weekly_market_create_screen.dart`

## 21.3 अजून बाकी
- `flutter analyze` — अजून चालवलेलं नाही (नवीन बदलांनंतर)
- `flutter run` — अजून तपासलेलं नाही
- "ऑफर डिटेल स्क्रीन" — प्रॉडक्ट लिंक जोडायची बाकी
- फ्री ऑफर vs पेड ऑफर — दोन्ही डिटेल स्क्रीन एकच करायचं



# 22. UPDATE — NOVEMBER 2026 (७ बदल पूर्ण + APK)

## 22.1 काय पूर्ण झालं (७ बदल)

### बदल १ — Seller Dashboard: आठवडी बाजार कार्ड
- **`seller_home_screen.dart`** — आठवडी बाजार कार्ड **आडवं** (75 उंची, बायरसारखं)
- **"वस्तू जोडा"** बटण कार्डच्या खाली → `WeeklyMarketCatalogScreen`

### बदल २ — Buyer "माझे मेसेज"
- **`buyer_notification_screen.dart`** — **५ डमी सेलर मेसेज**
- **"महत्त्वाचे नोटिफिकेशन"** टॅब
- **प्रत्येक मेसेजवर `onTap`** → डिटेल बॉटम शीट

### बदल ३ — प्रमोटर KYC लिंक
- **`promoter_dashboard_screen.dart`** — "प्रमोटर व्हा" → `PromoterKycScreen`
- KYC यशस्वी → `isPromoter = true` → डॅशबोर्ड

### बदल ४ — प्रमोटर KYC स्क्रीन
- **`promoter_kyc_screen.dart`** (नवीन) — आधार, पॅन, पत्ता (कंपल्सरी)

### बदल ५ — प्रमोटर कॅटलॉग
- **`promoter_catalog_screen.dart`** — "माझा प्रमोटर कॅटलॉग" + उपलब्ध प्रॉडक्ट्स (max 50, फक्त "प्रमोशन ON")

### बदल ६ — आठवडी बाजार कॅटलॉग
- **`weekly_market_catalog_screen.dart`** (shared) — ON/OFF + प्रॉडक्ट जोडा
- **`weekly_market_create_screen.dart`** (admin) — CP/Admin साठी तारीख/वेळ/परिसर

### बदल ७ — क्रिएट टॉप ऑफर + जाहिरात विभाग
- **`top_offer_create_screen.dart`** (shared) — फोटो (16:9), शीर्षक, माहिती, किंमत, लिंक, वैधता, **टार्गेटिंग** (राज्य/जिल्हा/तालुका multi-select)
- **Seller/Franchise/CP/Admin** — "क्रिएट टॉप ऑफर" KPI → `TopOfferCreateScreen`
- **Franchise/CP/Admin** — "जाहिरात विभाग" KPI → `FranchiseAdScreen` / `CpAdsScreen` / `AdminLiveAdsScreen`

## 22.2 नवीन फाईल्स (या update मध्ये)
- `lib/screens/buyer/promoter_kyc_screen.dart`
- `lib/screens/shared/weekly_market_catalog_screen.dart`
- `lib/screens/shared/top_offer_create_screen.dart`
- `lib/screens/admin/weekly_market_create_screen.dart`

## 22.3 Git स्थिती
- **शेवटचा commit:** `3903361` — "७ बदल पूर्ण..."
- **Branch:** `main` — GitHub शी जुळतंय

## 22.4 अजून बाकी
- **ऑफर डिटेल स्क्रीन** — प्रॉडक्ट लिंक जोडायची बाकी
- **फ्री ऑफर vs पेड ऑफर** — दोन्ही डिटेल स्क्रीन एकच करायचं
- **Stage 3 (Firebase)** — अजून सुरू नाही


# 23. UPDATE — NOVEMBER 2026 (नवीन बदल + Handoff)

## 23.1 काय पूर्ण झालं (commit नंतर)

### Buyer Notification Bar — २ रांगेत redesign
- **`buyer_home_screen.dart`** — वरची रांग: `AMOLE` + cart/favourite/notification/profile
- खालची रांग: `245 pts`, `ऑर्डर`, `शोधा`

### Buyer Search — "मित्र शोध" काढलं
- **`buyer_search_screen.dart`** — "मित्र शोध" टॅब काढला
- **`buyer_home_screen.dart`** — `social` case + "मित्र बनवा" बटण काढलं

### Ride Booking — GPS + area + Google Maps
- **`ride_booking_screen.dart`** — GPS बटन (`Geolocator`) + area नाव (`geocoding`) + Google Maps बटन (`url_launcher`)

## 23.2 नवीन फाईल्स
- **`HANDOFF_NEW_AI.md`** — नवीन AI साठी संपूर्ण इतिहास

## 23.3 अजून बाकी
- **Parcel Cargo** — GPS + area + Google Maps (Ride सारखं)
- **Resale/Rent** — उत्पादनावर क्लिक → माहिती स्क्रीन
- **Cart** — रिकामी स्क्रीन दुरुस्त
- **Cart बार काढून badge** (Global Shopping, ZatPat, Hotel Food, Kirana Mart, Mom's Miracle)
- **Top Offer Tab** — ऑफर शीर्षक + फोटो
- **Offer Detail** — प्रॉडक्ट खरेदी लिंक
- **Product Detail** — "Cart मध्ये टाका" हिरवा + Checkout screen
- 


# 24. UPDATE — NOVEMBER 2026 (CP + Franchise + Seller बदल)

## 24.1 काय पूर्ण झालं

### CP (११ बदल):
- "पेंडिंग जाहिराती" — preview + edit + approve/reject
- "पेंडिंग ऑफर्स" — फ्री + पेड + फी
- "New On-boarding" — संपूर्ण KYC
- "एकूण Franchise" — KYC + edit (cp_franchise_kyc_screen.dart)
- "Active Seller" — KYC + edit (cp_seller_kyc_screen.dart)
- "एकूण Buyer" — तसंच
- Franchise आठवडी बाजार — दुरुस्त
- प्रमोटर कॅटलॉग — दुरुस्त
- KPI — प्रमोटर यादी (promoter_list_screen.dart)
- Quick action — आठवडी बाजार काढ
- Franchise List — काढ

### Franchise (८ बदल):
- Seller list → KYC profile + edit
- नवीन सेलर — २ स्टेप KYC (franchise_add_seller_screen.dart)
- Pending verification → KYC edit
- जाहिरात — preview + edit
- Quick Actions — आठवडी बाजार + प्रमोटर कॅटलॉग

### Seller बदल:
- Role multiple selection (seller_type_selection_screen.dart)
- Header — बायरसारखा २ रांगा
- Delivery/Rider/Cargo — GPS + area नाव
- जाहिरात tabs — "Create Offer free"

## 24.2 नवीन फाईल्स
- lib/screens/channel_partner/cp_franchise_kyc_screen.dart
- lib/screens/channel_partner/cp_seller_kyc_screen.dart
- lib/screens/channel_partner/promoter_list_screen.dart

## 24.3 शेवटचा commit
- 6fa053c

## 24.4 अजून बाकी
- PROJECT_MAP.md update
- flutter analyze (नंतर)

---

## 25. UPDATE — NOVEMBER 2026 (मोठा बदल संच — Ads + Cart + GPS + Job + Subscription + Admin)

### 25.1 Ads विभाग — सर्व ४ roles पूर्ण

**Admin:**
- `admin_create_ad_screen.dart` — Preview + Hierarchical Location (राज्य→जिल्हा→तालुका→पिनकोड) + Live Indicator
- `admin_home_screen.dart` — Quick Actions मधून "जाहिरात तयार करा" काढलं; Weekly Market KPI → product detail dialog; Quick Actions franchise-style (१० items)
- `admin_live_ads_screen.dart` — "Create New Ad" (no + sign) + Preview dialog + Full-screen Edit + Delete

**Franchise:**
- `franchise_create_ad_screen.dart` — `initialAd` parameter (edit mode) + Hierarchical Location + Preview → Edit → Live
- `franchise_home_screen.dart` — "Create Ad" Quick Action काढलं; "Ad Approvals" → "Approval Pending जाहिराती"
- `franchise_ad_screen.dart` — २ tabs (Approval Pending + Live); "Create New Ad" (no + sign); Live card मध्ये Preview (primary) + Full-screen Edit icon + Delete

**Channel Partner:**
- `cp_create_ad_screen.dart` — Hierarchical Location + Preview → Edit → Live (थेट Live)
- `channel_partner_home_screen.dart` — Quick Actions franchise-style (८ items: Add Franchise + Franchise Verification + Add Seller + Seller Verification + Approval Pending जाहिराती + Revenue Report + आठवडी बाजार + प्रमोटर कॅटलॉग)
- `cp_ads_screen.dart` — २ tabs + "Create New Ad" + Preview + Full-screen Edit + Delete

**Seller:**
- `seller_advertisements_screen.dart` — AMOLE Offers tab काढलं; Live जाहिरातींवर बजेट वाढवा + मुदत वाढवा (Demo)
- `seller_advertisement_screen.dart` — Hierarchical Location + Preview → Edit → Approval (थेट Live नाही)

### 25.2 Cart icon + Favourite icon — सर्व buyer screens

**Standard position:** `actionsPadding: EdgeInsets.only(right: 8)` + Favourite (40x40) + Cart (40x40, badge)
- `weekly_market_screen.dart` — Back button + Favourite + Cart (reference position) + Favourite onTap → BuyerFavouriteScreen
- `buyer_home_screen.dart` — Icons reorder: Notification → Profile → Favourite → Cart
- `buyer_favourite_screen.dart` — Snackbar काढलं; Green button + badge; Favourite icon + Cart
- `zatpat_home_screen.dart` — Favourite + Cart 2mm shift (ZatPat + Kirana Mart दोन्ही)
- `hotel_food_home_screen.dart` — Favourite + Cart 2mm shift (दोन्ही screens)
- `product_detail_screen.dart` — Cart 1mm shift

### 25.3 GPS + Google Maps

**`AndroidManifest.xml`:**
- `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `INTERNET`, `ACCESS_NETWORK_STATE`, `CAMERA`, `READ/WRITE_EXTERNAL_STORAGE`
- `queries` — `https` scheme (Google Maps), `geo`, `tel`, `mailto`

**Screens:**
- `ride_booking_screen.dart` — Google Maps साठी pickup GPS coordinates / drop text search + green toast
- `parcel_booking_screen.dart` — तेच + deniedForever check
- `delivery_boy_home_screen.dart` — deniedForever check + try-catch GPS

### 25.4 Job Portal — पूर्ण नवीन (३ tabs)

**`job_portal_screen.dart`:**
- **Tab 1 — नोकऱ्या शोधा:** Live job list + detail dialog (संपर्क नाही) + Apply ₹30 fee → contact दिसतो
- **Tab 2 — माझे प्रोफाइल:** CV upload काढलं → Resume builder (KYC + शैक्षणिक + अनुभव + पगार + skills) + Profile Live Free
- **Tab 3 — कर्मचारी शोधा:** Filters (शिक्षण + जॉब प्रोफाइल) + Candidate cards (LIVE badge) + "+ नवीन Employee Requirement Post करा" form (job details + contact email/mobile/website/social) → Live

### 25.5 Seller Subscription — ४ plans

**`seller_subscription_screen.dart`:**
- Plan 1: Free — 5 products + 1 जाहिरात Free
- Plan 2: ₹499 / 5 months — 10 products + 5 जाहिराती
- Plan 3: ₹999 / 1 year — 20 products (Popular badge)
- Plan 4: ₹1,500 / 1 year — 100 products

### 25.6 Seller Home — Ecosystem Network

**`seller_home_screen.dart`:**
- "प्रोफाइल व्ह्यूज" KPI → **"Amole Ecosystem"**
- Tap → chart dialog (४ stats: एकूण ग्राहक, Sellers, Promoters, Products — progress bars सह)

### 25.7 Admin — ON/OFF + Expiry + Tabs

**`admin_channel_partners_screen.dart`:** StatefulWidget + ON/OFF toggle + Active/Inactive badge
**`admin_franchise_list_screen.dart`:** ४ tabs (सर्व/Active/Inactive/KYC Pending) + expiry + ON/OFF toggle
**`admin_seller_list_screen.dart`:** ४ tabs + expiry + franchise-under + ON/OFF toggle (`ctx` parameter fix)
**`admin_view_dashboard_screen.dart`:** पूर्ण view-only (TextFields → Text; Save button काढलं; "View Only" info box)

### 25.8 Franchise + CP — Seller/Franchise/Promoter lists

**`franchise_seller_list_screen.dart`:** Expiry + ON/OFF toggle + Active/Inactive badge
**`cp_franchise_screen.dart`:** ४ tabs + expiry + ON/OFF toggle + status auto-adjust
**`cp_seller_screen.dart`:** ४ tabs + expiry + ON/OFF toggle
**`promoter_list_screen.dart`:** ON/OFF toggle + status badge

### 25.9 नवीन / बदललेल्या files (एकूण)

**Ads (६):** admin_create_ad, admin_home, admin_live_ads, franchise_create_ad, franchise_ad, franchise_home, cp_create_ad, cp_ads, channel_partner_home, seller_advertisements, seller_advertisement

**Cart/Favourite (६):** weekly_market, buyer_home, buyer_favourite, zatpat_home, hotel_food_home, product_detail

**GPS (४):** AndroidManifest, ride_booking, parcel_booking, delivery_boy_home

**Job (१):** job_portal_screen (पूर्ण नवीन)

**Subscription (१):** seller_subscription_screen

**Seller Home (१):** seller_home_screen

**Admin ON/OFF (४):** admin_channel_partners, admin_franchise_list, admin_seller_list, admin_view_dashboard

**Franchise/CP lists (४):** franchise_seller_list, cp_franchise, cp_seller, promoter_list

### 25.10 Git स्थिती

- शेवटचा commit: `ce900e2` — Fix: ctx parameter in admin_seller_list
- Branch: `main` — GitHub शी जुळतंय
- `flutter analyze` errors: **0** ✅
- Warnings/info: ~२०८ (deprecated, unused — Stage 3 पर्यंत नको)

### 25.11 अजून बाकी

- **Codespace मध्ये APK build** — `flutter build apk --release`
- **Test** — mobile वर सर्व screens
- **Stage 3** (Firebase) — अजून सुरू नाही

### 25.12 नवीन AI साठी — महत्त्वाच्या नोंदी

1. **`admin_seller_list_screen.dart`** — `_buildSellerCard` मध्ये `BuildContext ctx` parameter हवा (हे fix झालं)
2. **`admin_franchise_list_screen.dart`** — `context` थेट वापरलंय, `ctx` नाही ✅
3. **Favourite icon** — सर्व buyer screens मध्ये `BuyerFavouriteScreen` उघडतं
4. **Hierarchical Location pattern** — `admin_create_ad_screen.dart` मध्ये पूर्ण example
5. **ON/OFF toggle pattern** — `active` field + status auto-adjust
6. **Tabs pattern** — `_selectedTab` + `_filtered` getter + `_buildTab` helper
## 26. UPDATE — DECEMBER 2026 (CP Accounting + small fixes)

- CP Accounting — Date Range Picker (start ते end). Commit: eed02b5
- Franchise Buyer List — view-only (प्रोफाइल उघडत नाही).
- Admin Ecosystem — 'Ecosystem Overview' शीर्षक काढलं.
- CP Create Ad + CP Ads — edit बटन → Create screen edit mode मध्ये.
- flutter analyze — 0 errors.



# 28. UPDATE — DECEMBER 2026 (Stage 3 — Firebase सुरू)

## 28.1 Firebase सेटअप
- नवीन प्रोजेक्ट: `amole-app` (Spark Plan). जुनं `amole-production` तसंच ठेवलं.
- `google-services.json` → `android/app/`.
- Gradle मध्ये Google Services Plugin जोडला.
- `main.dart` मध्ये `Firebase.initializeApp()` चालू.
- Firestore: `asia-south1 (Mumbai)`, Standard Edition, Test Mode.

## 28.2 Authentication (खरं OTP)
- `lib/services/auth_service.dart` तयार.
- `mobile_number_screen.dart` — Firebase Phone Auth + टेस्ट शॉर्टकट:
  - `9999999999` → OTP `123456`
  - `8888888888` → Seller
  - `7777777777` → Franchise
  - `6666666666` → CP
  - `9657741742` → Admin
- `otp_screen.dart` — खरं OTP verify.
- `role_selection_screen.dart` — Role Firestore (`users`) + SharedPreferences मध्ये सेव्ह.

## 28.3 पुढचं बाकी
- `splash_screen.dart` Auto-Login.
- Firestore वर Products/Sellers/Orders डेटा.
- Cloudflare R2 स्टोरेज.
- Cashfree, Mapbox, Tracelet, Shiprocket.

# 30. UPDATE — १४ DECEMBER २०२६ (FINAL REFERRAL RULE CLARIFICATION)

Amol ने Referral नियम अंतिम केला:
- Referrer Buyer, Seller, Franchise, CP किंवा Admin असू शकतो.
- Referral Reward Points फक्त Buyer Referrer ला मिळतात. Seller, Franchise, CP, Admin यांना Referral Reward Points मिळत नाहीत.
- उदाहरण: X Buyer ने Y नवीन Buyer ला Referral Link/Code ने जोडले; Y च्या प्रत्येक पात्र खरेदीवर X Buyer ला Referral Reward Points मिळतील.
- Non-Buyer role ने नवीन Buyer refer केला तर attribution नोंदवता येईल; पण त्या referrer ला reward मिळणार नाही.
- Referral attribution registration वेळी validate करून immutable ठेवायचे; Pincode/Franchise/CP mapping बदलल्याने referral owner बदलणार नाही.
- Duplicate/pre-existing mobile आणि self-referral वर reward नाही. प्रत्येक पात्र खरेदीचा स्वतंत्र audit ledger entry; duplicate payment/order callbacks मुळे दुहेरी credit नाही.
- Cancel/return/refund झालेल्या orders च्या reward reversal/timing ची अचूक अंमलबजावणी करण्यापूर्वी Amol कडून policy निश्चित करायची.
- आधी नोंदलेला Referral 0.25% rate बदललेला नाही; calculation लागू करण्यापूर्वी विद्यमान commission/reward rules शी verify करायचा.

हा नियम AGENTS.md Section १७.६ मध्ये authoritative आहे आणि STAGE_3_FULL_PROMPT.md / TESTING_PLAN.md मध्येही लागू करायचा.


---

# 31. UPDATE — १४ DECEMBER २०२६ (AUTHORITATIVE STAGE 3 + TESTING RULES)

## 31.1 Testing target
सुमारे २५ लोकांच्या मोबाईलवर पूर्ण App End-to-End तपासायचा आहे. Buyer, Seller, Franchise, CP, Admin workflows; Seller किमान १० Products; फोटो upload; Buyer product discovery; Cart/Checkout/Order; Seller order handling; payment status; notifications; wallet/commission; logout/login आणि data persistence समाविष्ट.
- १०–२० मोबाईलवर प्रत्यक्ष OTP; उर्वरित Firebase Test Phone Numbers.
- Payment फक्त Sandbox/Test किंवा simulated mode. Amol ची परवानगी नसताना वास्तविक पैसे नाहीत.
- Pass/Fail प्रत्यक्ष test नंतरच नोंदवायचे. TESTING_PLAN.md checklist अधिकृत.

## 31.2 Tech stack आणि खर्च
Authentication: Firebase Authentication; Database: Cloud Firestore; Images/Files: Cloudflare R2 only; Notifications: FCM; Payments: Cashfree; Maps: Mapbox; Location: Tracelet.
Firebase Spark वरच राहायचे. Blaze upgrade नाही; Firebase Storage वापरायचे नाही. Paid services/SMS credits/Cloud Billing साठी आधी Amol ची परवानगी. Firebase Functions production deployment ला billing लागू होऊ शकते; alternative backend निवड अद्याप अंतिम नाही. R2 secrets app मध्ये ठेवायचे नाहीत.

## 31.3 Stage 3 implementation स्थिती
- Firebase project amole-app Spark plan; Android config आणि Firebase initialization जोडल्याची नोंद.
- AuthService, Phone Auth, OTP आणि Role Selection मधून users save code उपलब्ध; पूर्ण production security verify करायची.
- Splash Auto-login/session security/test shortcuts तपासायचे.
- ProductModel/ProductService उपलब्ध. add_product_screen मध्ये authenticated Firebase user साठी Firestore save आणि demo shortcut साठी local demo save जोडले आहे.
- seller_products_screen चे पूर्ण Firestore read/list integration verify करायचे.
- Firestore database अस्तित्व/region पुन्हा Console मधून verify करायचे; जुन्या नोंदी व अलीकडील screenshot मध्ये विसंगती आहे.
- Firestore Security Rules production-ready असल्याचे समजू नये.
- Cloudflare R2 bucket/secure upload, Cashfree, Mapbox, Tracelet आणि Shiprocket production integrations बाकी.

## 31.4 Growth targets
१ CP → १० Franchise; प्रत्येक Franchise → १,००० Seller आणि ५,००० Buyer; प्रत्येक Seller किमान १० Products. ६ महिन्यांत १० CP आणि १२ महिन्यांत ३६ CP लक्ष्य.

| टप्पा | CP | Franchise | Seller | Buyer | किमान Products |
|---|---:|---:|---:|---:|---:|
| १ CP | १ | १० | १०,००० | ५०,००० | १,००,००० |
| ६ महिने | १० | १०० | १,००,००० | ५,००,००० | १०,००,००० |
| १२ महिने | ३६ | ३६० | ३,६०,००० | १८,००,००० | ३६,००,००० |

## 31.5 Permanent IDs आणि अंतिम Referral नियम
- Buyer/Seller/Franchise/CP/Admin साठी permanent Public IDs: AM-BYR-000001, AM-SEL-000001, AM-FRN-000001, AM-CP-000001, AM-ADM-000001 हे उदाहरण formats.
- Firebase Auth UID आणि Public ID वेगळे. Public ID secure backend मधून atomic पद्धतीने तयार करायचा; mapping बदलल्याने ID बदलत नाही.
- Referrer Buyer, Seller, Franchise, CP किंवा Admin असू शकतो; पण Referral Reward Points फक्त Buyer Referrer ला.
- X Buyer ने नवीन Buyer Y ला Link/Code ने जोडल्यास Y च्या प्रत्येक पात्र खरेदीवर X ला Referral Reward Points.
- Seller/Franchise/CP/Admin ने refer केलेल्या Buyer चे attribution ठेवता येईल; non-Buyer referrer ला Referral Reward Points नाहीत.
- Referral attribution immutable; Pincode/Franchise/CP reassignment ने referrer बदलत नाही.
- Duplicate/pre-existing mobile आणि self-referral वर reward नाही; प्रत्येक eligible purchase साठी एकच audit ledger entry.
- Cancel/return/refund reward reversal/timing ची अंमलबजावणी करण्यापूर्वी Amol ची अंतिम policy घ्यायची.

## 31.6 पुढील कामाचा क्रम
२५ लोकांची E2E testing → bugs fix व Amol approval → Auth/OTP/session security → Unique IDs/referral/hierarchy mapping → Firestore schema/security → Seller Products/Buyer discovery → R2 → Cart/Orders → Cashfree sandbox → Wallet/Commission/Referral/Ads/FCM → load/security testing.

## #32 — FINAL ORDER COMPLETION AND REFERRAL REWARD TIMING (14 Dec 2026)

Amol ने सेवा-निहाय Order Completion आणि Referral Reward timing निश्चित केले:

- **Global Shopping:** Delivery नंतर 7 दिवसांचा Return Period पूर्ण झाला आणि Return झाले नाही, तेव्हा Order Completed.
- **Mom's Miracle:** Global Shopping चाच भाग; तोच 7 दिवसांचा Return Period/No-Return नियम.
- **#ZatPat:** ग्राहकाला वस्तू प्रत्यक्ष मिळालेली असावी, Delivery Boy ने ग्राहकाचा OTP verify/submit केलेला असावा आणि Payment success verify झालेले असावे. मग Order Completed.
- **Kirana Mart:** #ZatPat चाच भाग; तोच Payment + Delivery OTP नियम.
- **दुकानातील QR Code Payment:** ग्राहकाने दुकानाचा QR scan करून Amole द्वारे Payment केले आणि Payment यशस्वी verify झाले की व्यवहार Completed. QR scan/payment initiation एकट्याने पुरेसे नाही.
- **Cargo Service:** Payment success + प्रत्यक्ष delivery/service completion + आवश्यक Delivery OTP verification झाल्यावर Completed.
- **Rider Service:** Payment success + ride/service प्रत्यक्ष पूर्ण + लागू OTP verification झाल्यावर Completed.

**Referral:** Referral Reward Points फक्त Order/व्यवहार Completed झाल्यानंतर पात्र Buyer Referrer ला द्यायचे. Seller/Franchise/CP/Admin Referrer ला Points नाहीत; attribution/reporting ठेवता येईल. प्रत्येक order/transaction ID साठी एकच reward ledger credit (idempotency). Failed/cancelled/incomplete व्यवहारावर reward नाही. Refund/return नंतर reward reversal ची policy अजून Amol कडून स्वतंत्रपणे निश्चित करायची.

ही नोंद AGENTS.md मधील Section 18, STAGE_3_FULL_PROMPT.md मधील Section 12 आणि TESTING_PLAN.md मधील Section 17 शी सुसंगत आहे. कोणताही App code बदललेला नाही.


## 33. BUYER CURRENT GPS, 10 KM LOCAL DISCOVERY AND MAP COST (15 Dec 2026)

### Amol-confirmed decisions
- Local Shops / #ZatPat उघडल्यावर Buyer चे त्या क्षणाचे current GPS एकदा घ्यायचे.
- Buyer च्या current GPS पासून 10 km मधील पात्र दुकानदार आणि Products दाखवायचे.
- सतत GPS tracking/polling नाही. नवीन GPS फक्त screen पुन्हा उघडल्यावर किंवा user ने Refresh केल्यावर.
- GPS permission denied किंवा location unavailable असल्यास स्पष्ट सूचना द्यायची; Pincode/Taluka fallback ची UX अजून implementation आधी निश्चित करायची.
- Seller च्या दुकानाचे प्रत्यक्ष Latitude/Longitude, पूर्ण address, State, District, Taluka आणि Pincode profile मध्ये साठवायचे. Geohash search helper म्हणून वापरता येईल; अंतिम निकालात exact distance तपासायचे.
- Global Shopping all-India/global राहील; 10 km filter लागू नाही.
- Amole मध्ये map UI/Google Maps Platform API key/Maps API वापरायची नाही. गरज असल्यास Seller च्या दिलेल्या coordinates/address वरून सामान्य Google Maps Directions link बाहेर उघडायची.
- GPS, Geohash आणि device-side distance calculation यांना स्वतंत्र Maps API खर्च नाही. Firestore reads/writes मात्र Spark Free quota च्या अधीन; quota ओलांडल्यास शुल्क शक्य. कायम शून्य platform cost ची हमी नाही.
- कमी reads साठी Geohash candidate search, exact distance filter, cursor pagination, lazy loading आणि caching वापरायचे.

### Implementation status — NOT IMPLEMENTED / VERIFY FIRST
ही निर्णय नोंद आहे; feature complete झाल्याचा दावा नाही. मागील read-only audit मध्ये Seller Registration मधील GPS coordinates स्थानिक variables मध्ये होते; Firestore persistence सिद्ध झालेले नव्हते. Seller Profile मधील GPS demo असल्याचे आढळले. Buyer Profile GPS माहिती demo स्वरूपाची होती. त्यामुळे code बदलण्यापूर्वी current branch मधील संबंधित files/models/services पुन्हा तपासणे आवश्यक.
- Seller: actual shop GPS capture + Firestore persistence बाकी/verify.
- Buyer: #ZatPat entry-time current GPS capture and reuse बाकी/verify.
- 10 km Geohash-based Seller/Product discovery बाकी.
- Global Shopping unrestricted discovery कायम ठेवणे.
- Google Maps Directions external link only; Maps API integration नाही.
- Existing Rider/Delivery/Cargo Stand Location and radius workflow मध्ये बदल करू नये.


## 34. CURRENT VERIFIED PROJECT STATE — 16 DECEMBER 2026

हा विभाग जुन्या Stage 2/Stage 3 स्थितीविषयीच्या नोंदींपेक्षा नवीन आहे.

### 34.1 प्रत्यक्ष पूर्ण / तपासलेले
- Seller Add Product मधील image selection → crop → preview → Save action Android फोनवर यशस्वीपणे तपासला; APK build यशस्वी.
- flutter_image_compress 2.5.1 वापरले; source photo max 5 MB, compression target 200 KB, hard max 500 KB; main + up to 4 additional photos.
- Crop/compression झाले आहे; फोटो अजून device temporary directory मध्ये असतो. R2 upload/permanent CDN URL नाही.
- flutter analyze 2>&1 | grep "error •" | head -20 output रिकामा होता; यावरून पूर्ण analyzer clean असल्याचा व्यापक दावा करू नये.
- Cloudflare R2 bucket amole-products तयार: APAC, Standard, Private; Public Access आणि Public Development URL बंद; Custom Domain/CORS अजून नाही.
- Cloudflare Worker amole-upload-api Hello World template पर्यंत तयार; Deploy नाही, R2 binding/upload endpoint नाही.
- Firestore मध्ये सध्या फक्त users collection असल्याचे वापरकर्त्याने सांगितले. एका document मध्ये createdAt, phone, role=buyer, uid आहेत. products/sellers/orders collections नाहीत.
- Seller Save action UI test झाला; Firestore मध्ये Product document persist झाल्याची खात्री नाही. Buyer ला product दिसत नसल्याचे तपासायचे आहे.

### 34.2 Firestore Rules — असुरक्षित temporary स्थिती
वापरकर्त्याने १६ डिसेंबर २०२६ रोजी Console मधील Rules दिले. मुख्य अट:

    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2027, 1, 13);
    }

- 13 Jan 2027 पूर्वी सर्व paths साठी सर्वांना read/write access; authentication, role किंवा ownership तपासणी नाही.
- Production-ready नाहीत. Rules अद्याप बदललेले नाहीत. AI ने Console Rules स्वतःहून बदलू नयेत; schema/ownership review, Marathi explanation आणि स्पष्ट मंजुरी आवश्यक.
- users/{uid}.role client-editable असल्यास तो एकटाच Worker authorization साठी trusted source नाही; role elevation रोखणारी server-controlled व्यवस्था आवश्यक.

### 34.3 सध्या सुरू असलेले
- Firebase Auth ID Token ची server-side verification आणि trusted Seller role/ownership ठरवणे.
- Cloudflare Worker + R2 secure upload design.
- Seller Product Firestore save आणि Buyer Global Shopping display मधील जोडणी/अडचण तपासणे.

### 34.4 पुढील कामाचा प्राधान्यक्रम
1. Current branch मधील ProductService, ProductModel, Seller Add Product आणि Seller Products screen पुन्हा inspect करा.
2. products collection नसल्याने Seller Save action चा वास्तविक परिणाम शोधा; demo/local save आणि Firestore save वेगळे ओळखा.
3. आधी मंजूर Global Shopping scope: lib/screens/buyer/global_shopping_home_screen.dart आणि आवश्यकतेनुसार lib/services/product_service.dart. Existing Cart/Product Detail/demo fallback न मोडता Firestore products दाखवा. प्रत्येक code edit पूर्वी Amol कडून स्पष्ट OK घ्या.
4. Seller → Firestore Product → Buyer Global Shopping end-to-end test करा.
5. Firestore schema/ownership आणि default-deny Security Rules design करा; production आधी लागू करा.
6. Firebase ID Token + trusted Seller authorization नंतरच Worker upload endpoint तयार करा; R2 binding, MIME/size validation आणि CDN domain नंतर.
7. Orders/Cart/Payments व इतर Stage 3 modules पुढील टप्प्यांत.

### 34.5 Cloudflare/R2 सुरक्षा व खर्च नियम
- Firebase Spark plan कायम; Blaze किंवा Firebase Storage साठी स्वतंत्र स्पष्ट मंजुरी आवश्यक.
- R2 bucket Private ठेवायचा; Public access आत्ता enable करू नये.
- Flutter App मध्ये R2 secret/API token ठेवायचा नाही. स्वतंत्र R2 API token तयार केलेला नाही.
- Worker Hello World अजून deploy नाही. Worker Paid plan किंवा paid feature साठी मंजुरी आवश्यक.
- amole.in domain खरेदी झाले आहे; DNS/custom domain/CDN configure नाही. DNS बदलापूर्वी plan व मंजुरी घ्या.
- Product images R2 वर upload झाल्याचा किंवा permanent CDN URL उपलब्ध असल्याचा दावा करू नये.

### 34.6 AI workflow / खर्च वाचवणे
- User beginner आहे; मराठीत सोपे स्पष्टीकरण द्या.
- प्रत्येक code edit आधी files आणि कारण सांगून स्पष्ट OK घ्या; एकावेळी एकच बदल.
- Login/OTP/logout flow किंवा unrelated screens बदलू नयेत.
- GitHub/Codespaces free usage जपा; शक्यतो GitHub connector वापरून approved scoped edits; Codespace फक्त आवश्यक Flutter analyze/build/device test साठी.
- git add ., git reset --hard, git revert, branch मागे नेणे निषिद्ध.
- User test/approval शिवाय code commit करू नये.

## 35. SELLER PROFILE + PERMANENT SELLER PUBLIC ID WORKER — 18 DECEMBER 2026

### Code integration committed to main
- `workers/seller-id/src/index.js` आता Firebase Phone Auth ID Token ची signature, issuer, audience, expiry आणि verified phone number तपासतो.
- Seller self-registration साठी Custom Claim आवश्यक ठेवलेला नाही. Worker फक्त caller च्या स्वतःच्या UID साठी Seller Profile तयार/अपडेट करतो; existing `users/{uid}` मध्ये दुसरा role असल्यास request नाकारतो. या endpoint मधून Admin, Franchise किंवा CP अधिकार मिळत नाहीत.
- एका Firestore transaction मध्ये `sellerProfiles/{uid}`, `users/{uid}` मधील `role: seller`, आणि `counters/sellerPublicId` update होतात. आधीचा Seller Public ID कायम राहतो; नवीन Seller साठी counter मधून unique ID तयार होतो.
- `lib/services/seller_store_service.dart` Worker API call वापरते; `seller_profile_detail_screen.dart` यशस्वी save नंतर Seller ID दाखवते.
- `http: ^1.6.0` dependency जोडली; lockfile मधील विद्यमान package direct main म्हणून नोंदवला.
- Worker README मध्ये endpoint, body, response आणि deployment checklist अद्ययावत केली.

### Not yet deployed or runtime-tested
- Cloudflare Worker deploy नाही; Google Service Account secrets जोडलेले नाहीत.
- Firestore API/IAM/billing परिणाम तपासून स्वतंत्र परवानगी घ्यावी; Firebase Blaze किंवा कोणताही paid upgrade करू नये.
- Flutter build मध्ये actual Worker URL `AMOLE_SELLER_ID_WORKER_URL` dart-define मधून द्यावा.
- Flutter `pub get` / analyze / APK build आणि Worker runtime tests बाकी.
- Rate limiting, token revocation आणि abuse monitoring बाकी.
- Worker Service Account Firestore REST API वापरतो; त्याचे IAM permissions अत्यंत मर्यादित ठेवावेत. Client Firestore Rules बदलण्याची गरज या Worker write flow साठी नाही.
- Seller Public Profile मध्ये private KYC/bank/Aadhaar/PAN माहिती कधीही ठेवू नये.

**Status: Code integration committed, deployment and verification pending. Production-ready नाही.**

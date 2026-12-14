# AMOLE APP — STAGE 3 MASTER IMPLEMENTATION PLAN

Repository: amolimpexinternational/amole-app | Branch: main

हा implementation plan आहे; यातील कोणतेही काम पूर्ण/production-ready असल्याचा दावा नाही. प्रत्येक बदलापूर्वी existing code तपासा, Amol ला मराठीत समजवा आणि स्पष्ट OK नंतरच बदल करा.

## 1. Business hierarchy
- Roles: Buyer, Seller, Franchise, Channel Partner (CP), Admin. Promoter हा Buyer चा mini-seller/promoter प्रकार.
- Hierarchy: Admin → CP → Franchise → Pincode → Buyer/Seller.
- प्रत्येक Buyer आणि Seller स्वतःच्या Pincode शी जोडलेला.
- प्रत्येक Pincode ला सामान्य स्थितीत एक Franchise आणि एक CP mapping.
- एका Franchise कडे किमान १ व कमाल ५ Pincode.
- एका District मध्ये CP-1 ते CP-5 असे १ ते ५ CP allocation slots.
- प्रत्येक CP कडे किमान १ व कमाल २०० Franchise. CP कोणत्या Franchise सांभाळेल हे Admin ठरवतो.
- Pincode ला Franchise नसेल/Franchise OFF असेल तर Buyer/Seller operations Admin अंतर्गत सुरू राहतात. District ला CP नसेल/CP OFF असेल तर active Franchise Admin अंतर्गत चालतात. CP OFF मुळे Franchise OFF होत नाही; Franchise OFF मुळे Buyer/Seller बंद होत नाहीत.
- Mapping बदलल्याने permanent IDs, referral attribution, orders, transactions किंवा reward history बदलत नाही.

## 2. Permanent IDs and referral
- Buyer, Seller, Franchise, CP आणि Admin यांना स्वतंत्र permanent Public Unique ID. उदाहरण: AM-BYR-000001, AM-SEL-000001, AM-FRN-000001, AM-CP-000001, AM-ADM-000001.
- Firebase Auth UID हा authentication identity; Public ID हा user-facing identifier. दोन्ही वेगळे.
- ID secure backend मधून atomic/transactional पद्धतीने generate करायचा; client counter वापरायचा नाही. Pincode/District/CP slot हे ID मध्ये embed करू नयेत.
- Referral देणारा Buyer, Seller, Franchise, CP किंवा Admin असू शकतो; परंतु Referral Reward Points फक्त Buyer referrer ला.
- X Buyer ने Y नवीन Buyer ला referral link/code ने जोडल्यास Y च्या प्रत्येक पात्र खरेदीवर X ला Referral Reward Points.
- Seller/Franchise/CP/Admin ने refer केलेल्या नवीन Buyer चे attribution ठेवता येईल, पण त्या non-Buyer referrer ला Referral Reward Points नाहीत.
- Referral attribution registration वेळी validate करून immutable ठेवायचे. नंतर Pincode/Franchise/CP mapping बदलल्याने referral owner बदलू नये.
- Duplicate/pre-existing mobile आणि self-referral reward पात्र नाहीत. प्रत्येक पात्र खरेदीचा स्वतंत्र audit ledger; duplicate callbacks मुळे दुहेरी credit नको.
- Cancel/return/refund झालेल्या orders च्या reward reversal/timing ची policy implementation पूर्वी Amol कडून निश्चित करायची. Existing Referral 0.25% rate बदललेला नाही; लागू करण्यापूर्वी calculation verify करायचे.

## 3. Growth targets
१ CP → १० Franchise. प्रत्येक Franchise → १,००० Seller + ५,००० Buyer. प्रत्येक Seller किमान १० Products.

| Target | CP | Franchise | Seller | Buyer | Minimum products |
|---|---:|---:|---:|---:|---:|
| 1 CP | 1 | 10 | 10,000 | 50,000 | 100,000 |
| 6 months | 10 | 100 | 100,000 | 500,000 | 1,000,000 |
| 12 months | 36 | 360 | 360,000 | 1,800,000 | 3,600,000 |

हे planning targets आहेत; load/performance testing आवश्यक.

## 4. Confirmed technology and cost limits
- Authentication: Firebase Authentication.
- Database: Cloud Firestore.
- Images/files: Cloudflare R2 only. Firebase Storage वापरायचे/Enable करायचे नाही.
- Notifications: Firebase Cloud Messaging.
- Payments: Cashfree.
- Maps: Mapbox. Location: Tracelet.
- Firebase Spark plan वरच राहायचे; Amol ची स्वतंत्र परवानगी नसताना Blaze upgrade किंवा paid service सुरू करू नये.
- Firebase Functions production deployment ला billing लागू होऊ शकते. Cloudflare Workers किंवा अन्य backend पर्याय तपासता येतील; अंतिम निवड Amol च्या मंजुरीनंतर.
- R2 secret/access keys Flutter app मध्ये कधीही ठेवू नयेत; secure backend मधून authenticated upload.
- Production OTP provider, SMS rates, DLT registration आणि recurring costs आधी स्पष्ट करून मंजुरी घ्यावी.

## 5. Existing implementation — verify before building on it
- Firebase project amole-app Spark plan; Android Firebase config आणि Firebase.initializeApp यांची नोंद आहे.
- AuthService, Phone Auth, OTP आणि role save code उपलब्ध; production security/complete flow verify करणे बाकी.
- Splash auto-login/session handling आणि test shortcuts production मध्ये निष्क्रिय करण्याची तपासणी बाकी.
- ProductModel/ProductService उपलब्ध. add_product_screen मध्ये authenticated user असल्यास Firestore save, demo shortcut असल्यास local demo save जोडले आहे.
- seller_products_screen Firestore read/list पूर्ण आहे असे गृहीत धरू नये.
- Firestore database अस्तित्व/region Console मधून पुन्हा verify करायचे; जुन्या नोंदी आणि अलीकडील screenshot मध्ये विसंगती आहे.
- Firestore Security Rules production-ready समजू नयेत.
- Cloudflare R2 bucket/upload, Cashfree, Mapbox, Tracelet, Shiprocket production integrations बाकी.

## 6. Implementation order and approval gates
1. TESTING_PLAN.md नुसार सुमारे २५ लोकांसह पूर्ण Demo/Test E2E testing; १०–२० real OTP devices, उर्वरित Firebase test numbers. Payments sandbox/simulated only.
2. Critical bugs दुरुस्त करून Amol ची मंजुरी.
3. Authentication, OTP, session, logout, auto-login, role access आणि duplicate registration.
4. Permanent Public IDs, referral attribution/reward ledger, Pincode–Franchise–CP assignment आणि Admin fallback.
5. Firestore schema review, indexes, ownership आणि default-deny Security Rules.
6. Seller product create/edit/list आणि Buyer discovery; pagination व stock/price validation.
7. Secure Cloudflare R2 image/file upload.
8. Cart, checkout, order groups, order status, cancel/return/refund.
9. Cashfree sandbox, server-side payment verification आणि idempotent webhook.
10. Wallet, commission, settlement, referral rewards, ads, FCM आणि other modules.
11. Security, performance, backup, load testing आणि limited rollout.

## 7. Suggested Firestore domains (design first; do not blindly create)
users, buyers, sellers, franchises, channel_partners, districts, pincodes, assignments, products, inventory, carts, orders, order_items, payment_attempts, wallets, transactions, commissions, settlements, referrals, reward_ledger, ads, offers, notifications, audit_logs, counters/configuration. Existing collections/schema तपासून मगच final करायचे. Sensitive writes server-side; role/ownership Security Rules मध्ये enforce.

## 8. Referral testing and backend requirements
- Buyer referrer → new Buyer: each eligible purchase creates one reward entry to referring Buyer.
- Seller/Franchise/CP/Admin referrer → new Buyer: attribution may be stored, but no Referral Reward Points to non-Buyer.
- Referral owner immutable; duplicate mobile/self-referral blocked; duplicate event idempotent.
- Reward calculation rate, qualifying order state and return/refund reversal finalized with Amol before implementation.

## 9. Working protocol
Existing file/code तपासा; बदलापूर्वी file व कारण मराठीत सांगा; OK मिळाल्यावरच बदल; unrelated code/login flow disturb करू नका; flutter analyze errors 0; user test/OK नंतरच task पूर्ण. प्रत्येक milestone नंतर PROJECT_STATUS.md update.

## 10. Decisions still requiring Amol
Production OTP provider/DLT; Spark-compatible secure backend; Cloudflare Worker hosting; Firestore final schema/database status; reward timing on returns/refunds; R2 bucket/domain/cost; Cashfree production settings; paid service and production rollout approvals.


## 11. FINAL REFERRAL POLICY — AMOL CONFIRMED
ही policy इतर जुन्या/सामान्य referral वर्णनांपेक्षा प्राधान्याने लागू:
- Referrer role Buyer, Seller, Franchise, CP किंवा Admin असू शकतो.
- Referral Reward Points फक्त Buyer Referrer ला मिळतात. Seller, Franchise, CP आणि Admin यांना Referral Reward Points मिळत नाहीत.
- उदाहरण: X हा Buyer, Y या नवीन Buyer ला स्वतःच्या Referral Link/Code ने जोडतो. Y ने केलेल्या प्रत्येक पात्र खरेदीवर X Buyer ला Referral Reward Points मिळतात.
- Non-Buyer referrer ने नवीन Buyer जोडल्यास attribution/reporting ठेवता येईल; पण त्याला reward मिळत नाही.
- Referral attribution registration वेळी validate करून immutable ठेवायचे. Pincode, Franchise किंवा CP mapping बदलल्याने referral owner बदलत नाही.
- Duplicate/pre-existing mobile, self-referral आणि duplicate order/payment events वर duplicate reward नाही.
- प्रत्येक पात्र खरेदीचा स्वतंत्र audit ledger entry.
- Cancel/return/refund नंतर reward reverse करायचा का आणि केव्हा, याची अंतिम policy implementation आधी Amol कडून घ्यायची.
- आधीच्या business rules मधील Referral 0.25% दराचा संदर्भ बदललेला नाही; actual calculation/qualifying purchase state implementation पूर्वी verify करायचा.

## 12. FINAL ORDER COMPLETION AND REFERRAL REWARD TIMING

Amol-confirmed policy. Backend, order state machine, payment webhooks, delivery OTP and reward ledger यांची रचना करताना हे नियम लागू करायचे.

### Service completion conditions
- **Global Shopping:** Delivered timestamp नंतर 7 दिवसांचा Return Period संपला आणि Return नोंदले गेले नाही, तेव्हा Completed.
- **Mom's Miracle:** Global Shopping चा भाग; हाच 7 दिवसांचा Return Period/No-Return नियम.
- **#ZatPat:** Payment server-side/provider कडून success verify + ग्राहकाला वस्तू प्रत्यक्ष मिळाल्याचा Delivery Boy OTP verify; दोन्ही अटी पूर्ण झाल्यावर Completed.
- **Kirana Mart:** #ZatPat चा भाग; हाच Payment + Delivery OTP नियम.
- **Direct in-store QR payment:** दुकानाचा QR scan करून Amole मधून केलेला Payment success verify झाला की संबंधित transaction/order Completed. QR scan किंवा payment initiation alone म्हणजे Completed नाही.
- **Cargo Service:** Payment success verify + प्रत्यक्ष cargo delivery/service completion + आवश्यक Delivery OTP verification झाल्यावर Completed.
- **Rider Service:** Payment success verify + ride/service प्रत्यक्ष पूर्ण + लागू OTP verification झाल्यावर Completed.

### Reward ledger conditions
- Referral Reward Points फक्त संबंधित Order/transaction वरील Completion condition पूर्ण झाल्यावरच credit करायचे.
- फक्त Buyer Referrer ला Referral Reward Points; Seller/Franchise/CP/Admin referrer साठी attribution/reporting मात्र ठेवता येईल.
- प्रत्येक Order/transaction ID साठी एकदाच reward credit; webhook/event retry साठी idempotency व audit ledger आवश्यक.
- Payment failed, cancelled किंवा incomplete असल्यास reward नाही.
- Return/refund झाल्यावर आधी credit केलेले points reverse करायचे का/केव्हा, याची policy implementation पूर्वी Amol कडून घ्यायची; स्वतःहून गृहीत धरू नये.

या अटी Firestore order/payment status model, server-side payment verification, delivery OTP flow, scheduled 7-day Return Period completion आणि referral reward ledger यांच्याशी जोडून implement/test करायच्या. Mom's Miracle ला स्वतंत्र completion policy देऊ नये; Kirana Mart ला स्वतंत्र completion policy देऊ नये.


## 13. AMOL-CONFIRMED BUYER GPS / 10 KM LOCAL DISCOVERY / NO MAP API (15 DEC 2026)

Implement this only after inspecting the exact current registration, profile, Product, and Firestore code and obtaining Amol's approval for the files to change.

### Local Shops / #ZatPat
- On opening the Local Shops / #ZatPat screen, obtain the Buyer's current device GPS location once.
- Search for eligible nearby shops and their available Products within a 10 km radius from that location.
- Do not continuously poll or track the Buyer while the screen is open. Obtain a fresh location only on screen re-entry or explicit user refresh.
- If permission is denied or GPS is unavailable, show a clear message. The Pincode/Taluka fallback UX remains to be decided before implementation. Do not use background location without explicit approval.
- Seller profile must store actual shop Latitude/Longitude, full shop address, State, District, Taluka and Pincode. Do not use demo/hard-coded coordinates as production location.
- Geohash may be stored as a derived search field. Use geohash bounds to find candidates, then calculate exact distance and keep only shops <= 10 km.
- Use minimal fields, cursor pagination, lazy loading and caching. Avoid full collection reads and repeated GPS/Firestore calls during rebuilds.

### Global Shopping
- Keep Global Shopping all-India/global; do not apply the 10 km local radius.

### Maps and cost
- Do not build an in-app map UI and do not integrate Google Maps Platform/Maps API or require a Maps API key.
- If Buyer wants directions, open a normal Google Maps Directions URL using the Seller-provided shop coordinates/address (e.g. through url_launcher). This is an external app/link handoff, not a Maps API integration.
- Device GPS, Geohash generation and coordinate-distance calculation do not themselves incur a Google Maps API fee. Firestore reads/writes/data transfer remain subject to Firebase Spark free quotas; charges may apply if quotas are exceeded or paid services are later approved. Never promise that all operating costs are permanently zero.
- Existing Rider/Delivery/Cargo Stand Location and its 3/5/10 km notification-radius workflow are separate and must not be redesigned or modified as part of Buyer local shop discovery.

### Security and implementation notes
- Validate and authorize Seller location updates; do not trust arbitrary client writes for sensitive profile fields.
- Store coordinates as numeric fields and derive Geohash consistently. Exact schema/index choices must follow the actual query and current Firestore usage.
- Treat the previous read-only findings as provisional: re-inspect the latest branch and relevant files before coding.
- This is an approved architecture decision, not evidence that the feature is already implemented. Confirm the exact files and purpose with Amol before any code edit.

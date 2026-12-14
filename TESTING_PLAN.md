# AMOLE APP — COMPLETE END-TO-END TESTING PLAN

**Test group:** सुमारे २५ लोक | **उद्देश:** संपूर्ण App प्रत्यक्ष वापरल्यासारखे सुरुवातीपासून शेवटपर्यंत तपासणे.

> प्रत्यक्ष चाचणी न करता Pass लिहू नये. प्रत्येक test साठी tester, role, device, expected/actual, Pass/Fail/Blocked, evidence आणि retest नोंदवा.

## १. Testing Safety आणि Setup
- Demo/Test data वापरा; खरी वैयक्तिक किंवा आर्थिक माहिती टाळा.
- १०–२० मोबाईलवर प्रत्यक्ष OTP; उर्वरित Firebase Test Phone Numbers. Test numbers हे Production OTP नाहीत.
- Payment फक्त Cashfree Sandbox किंवा simulated mode मध्ये. Amol ची परवानगी नसताना real money नाही.
- प्रत्येक role साठी स्वतंत्र test account.
- Logout/login नंतर वेगवेगळ्या accounts चा data मिसळत नाही याची खात्री.
- सुचवलेली वाटणी: १ Admin, १–२ CP, २–३ Franchise, ५–७ Seller आणि उर्वरित Buyer. गरजेनुसार Promoter/Delivery/Rider चाचणी.

## २. Registration, OTP आणि Session
- [ ] Install/update, Splash, Language, Mobile Number flow.
- [ ] चुकीचा/अपूर्ण mobile number reject.
- [ ] प्रत्यक्ष OTP receive आणि योग्य OTP verify.
- [ ] चुकीचा OTP reject; resend, timeout, network failure आणि स्पष्ट error.
- [ ] Firebase test numbers फक्त testing मध्ये वापरले जातात.
- [ ] योग्य Role Selection आणि योग्य Home.
- [ ] Duplicate mobile registration रोखली जाते.
- [ ] App restart नंतर योग्य session.
- [ ] Logout नंतर protected route उघडत नाही.
- [ ] दुसऱ्या account ने Login केल्यावर मागील user चा private data दिसत नाही.
- [ ] Demo shortcuts Production मध्ये authentication bypass करत नाहीत.

## ३. Buyer — संपूर्ण खरेदी
- [ ] Registration/Login आणि Pincode save.
- [ ] Buyer Home, category, search, local shops/sellers आणि product discovery.
- [ ] Product details, फोटो, किंमत, stock आणि seller माहिती योग्य.
- [ ] Favourite add/remove.
- [ ] Cart add/remove आणि quantity बदल.
- [ ] Cart total, delivery fee, discount योग्य.
- [ ] Checkout/address flow.
- [ ] Sandbox payment success/failure/cancel/pending.
- [ ] Order तयार होणे, Order ID, Order History आणि status.
- [ ] Seller ने status बदलल्यावर Buyer ला योग्य माहिती दिसते.
- [ ] योग्य Buyer ला notification.
- [ ] Logout/login नंतर Order व account data कायम.

## ४. Seller — किमान १० Products
- [ ] Registration/Login, Seller type, profile आणि Pincode.
- [ ] KYC/approval demo flow.
- [ ] किमान १० वेगवेगळे Products add.
- [ ] Product name, category, description, price, stock व आवश्यक fields.
- [ ] Product photo निवडणे, preview आणि upload/persistence.
- [ ] Save नंतर Product Seller list मध्ये दिसतो.
- [ ] Product Buyer ला योग्य पद्धतीने दिसतो.
- [ ] Edit/deactivate/delete अपेक्षेप्रमाणे.
- [ ] चुकीची/रिकामी fields, invalid price आणि duplicate taps handling.
- [ ] Stock बदल Buyer ला योग्य दिसतो.
- [ ] Buyer चा Test Order Seller ला दिसतो.
- [ ] Seller order स्वीकारतो/नाकारतो/process करतो; status Buyer ला दिसतो.
- [ ] दुसरा Seller अनधिकृतपणे Product किंवा Order बदलू शकत नाही.
- [ ] R2 integration तयार नसेल तर photo persistence test Blocked म्हणून नोंदवा; local path ला permanent URL समजू नका.

## ५. Franchise
- [ ] Login, profile/KYC आणि Admin-assigned १–५ Pincodes.
- [ ] Assigned Pincodes मधील Buyer/Seller records योग्य.
- [ ] Seller KYC/approval आणि Ads/Offers approval.
- [ ] Notifications, reports, wallet/commission demo calculations.
- [ ] Franchise OFF झाल्यावर Buyer/Seller login व व्यवहार सुरू राहतात; Admin fallback.

## ६. Channel Partner (CP)
- [ ] Login, District आणि CP-1 ते CP-5 allocation slot.
- [ ] Admin ने assign केलेल्या १–२०० Franchises दिसतात.
- [ ] CP Admin शिवाय Franchise mapping बदलू शकत नाही.
- [ ] Dashboard, approvals, Ads, reports आणि notifications.
- [ ] CP OFF झाल्यावर त्याच्या Franchises OFF होत नाहीत.
- [ ] CP अनुपस्थित/OFF असताना active Franchises Admin अंतर्गत चालतात.

## ७. Admin
- [ ] Protected Admin Login.
- [ ] Buyer/Seller/Franchise/CP lists आणि details.
- [ ] District मध्ये १–५ CP slots assign.
- [ ] CP ला Franchise assign/reassign.
- [ ] Franchise ला १–५ Pincodes assign.
- [ ] ON/OFF आणि Admin fallback नियम.
- [ ] KYC approve/reject.
- [ ] Ads/Offers approval.
- [ ] योग्य recipients ना Notifications.
- [ ] Dashboard, Accounting, Wallet आणि Revenue demo calculations.
- [ ] Admin-only actions इतर roles करू शकत नाहीत.

## ८. Hierarchy, Pincode आणि Permanent IDs
- [ ] प्रत्येक Buyer/Seller स्वतःच्या Pincode शी जोडलेला.
- [ ] प्रत्येक Pincode ला सामान्य स्थितीत एक Franchise आणि एक CP mapping.
- [ ] एका Franchise कडे किमान १ व कमाल ५ Pincodes.
- [ ] एका District मध्ये १ ते ५ CP slots (CP-1 ते CP-5).
- [ ] एका CP कडे किमान १ व कमाल २०० Franchises.
- [ ] CP–Franchise mapping Admin नियंत्रित करतो.
- [ ] Buyer, Seller, Franchise, CP, Admin यांचे Public IDs unique आणि permanent.
- [ ] Mapping बदलल्यावर Public ID बदलत नाही.
- [ ] CP OFF मुळे Franchise OFF होत नाही; Franchise OFF मुळे Buyer/Seller बंद होत नाही.
- [ ] Mapping नसल्यास Admin fallback मुळे App operations चालू राहतात.

## ९. Referral — Amol चा अंतिम नियम
- [ ] Referrer म्हणून Buyer, Seller, Franchise, CP किंवा Admin असू शकतो.
- [ ] Referral Reward Points फक्त Buyer Referrer ला मिळतात.
- [ ] X Buyer ने Y नवीन Buyer ला Referral Link/Code ने जोडल्यास Y च्या प्रत्येक पात्र खरेदीवर X ला Points मिळतात.
- [ ] Seller/Franchise/CP/Admin ने Buyer refer केल्यास attribution नोंदवता येते; पण त्या non-Buyer referrer ला Points मिळत नाहीत.
- [ ] Referral attribution registration वेळी validate होऊन कायमची राहते.
- [ ] Y चा Pincode/Franchise/CP बदलल्याने X हा referrer बदलत नाही.
- [ ] Duplicate/pre-existing mobile आणि self-referral वर reward नाही.
- [ ] प्रत्येक पात्र खरेदीवर एकच reward ledger entry.
- [ ] Duplicate order/payment callback मुळे दुहेरी Points मिळत नाहीत.
- [ ] Cancel/return/refund नंतर reward reversal/timing — Amol ची अंतिम policy मिळाल्यावरच test.

## १०. Cart, Orders, Payment, Return आणि Settlement
- [ ] एका Seller चे अनेक Products Cart मध्ये.
- [ ] Multi-seller cart/order grouping अपेक्षेप्रमाणे.
- [ ] Price/stock/discount/delivery fee validation.
- [ ] Payment success/failure/cancel/pending.
- [ ] Duplicate callback मुळे duplicate Order/credit होत नाही.
- [ ] Order status sequence आणि tracking.
- [ ] Cancel/return/refund flow.
- [ ] ७ दिवस Return Window test.
- [ ] ७ दिवस Settlement cycle (Demo/Sandbox).
- [ ] Seller wallet/commission calculations आणि audit trail.

## ११. Ads, Offers, Promoter आणि Notifications
- [ ] Seller Ad create/preview/submit.
- [ ] Franchise → CP → Admin approval hierarchy.
- [ ] Approved Ad योग्य ठिकाणी दिसतो.
- [ ] Budget, expiry आणि status.
- [ ] Top Offer आणि Weekly Market flow.
- [ ] Promoter catalog/share/attribution.
- [ ] FCM notification योग्य role आणि recipient ला.
- [ ] अनधिकृत user दुसऱ्याचा private data पाहू शकत नाही.

## १२. इतर Modules
- [ ] ZatPat/Kirana: shop → product → cart → order.
- [ ] Hotel Food: hotel → menu → cart → order.
- [ ] Taxi/Ride: pickup/drop → fare → booking status.
- [ ] Parcel/Cargo: pickup/drop → booking → status.
- [ ] Services: request → provider response → completion.
- [ ] Resale/Rent: listing → details → request/contact.
- [ ] Jobs: candidate profile → apply; employer requirement post.
- [ ] Global Shopping/Mom's Miracle: search → product → cart.
- [ ] GPS permission denied/denied forever आणि location unavailable.

## १३. Network आणि Device Reliability
- [ ] Slow/offline internet आणि reconnect.
- [ ] App background/foreground/force close/reopen.
- [ ] Android back button.
- [ ] Permission denied आणि कमी storage.
- [ ] वेगवेगळे Android screen sizes.
- [ ] अनेक Buyer एकाच वेळी order करताना data mix होत नाही.
- [ ] Loading, empty state आणि error messages.
- [ ] जलद/duplicate taps मुळे duplicate action होत नाही.

## १४. Production Security Gate (Demo Testing पासून वेगळा)
- [ ] Firestore Security Rules default-deny आणि role/ownership based.
- [ ] Buyer दुसऱ्याचा private data पाहू शकत नाही.
- [ ] Seller फक्त स्वतःचे Products/Orders बदलतो.
- [ ] Franchise/CP फक्त assigned network पाहतात.
- [ ] Admin-only writes server-side protected.
- [ ] Public ID server-side atomic creation.
- [ ] Referral owner आणि reward eligibility server-side validate.
- [ ] Payment signature/webhook server-side verify.
- [ ] R2 secrets App मध्ये नाहीत.
- [ ] Upload size/type/ownership validation.
- [ ] OTP abuse protection, rate limits आणि audit logs.
- [ ] Backup/restore आणि load/performance tests.

## १५. Test Result Register
| Field | नोंद |
|---|---|
| Test ID | उदा. BUY-001 |
| Tester / Role | Tester आणि भूमिका |
| Device / Android | मोबाईल व version |
| Steps | केलेल्या पायऱ्या |
| Expected / Actual | अपेक्षित / प्रत्यक्ष |
| Result | Pass / Fail / Blocked |
| Evidence | Screenshot / Video / Error |
| Issue / Fix | दोष आणि दुरुस्ती |
| Retest | पुन्हा चाचणी |

## १६. Testing पूर्ण होण्याची अट
सर्व Critical flows Pass; data leak/account mix-up/wrong order amount/unauthorized action नाही; Fail/Blocked issues नोंदवलेले व retest केलेले; Amol ने पूर्ण workflow प्रत्यक्ष तपासून अंतिम OK दिलेला. त्यानंतरच Production readiness/rollout चा निर्णय.

## 17. FINAL ORDER COMPLETION AND REFERRAL REWARD TESTS

### Global Shopping / Mom's Miracle
- [ ] Delivery झाल्याची तारीख/time नोंदवली जाते.
- [ ] Delivery नंतर 7 दिवस पूर्ण होण्यापूर्वी Order Completed होत नाही आणि Referral Points credit होत नाहीत.
- [ ] 7 दिवस पूर्ण झाले व Return नाही, तर Order Completed होते.
- [ ] Mom's Miracle मध्ये हाच Global Shopping नियम लागू होतो.
- [ ] Return नोंदल्यास Order Completed/Reward credit होत नाही.

### #ZatPat / Kirana Mart
- [ ] Payment success verify नसल्यास Order Completed होत नाही.
- [ ] वस्तू प्रत्यक्ष मिळाल्याचा Delivery Boy OTP verify होईपर्यंत Order Completed होत नाही.
- [ ] Payment success + Delivery OTP verification दोन्ही झाल्यावर Order Completed होते.
- [ ] Kirana Mart मध्ये हाच #ZatPat नियम लागू होतो.
- [ ] चुकीचा OTP, duplicate OTP submission किंवा failed payment मुळे completion/reward duplicate किंवा चुकीने होत नाही.

### Direct in-store QR Code Payment
- [ ] दुकानाचा QR scan करून Amole मधून Payment initiation केल्यानेच व्यवहार Completed होत नाही.
- [ ] Payment success server/provider कडून verify झाल्यावरच व्यवहार Completed होतो.
- [ ] Failed/pending payment वर Referral Reward Points नाहीत.

### Cargo Service / Rider Service
- [ ] Payment success verify नसल्यास completion/reward नाही.
- [ ] प्रत्यक्ष service/delivery पूर्ण होऊन लागू OTP verification होईपर्यंत Order Completed होत नाही.
- [ ] Payment success + आवश्यक OTP verification पूर्ण झाल्यावरच Order Completed होते.

### Referral Reward ledger — सर्व सेवा
- [ ] प्रत्येक सेवा-नियमांनुसार Order/transaction Completed झाल्यानंतरच पात्र Buyer Referrer ला Points credit होतात.
- [ ] Seller/Franchise/CP/Admin Referrer साठी attribution असले तरी Referral Reward Points credit होत नाहीत.
- [ ] एकाच Order/transaction ID साठी reward एकदाच credit होतो; duplicate webhook/event retry तपासा.
- [ ] Failed, cancelled किंवा incomplete व्यवहारावर Points credit होत नाहीत.
- [ ] Return/refund नंतर reward reversal बाबत Amol ची स्वतंत्र policy मिळेपर्यंत test result Blocked/Decision Pending म्हणून नोंदवा.


## 18. BUYER GPS AND 10 KM LOCAL DISCOVERY TESTS

### Buyer current GPS
- [ ] Opening Local Shops / #ZatPat requests/reads current device GPS once.
- [ ] GPS is not continuously polled/tracked while the screen remains open.
- [ ] Reopening #ZatPat obtains a fresh GPS location.
- [ ] Explicit Refresh obtains a fresh GPS location once.
- [ ] Denied/denied-forever permission shows a clear message and does not silently use an incorrect location.
- [ ] Location services disabled, timeout, poor GPS accuracy and unavailable location are handled.
- [ ] No background location permission/tracking is introduced for this feature.

### 10 km nearby shops and products
- [ ] Shops clearly within 10 km are eligible.
- [ ] Shops beyond 10 km are excluded.
- [ ] Boundary/rounding tests verify exact distance calculation at approximately 10 km.
- [ ] Geohash candidate search does not omit nearby shops at geohash cell boundaries.
- [ ] Inactive/unavailable sellers and out-of-stock/inactive products are excluded according to approved availability rules.
- [ ] Nearby product results show the correct Seller and shop details.
- [ ] Pagination fetches only the next page; no full products/sellers collection read.
- [ ] Cache reuse avoids repeated reads during ordinary rebuilds/navigation; refresh/re-entry updates location/results as designed.
- [ ] GPS and distance calculation do not call Google Maps APIs.

### Global Shopping and directions
- [ ] Global Shopping results are not restricted to 10 km or current Buyer GPS.
- [ ] Shop directions open a normal external Google Maps Directions link using Seller's actual shop coordinates/address; no Maps API key is required by Amole.
- [ ] If Google Maps is unavailable, graceful external link/app handling is shown where supported.

### Data and privacy
- [ ] Seller State, District, Taluka, Pincode, full shop address and actual numeric Latitude/Longitude are saved correctly.
- [ ] Geohash matches the saved coordinates and is refreshed when shop location changes.
- [ ] Seller cannot modify another Seller's location/profile.
- [ ] Buyer location is used for the requested local search only; no continuous location history is stored.
- [ ] Existing Rider/Delivery/Cargo Stand Location and its radius behavior remain unchanged.
- [ ] Test result distinguishes implemented behavior from blocked/not-yet-integrated behavior.

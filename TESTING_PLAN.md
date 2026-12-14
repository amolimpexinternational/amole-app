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

# Amole Seller Public ID Worker

हा Worker Firebase Phone Authentication ID Token तपासून Seller ची सार्वजनिक Profile, `users/{uid}` मधील Seller role आणि कायमस्वरूपी `AM-SEL-000001` प्रकारचा Public ID सुरक्षितपणे तयार/अपडेट करतो. Firebase UID हा वेगळा internal identifier राहतो.

## स्थिती

**कोड Flutter App शी जोडला आहे; पण Worker अजून Deploy किंवा Runtime-tested नाही. Production-ready घोषित केलेला नाही.** Deploy आणि प्रत्यक्ष चाचणीपूर्वी खालील checklist पूर्ण करावी.

## सुरक्षित नोंदणी पद्धत

1. Seller Firebase Phone Auth ने Login करतो.
2. App Firebase ID Token सह Profile तपशील Worker कडे पाठवते.
3. Worker Token ची signature, issuer, audience, expiry आणि verified phone number तपासतो.
4. Worker फक्त त्याच UID ची Profile लिहितो. दुसऱ्या UID ची Profile बदलता येत नाही.
5. `users/{uid}` आधीपासून दुसऱ्या Role मध्ये असल्यास नोंदणी नाकारली जाते. नवीन user असल्यास Worker `role: seller` तयार करतो.
6. एकाच Firestore transaction मध्ये Profile, user role आणि Seller ID counter update होतात.
7. आधी Seller ID असल्यास तोच ID परत मिळतो; नवीन ID तयार होत नाही.

या Seller self-registration endpoint साठी Custom Claim आवश्यक नाही. हा endpoint कोणालाही Admin, Franchise किंवा Channel Partner अधिकार देत नाही. त्या Roles साठी स्वतंत्र trusted approval/provisioning आवश्यक राहील.

## Worker configuration

`wrangler.toml` मध्ये Firebase project आणि Firestore database ID आहेत. खालील दोन values Cloudflare Worker Secrets म्हणून सेट कराव्यात:

- `GOOGLE_SERVICE_ACCOUNT_EMAIL`
- `GOOGLE_SERVICE_ACCOUNT_PRIVATE_KEY`

Private Key चा पूर्ण PEM मजकूर Secret मध्ये द्यावा. Private Key कधीही Flutter App, GitHub repository किंवा chat मध्ये ठेवू नये.

Google Cloud मध्ये Firestore API आणि Service Account चे आवश्यक IAM permissions तपासावेत. API enablement किंवा billing बदलण्यापूर्वी खर्च तपासून स्वतंत्र मंजुरी घ्यावी. Firebase Spark किंवा Cloudflare Free मुळे Google Cloud API वापर कायम मोफत राहील याची हमी नाही.

## Firestore documents

Worker खालील documents वापरतो; आवश्यक documents पहिल्या Seller save वेळी transaction मधून आपोआप तयार होऊ शकतात:

- `sellerProfiles/{firebaseUid}`: सार्वजनिक Seller Profile आणि `sellerPublicId`
- `users/{firebaseUid}`: `uid`, verified phone, `role: seller`
- `counters/sellerPublicId`: पुढील क्रमांक `nextNumber`

Counter नसल्यास transaction पहिला क्रमांक 1 पासून सुरू करतो. आधीपासून IDs दिलेले असल्यास counter आपोआप सुरू करण्यापूर्वी audit करणे आवश्यक आहे.

## Endpoint

- Method: POST
- Path: `/seller-id`
- Header: `Authorization: Bearer <Firebase ID Token>`
- Content-Type: `application/json`

Request body:

```json
{
  "shopName": "दुकानाचे नाव",
  "ownerName": "मालकाचे नाव",
  "category": "किराणा",
  "district": "नाशिक",
  "pincode": "422001"
}
```

Success response:

```json
{ "sellerPublicId": "AM-SEL-000001" }
```

## Flutter configuration

Flutter मधील Worker URL compile-time define मधून द्यावा:

```bash
flutter build apk --dart-define=AMOLE_SELLER_ID_WORKER_URL=https://YOUR-WORKER-DOMAIN/seller-id
```

`YOUR-WORKER-DOMAIN` हा प्रत्यक्ष Deploy झाल्यावर मिळालेला Worker URL असावा. अंदाजे URL वापरू नये.

## Firestore Rules

Client-side `sellerProfiles` आणि `users` writes बंद राहू शकतात. Worker Service Account द्वारे Firestore REST API वापरतो; त्यामुळे Worker च्या IAM permissions लागू होतात, Firestore Security Rules नव्हे. Public reads साठी विद्यमान Firestore Rules लागू राहतात. Profile document मध्ये फक्त सार्वजनिक माहितीच ठेवावी.

## उर्वरित सुरक्षा/चाचणी

- Worker deploy करणे बाकी.
- Service Account secrets configure करणे बाकी.
- Service Account ला least-privilege IAM देणे बाकी.
- Firestore REST transaction create/update preconditions आणि concurrent requests runtime मध्ये तपासणे बाकी.
- Rate limiting आणि abuse monitoring अद्याप जोडलेले नाहीत.
- Token revocation तपासणी अद्याप नाही; token expiry आणि signature तपासली जाते.
- Worker URL Flutter build मध्ये देणे बाकी.
- Test Seller account वापरून profile create, update, duplicate request, wrong-role rejection आणि public read चाचणी बाकी.
- कोणतीही paid API/billing upgrade स्वतंत्र मंजुरीशिवाय करू नये.

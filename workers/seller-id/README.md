# Amole Seller Public ID Worker

हा Worker Firebase Authentication ID Token तपासून Seller साठी कायमस्वरूपी AM-SEL-000001 प्रकारचा Public ID देतो. Firebase UID हा वेगळा internal authentication identifier राहतो.

## महत्त्वाची स्थिती

**हा Worker अजून Deploy किंवा Production-ready म्हणून घोषित केलेला नाही.** खालील अटी पूर्ण होईपर्यंत Flutter App मधून याला जोडू नये:

1. Firebase Admin-only प्रक्रियेतून पात्र Seller ला Firebase Custom Claim role: "seller" दिलेला असावा. Worker users/{uid}.role वर विश्वास ठेवत नाही.
2. sellerProfiles/{uid} document आधीपासून अस्तित्वात असावा आणि त्यातील ownerUid हा authenticated Firebase UID शी जुळला पाहिजे.
3. Firestore मध्ये counters/sellerPublicId document तयार करून त्यात nextNumber integer field = 1 ठेवावा. Production मध्ये counter value तपासूनच सुरू करावी; आधी वापरलेले ID पुन्हा वाटू नयेत.
4. Google Cloud Service Account ला आवश्यक तेवढाच Firestore access देऊन Firestore API enablement आणि billing implications तपासाव्यात.
5. Firebase ID Token verification, custom claim provisioning, concurrent requests, retries, duplicate request आणि Firestore Rules यांची चाचणी करावी.
6. Cloudflare Worker Secrets मध्येच Service Account credentials ठेवावेत. Private Key कधीही Flutter app, GitHub repository किंवा chat मध्ये ठेवू नये.

## Worker configuration

wrangler.toml मध्ये Firebase project आणि Firestore database ID आहेत. खालील दोन values Cloudflare Worker Secrets म्हणून सेट कराव्यात:

- GOOGLE_SERVICE_ACCOUNT_EMAIL
- GOOGLE_SERVICE_ACCOUNT_PRIVATE_KEY

Private Key चा पूर्ण PEM मजकूर Secret मध्ये द्यावा. खरा key chat मध्ये पाठवू नये.

## Firestore documents

Counter document path: counters/sellerPublicId

Required field:
- nextNumber: integer, सुरुवातीला 1 (फक्त पहिला ID वापरला नसेल तर)

Seller profile path: sellerProfiles/{firebaseUid}

Required fields:
- ownerUid: Firebase Auth UID
- sellerPublicId: Worker कडून तयार होणारा Public ID

Worker Firestore transaction मध्ये counter वाढवतो आणि त्याच transaction मध्ये Seller Profile वर ID लिहितो. आधी ID असेल तर तोच परत देतो; नवीन क्रमांक घेत नाही.

## Endpoint

- Method: POST
- Path: /seller-id
- Header: Authorization: Bearer <Firebase ID Token>
- Body: रिकामा

Success response: { "sellerPublicId": "AM-SEL-000001" }

## Security आणि मर्यादा

- Firebase ID Token ची signature, issuer, audience आणि expiry तपासली जाते.
- फक्त trusted Firebase Custom Claim role=seller स्वीकारला जातो.
- Client कडून UID, role किंवा counter स्वीकारला जात नाही.
- Counter आणि Profile update Firestore transaction मध्ये होतात.
- Worker ला Firestore Service Account OAuth token लागतो; Firebase Spark plan किंवा Cloudflare Free मुळे सर्व Google Cloud/API वापर कायम मोफत राहील याची हमी नाही. कोणतीही billing/paid upgrade परवानगीशिवाय सुरू करू नये.
- Firebase Custom Claim देण्याची Admin-only provisioning प्रक्रिया या Worker मध्ये समाविष्ट नाही. ती तयार आणि तपासल्याशिवाय Worker ID देणार नाही.
- Firestore REST API transaction response स्वरूप आणि Worker code प्रत्यक्ष test केलेले नाहीत. Deploy पूर्वी staging/test project मध्ये तपासणे आवश्यक.
- हा Worker सध्या फक्त Seller ID साठी आहे; इतर Roles चे IDs यात समाविष्ट नाहीत.

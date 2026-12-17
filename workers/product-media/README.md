# Amole Product Media Worker

हा Cloudflare Worker Seller च्या Product फोटोसाठी आहे. तो Flutter App मधील R2 credentials वापरत नाही. R2 Bucket Private राहतो; Worker मार्फतच फोटो Upload आणि सार्वजनिक Product image delivery होते.

## सध्याची स्थिती

**फक्त source code आणि configuration तयार आहेत. Worker Deploy केलेला नाही, R2 Binding/Secrets प्रत्यक्ष जोडलेले नाहीत आणि Runtime Test झालेले नाही.** सध्या Flutter App मधून फोटो Upload होत नाहीत.

## R2 Configuration

- Bucket: `amole-products`
- Binding: `PRODUCT_MEDIA`
- Bucket Private ठेवा.
- R2 Public Development URL चालू करू नका.
- R2 API Token किंवा Secret Flutter App / GitHub मध्ये ठेवू नका.

## Worker secrets

Cloudflare Worker Secrets मध्ये खालील दोन Secrets configure करणे आवश्यक आहे:

- `GOOGLE_SERVICE_ACCOUNT_EMAIL`
- `GOOGLE_SERVICE_ACCOUNT_PRIVATE_KEY`

हीच नावे Seller ID Worker मध्ये वापरली आहेत. Private Key फक्त Cloudflare Secret मध्ये द्यावी; GitHub किंवा Chat मध्ये कधीही ठेवू नये.

Service Account ला Firestore मधील `products/{productId}` document वाचण्यापुरता आवश्यक किमान IAM access द्यावा. IAM बदलण्यापूर्वी Google Cloud billing/charges तपासून स्वतंत्र मंजुरी घ्यावी. Firebase Spark plan मुळे Google Cloud API वापर आपोआप मोफत होत नाही.

## Endpoints

### Upload

- Method: `POST`
- Path: `/upload?productId={firestoreDocumentId}&slot={slot}`
- Header: `Authorization: Bearer <Firebase ID Token>`
- Content-Type: `image/jpeg`
- Raw request body: compressed JPEG bytes

मान्य slots:

- `main`
- `extra-1`
- `extra-2`
- `extra-3`
- `extra-4`

Worker Firebase ID Token ची signature, issuer, audience आणि expiry तपासतो. त्यानंतर Firestore मधील Product document वाचून `sellerId` हा Login UID शी जुळतो का ते तपासतो. फक्त त्या Product चा मालक फोटो Upload करू शकतो.

फोटो कमाल 500 KB, JPEG content type आणि JPEG file signature तपासूनच R2 मध्ये लिहिला जातो. Object key Worker स्वतः तयार करतो:

`products/{firebaseUid}/{productId}/{slot}.jpg`

Success response मध्ये `imageUrl` मिळतो. तो Product document मधील `image` field मध्ये सेव्ह करायचा. अतिरिक्त फोटोसाठी पुढील Flutter/Firestore integration मध्ये स्वतंत्र list field ठरवायचा.

### Public image delivery

- Method: `GET`
- Path: `/media/{firebaseUid}/{productId}/{slot}.jpg`

Product photos या सार्वजनिक Catalog content असल्यामुळे image GET साठी Login लागत नाही. R2 Bucket मात्र Private राहतो; Worker फक्त ठरावीक object key वरून image stream करतो. URL मध्ये UID आणि Firestore Product ID असतात. Product delete केल्यावर जुने R2 objects काढण्याची cleanup प्रक्रिया अद्याप जोडलेली नाही.

## Deploy करण्यापूर्वी आवश्यक

1. Cloudflare account मध्ये Worker तयार/Deploy करण्याची परवानगी.
2. `amole-products` R2 binding जोडणे.
3. Firestore read-only service account आणि सुरक्षित Secrets.
4. Google Cloud API/IAM/billing तपासणी.
5. Worker URL मिळाल्यावर Flutter App मध्ये endpoint जोडणे.
6. Seller upload, दुसऱ्या Seller चा product वापरून नकार, invalid JPEG, 500 KB पेक्षा मोठा फोटो, public image GET या चाचण्या.

**कोणताही Worker deploy, Secret configure, IAM/billing बदल किंवा DNS/custom-domain बदल या source-code कामातून आपोआप होत नाहीत. त्यासाठी स्वतंत्र मंजुरी आणि प्रत्यक्ष चाचणी आवश्यक आहे.**

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Seller च्या सार्वजनिक Store Profile साठी सेवा.
///
/// टीप: प्रत्यक्ष प्रवेश-सुरक्षा Firestore Security Rules मधून लागू करणे आवश्यक आहे.
/// या फाइलमध्ये KYC, बँक, आधार, PAN किंवा खाजगी ग्राहक माहिती सेव्ह केली जात नाही.
class SellerStoreService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  SellerStoreService({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _profiles =>
      _firestore.collection('sellerProfiles');

  /// सध्याच्या Seller ची कायमस्वरूपी Store ID.
  ///
  /// Firebase UID हा स्थिर document ID म्हणून वापरला आहे.
  /// UID हा पासवर्ड/गुप्त token नाही; सार्वजनिक लिंक तयार करताना
  /// पुढे स्वतंत्र छोटा Store slug वापरायचा असल्यास तो वेगळा जोडता येईल.
  String get currentStoreId {
    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('Store Profile पाहण्यासाठी Seller Login आवश्यक आहे.');
    }
    return user.uid;
  }

  /// स्वतःच्या Store ची सार्वजनिक माहिती सेव्ह किंवा अपडेट करते.
  /// फक्त allowlist मधील सार्वजनिक फील्ड्सच सेव्ह होतात.
  Future<void> savePublicProfile({
    required String shopName,
    required String ownerName,
    required String category,
    String description = '',
    String logoUrl = '',
    String city = '',
    String district = '',
    String pincode = '',
    bool isPublic = true,
  }) async {
    final storeId = currentStoreId;
    final profileRef = _profiles.doc(storeId);
    final existing = await profileRef.get();

    final publicData = <String, dynamic>{
      'storeId': storeId,
      'ownerUid': storeId,
      'shopName': shopName.trim(),
      'ownerName': ownerName.trim(),
      'category': category.trim(),
      'description': description.trim(),
      'logoUrl': logoUrl.trim(),
      'city': city.trim(),
      'district': district.trim(),
      'pincode': pincode.trim(),
      'isPublic': isPublic,
      'isActive': true,
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (!existing.exists) {
      publicData['createdAt'] = FieldValue.serverTimestamp();
    }

    await profileRef.set(publicData, SetOptions(merge: true));
  }

  /// Login केलेल्या Seller ची स्वतःची Profile मिळवते.
  Future<Map<String, dynamic>?> getMyProfile() async {
    final snapshot = await _profiles.doc(currentStoreId).get();
    return snapshot.data();
  }

  /// Store ID वापरून सार्वजनिक Profile मिळवते.
  ///
  /// Firestore Rules ने isPublic == true आणि isActive == true
  /// असलेल्या Profile चाच unauthenticated read परवानगी द्यावी.
  Future<Map<String, dynamic>?> getPublicProfile(String storeId) async {
    final normalizedStoreId = storeId.trim();
    if (normalizedStoreId.isEmpty) return null;

    final snapshot = await _profiles.doc(normalizedStoreId).get();
    final data = snapshot.data();

    if (!snapshot.exists ||
        data == null ||
        data['isPublic'] != true ||
        data['isActive'] != true) {
      return null;
    }

    return data;
  }
}

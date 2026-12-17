import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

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

  /// Profile आणि कायमस्वरूपी Seller Public ID trusted Worker कडून सेव्ह करते.
  /// Worker Firebase Phone Auth token तपासतो आणि Profile/ID एकाच transaction मध्ये लिहितो.
  static const String _sellerIdWorkerUrl =
      String.fromEnvironment('AMOLE_SELLER_ID_WORKER_URL');

  Future<String> savePublicProfile({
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
    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('Store Profile सेव्ह करण्यासाठी Seller Login आवश्यक आहे.');
    }
    if (_sellerIdWorkerUrl.isEmpty) {
      throw StateError(
        'Seller ID सेवा अजून जोडलेली नाही. Worker Deploy झाल्यावर App Configuration पूर्ण करावी लागेल.',
      );
    }

    final idToken = await user.getIdToken();
    if (idToken == null || idToken.isEmpty) {
      throw StateError('Firebase Login Token मिळाला नाही. पुन्हा Login करा.');
    }

    final response = await http.post(
      Uri.parse(_sellerIdWorkerUrl),
      headers: {
        'authorization': 'Bearer $idToken',
        'content-type': 'application/json',
      },
      body: jsonEncode({
        'shopName': shopName.trim(),
        'ownerName': ownerName.trim(),
        'category': category.trim(),
        'district': district.trim(),
        'pincode': pincode.trim(),
        'description': description.trim(),
        'logoUrl': logoUrl.trim(),
        'city': city.trim(),
        'isPublic': isPublic,
      }),
    );

    Map<String, dynamic> result;
    try {
      final decoded = jsonDecode(response.body);
      result = decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};
    } catch (_) {
      result = <String, dynamic>{};
    }

    if (response.statusCode != 200) {
      final message = (result['error'] ?? 'Seller Profile सेव्ह झाली नाही.').toString();
      throw StateError(message);
    }

    final publicId = result['sellerPublicId'];
    if (publicId is! String || !RegExp(r'^AM-SEL-\d{6,}$').hasMatch(publicId)) {
      throw StateError('Worker कडून वैध Seller Public ID मिळाली नाही.');
    }
    return publicId;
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

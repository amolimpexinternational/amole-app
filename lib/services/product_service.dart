import 'package:cloud_firestore/cloud_firestore.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ✅ नवीन प्रॉडक्ट जोडणे
  // Firestore कडून कायमस्वरूपी Product ID तयार करून परत देतो.
  Future<String> addProduct(Map<String, dynamic> productData) async {
    final productRef = _firestore.collection('products').doc();

    await productRef.set({
      ...productData,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return productRef.id;
  }

  // ✅ सर्व प्रॉडक्ट्स मिळवणे (Live Stream)
  Stream<QuerySnapshot> getProducts() {
    return _firestore.collection('products').snapshots();
  }

  // ✅ विशिष्ट सेलरचे प्रॉडक्ट्स मिळवणे
  Stream<QuerySnapshot> getSellerProducts(String sellerId) {
    return _firestore
        .collection('products')
        .where('sellerId', isEqualTo: sellerId)
        .snapshots();
  }

  // ✅ प्रॉडक्ट अपडेट करणे (उदा. किंमत किंवा स्टॉक बदलणे)
  Future<void> updateProduct(String productId, Map<String, dynamic> updatedData) async {
    await _firestore.collection('products').doc(productId).update(updatedData);
  }

  // ✅ प्रॉडक्ट डिलीट करणे
  Future<void> deleteProduct(String productId) async {
    await _firestore.collection('products').doc(productId).delete();
  }
}
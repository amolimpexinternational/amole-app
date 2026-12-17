import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Login केलेल्या Seller चाच Product सेव्ह करणे.
  // Firestore Document ID कायमस्वरूपी Product ID असेल.
  Future<String> addProduct(Map<String, dynamic> productData) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Product जोडण्यासाठी आधी Login करा.');
    }

    final requestedSellerId = productData['sellerId'];
    if (requestedSellerId != null &&
        requestedSellerId.toString().isNotEmpty &&
        requestedSellerId != user.uid) {
      throw Exception('दुसऱ्या Seller च्या नावाने Product जोडता येणार नाही.');
    }

    final productRef = _firestore.collection('products').doc();
    final data = Map<String, dynamic>.from(productData);

    // Client कडून आलेल्या sellerId वर विश्वास न ठेवता UID निश्चित करणे.
    data['sellerId'] = user.uid;
    data.remove('id');
    data['createdAt'] = FieldValue.serverTimestamp();

    await productRef.set(data);
    return productRef.id;
  }

  // सर्व उपलब्ध प्रॉडक्ट्स मिळवणे (Live Stream).
  Stream<QuerySnapshot> getProducts() {
    return _firestore.collection('products').snapshots();
  }

  // विशिष्ट Seller चे प्रॉडक्ट्स मिळवणे.
  Stream<QuerySnapshot> getSellerProducts(String sellerId) {
    return _firestore
        .collection('products')
        .where('sellerId', isEqualTo: sellerId)
        .snapshots();
  }

  // Update करण्यापूर्वी Product चा मालक तपासणे.
  Future<void> updateProduct(
    String productId,
    Map<String, dynamic> updatedData,
  ) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Product बदलण्यासाठी आधी Login करा.');
    }

    final productRef = _firestore.collection('products').doc(productId);
    final productSnapshot = await productRef.get();

    if (!productSnapshot.exists) {
      throw Exception('हा Product उपलब्ध नाही.');
    }

    final existingSellerId = productSnapshot.data()?['sellerId'];
    if (existingSellerId != user.uid) {
      throw Exception('तुम्हाला दुसऱ्या Seller चा Product बदलण्याची परवानगी नाही.');
    }

    final safeUpdates = Map<String, dynamic>.from(updatedData);
    // Update मधून मालकी किंवा निर्मितीची माहिती बदलू देऊ नये.
    safeUpdates.remove('sellerId');
    safeUpdates.remove('createdAt');
    safeUpdates.remove('id');

    await productRef.update(safeUpdates);
  }

  // Delete करण्यापूर्वी Product चा मालक तपासणे.
  Future<void> deleteProduct(String productId) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Product Delete करण्यासाठी आधी Login करा.');
    }

    final productRef = _firestore.collection('products').doc(productId);
    final productSnapshot = await productRef.get();

    if (!productSnapshot.exists) {
      throw Exception('हा Product उपलब्ध नाही.');
    }

    final existingSellerId = productSnapshot.data()?['sellerId'];
    if (existingSellerId != user.uid) {
      throw Exception('तुम्हाला दुसऱ्या Seller चा Product Delete करण्याची परवानगी नाही.');
    }

    await productRef.delete();
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ✅ सध्याचा युजर (जर लॉगिन असेल तर)
  User? get currentUser => _auth.currentUser;

  // ✅ OTP पाठवण्याचं फंक्शन
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required Function(String verificationId) onCodeSent,
    required Function(String error) onError,
    required Function(PhoneAuthCredential credential) onAutoVerified,
  }) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) {
          // Android वर स्वतःहून OTP व्हेरिफाय झाला तर
          onAutoVerified(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          onError(e.message ?? 'OTP पाठवताना एरर आला');
        },
        codeSent: (String verificationId, int? resendToken) {
          onCodeSent(verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } catch (e) {
      onError(e.toString());
    }
  }

  // ✅ OTP व्हेरिफाय करण्याचं फंक्शन
  Future<UserCredential?> verifyOTP({
    required String verificationId,
    required String smsCode,
  }) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      return null;
    }
  }

  // ✅ नवीन युजरला Firestore मध्ये सेव्ह करण्यासाठी
  Future<void> saveUserToFirestore({
    required String uid,
    required String phoneNumber,
    required String role,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'phone': phoneNumber,
      'role': role,
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true)); // merge: true म्हणजे जुना डेटा जाणार नाही
  }

  // ✅ लॉगआउट करण्यासाठी
  Future<void> signOut() async {
    await _auth.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('selected_role');
    await prefs.remove('phone_number');
    await prefs.remove('isPromoter');
    await prefs.remove('isDeliveryBoy');
    await prefs.remove('isJoinedAathwadiBazar');
  }
}
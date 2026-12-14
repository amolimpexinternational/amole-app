import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import 'otp_screen.dart';
import '../admin/admin_home_screen.dart'; // ✅ टेस्टिंगसाठी
import '../channel_partner/channel_partner_home_screen.dart'; // ✅
import '../franchise/franchise_home_screen.dart'; // ✅
import '../seller/seller_home_screen.dart'; // ✅

class MobileNumberScreen extends StatefulWidget {
  const MobileNumberScreen({super.key});

  @override
  State<MobileNumberScreen> createState() => _MobileNumberScreenState();
}

class _MobileNumberScreenState extends State<MobileNumberScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool get _isValid => _phoneController.text.trim().length == 10;

  bool _isLoading = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  // ✅ टेस्टिंगसाठी खास नंबर - थेट स्क्रीन उघडण्यासाठी
  void _handleTestNumber(String phone) {
    Widget? destination;
    String? roleToSave;

    switch (phone) {
      case '8888888888':
        destination = const SellerHomeScreen();
        roleToSave = 'seller';
        break;
      case '7777777777':
        destination = const FranchiseHomeScreen();
        roleToSave = 'franchise';
        break;
      case '6666666666':
        destination = const ChannelPartnerHomeScreen();
        roleToSave = 'channel_partner';
        break;
      case '9657741742':
        destination = const AdminHomeScreen();
        roleToSave = 'admin';
        break;
      default:
        return; // इतर नंबरसाठी नेहमीचा फ्लो
    }

    // रोल SharedPreferences मध्ये सेव्ह कर
    SharedPreferences.getInstance().then((prefs) {
      if (roleToSave != null) prefs.setString('selected_role', roleToSave);
    });

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => destination!),
      );
    }
  }

  Future<void> _sendOTP() async {
    if (!_isValid) return;

    final phone = _phoneController.text.trim();

    // ✅ टेस्टिंग नंबर तपासा (OTP शिवाय थेट पुढे)
    if (phone == '8888888888' ||
        phone == '7777777777' ||
        phone == '6666666666' ||
        phone == '9657741742') {
      _handleTestNumber(phone);
      return;
    }

    // ✅ नेहमीचा Firebase OTP फ्लो (9999999999 साठी)
    setState(() => _isLoading = true);
    final phoneNumber = '+91$phone';

    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
          _navigateToOTP('', phoneNumber);
        },
        verificationFailed: (FirebaseAuthException e) {
          setState(() => _isLoading = false);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${e.message}'), backgroundColor: Colors.red),
            );
          }
        },
        codeSent: (String verificationId, int? resendToken) async {
          setState(() => _isLoading = false);
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('phone_number', phone);
          _navigateToOTP(verificationId, phoneNumber);
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  void _navigateToOTP(String verificationId, String phoneNumber) {
    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OTPScreen(
            phoneNumber: phoneNumber,
            verificationId: verificationId,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Text(AppStrings.welcomeTo, style: TextStyle(fontSize: 18, color: AppColors.textLight)),
              const Text(AppStrings.appName, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
              const SizedBox(height: 40),
              const Text(AppStrings.mobileNumber, style: TextStyle(fontSize: 16, color: AppColors.textDark)),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(border: Border.all(color: AppColors.lightGrey), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text('+91', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    ),
                    Container(width: 1, height: 28, color: AppColors.lightGrey),
                    Expanded(
                      child: TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          counterText: '',
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                          border: InputBorder.none,
                          hintText: '98765 43210',
                        ),
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: (_isValid && !_isLoading) ? _sendOTP : null,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(AppStrings.sendOTP),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
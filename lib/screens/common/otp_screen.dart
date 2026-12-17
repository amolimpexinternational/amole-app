import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // ✅ नवीन इम्पोर्ट
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/auth_service.dart';
import '../buyer/buyer_home_screen.dart';
import '../buyer/product_detail_screen.dart';
import '../seller/seller_home_screen.dart';
import '../franchise/franchise_home_screen.dart';
import '../channel_partner/channel_partner_home_screen.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import 'role_selection_screen.dart';

class OTPScreen extends StatefulWidget {
  final String phoneNumber;
  final String verificationId; // ✅ नवीन पॅरामीटर

  const OTPScreen({
    super.key,
    required this.phoneNumber,
    required this.verificationId,
  });

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final TextEditingController _otpController = TextEditingController();
  bool get _isValid => _otpController.text.trim().length == 6;

  bool _isLoading = false; // ✅ लोडिंगसाठी
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();
    if (widget.verificationId.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _continueAfterAuthentication();
      });
    }
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verifyOTP() async {
    if (widget.verificationId.isEmpty) {
      await _continueAfterAuthentication();
      return;
    }
    if (!_isValid) return;

    setState(() => _isLoading = true);

    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: widget.verificationId,
        smsCode: _otpController.text.trim(),
      );

      // ✅ Firebase मध्ये खरं लॉगिन करा
      await _auth.signInWithCredential(credential);

      if (mounted) await _continueAfterAuthentication();
      
    } on FirebaseAuthException catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? 'चुकीचा OTP'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _continueAfterAuthentication() async {
    final phone = widget.phoneNumber.replaceAll(RegExp(r'\D'), '');
    final lastTenDigits = phone.length >= 10
        ? phone.substring(phone.length - 10)
        : phone;

    String? role;
    Widget? destination;

    switch (lastTenDigits) {
      case '9999999999':
        role = 'buyer';
        destination = const BuyerHomeScreen();
        break;
      case '8888888888':
      case '8888888881':
      case '8888888882':
        role = 'seller';
        destination = const SellerHomeScreen();
        break;
      case '7777777777':
      case '7777777771':
      case '7777777772':
        role = 'franchise';
        destination = const FranchiseHomeScreen();
        break;
      case '6666666666':
      case '6666666661':
      case '6666666662':
        role = 'channel_partner';
        destination = const ChannelPartnerHomeScreen();
        break;
    }

    if (role != null && destination != null) {
      setState(() => _isLoading = true);
      try {
        final user = _auth.currentUser;
        if (user == null) {
          throw Exception('Firebase login पूर्ण झाले नाही.');
        }

        await AuthService().saveUserToFirestore(
          uid: user.uid,
          phoneNumber: user.phoneNumber ?? widget.phoneNumber,
          role: role,
        );

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('selected_role', role);
        await prefs.setString('phone_number', lastTenDigits);

        final pendingProductId = prefs.getString('pending_product_id');
        if (role == 'buyer' && pendingProductId != null && pendingProductId.isNotEmpty) {
          await prefs.remove('pending_product_id');
          await prefs.remove('pending_product_name');
          await prefs.remove('pending_product_price');
          await prefs.remove('pending_seller_name');
          await prefs.remove('pending_product_quantity');

          if (!mounted) return;
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailScreen(productId: pendingProductId),
            ),
            (route) => false,
          );
          return;
        }

        if (!mounted) return;
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => destination!),
          (route) => false,
        );
      } catch (e) {
        if (!mounted) return;
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('लॉगिन डेटा सेव्ह करताना अडचण: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textDark),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                AppStrings.enterOTP,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
              const SizedBox(height: 8),
              Text(
                widget.phoneNumber,
                style: const TextStyle(fontSize: 16, color: AppColors.textLight),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                onChanged: (_) => setState(() {}),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, letterSpacing: 8),
                decoration: InputDecoration(
                  counterText: '',
                  hintText: '------',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Resend OTP सुविधा पुढच्या टप्प्यात येईल')),
                    );
                  },
                  child: const Text(AppStrings.resendOTP),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: (_isValid && !_isLoading) ? _verifyOTP : null,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(AppStrings.verifyAndContinue),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class SellerSubscriptionScreen extends StatefulWidget {
  const SellerSubscriptionScreen({super.key});

  @override
  State<SellerSubscriptionScreen> createState() => _SellerSubscriptionScreenState();
}

class _SellerSubscriptionScreenState extends State<SellerSubscriptionScreen> {
  // सध्याचा प्लॅन (आपण हा डायनॅमिक करणार आहोत)
  String _currentPlan = 'Plan 1 — Free';

  // ✅ पेमेंट डायलॉग (Demo)
  void _showPaymentDialog(String planName, String price) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('पेमेंट पूर्ण करा (Demo)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.blue.shade200)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(planName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.primaryBlue)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('पेमेंट पद्धत निवडा:', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 10),
            _paymentOption(Icons.qr_code_scanner, 'UPI (GPay, PhonePe, Paytm)', true),
            _paymentOption(Icons.credit_card, 'क्रेडिट / डेबिट कार्ड', false),
            _paymentOption(Icons.account_balance, 'नेट बँकिंग', false),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // ✅ डेमो पेमेंट यशस्वी
                  Navigator.pop(ctx);
                  setState(() {
                    _currentPlan = planName; // नवीन प्लॅन सेट करा
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('✅ पेमेंट यशस्वी! तुमचा $planName प्लॅन सुरू झाला आहे.'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.successGreen, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text('आता पेमेंट करा', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text('Stage 3 मध्ये Cashfree Payment Gateway जोडले जाईल.', style: TextStyle(fontSize: 11, color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentOption(IconData icon, String title, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryBlue.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isSelected ? AppColors.primaryBlue : Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? AppColors.primaryBlue : Colors.grey),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: TextStyle(fontWeight: FontWeight.w500, color: isSelected ? AppColors.primaryBlue : AppColors.textDark))),
          if (isSelected) const Icon(Icons.check_circle, color: AppColors.primaryBlue, size: 20),
        ],
      ),
    );
  }

  Widget _buildPlanCard(
    BuildContext context, {
    required String name,
    required String price,
    required String period,
    required List<String> features,
    required bool isPremium,
    Color? badgeColor,
  }) {
    // ✅ आपोआप तपासा की हा सध्याचा प्लॅन आहे का
    final isCurrent = _currentPlan == name;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: isPremium
            ? const LinearGradient(
                colors: [AppColors.primaryBlue, AppColors.royalBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: isPremium ? null : AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCurrent ? AppColors.successGreen : AppColors.lightGrey,
          width: isCurrent ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isPremium ? AppColors.white : AppColors.textDark,
                    ),
                  ),
                  if (badgeColor != null) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: badgeColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Popular',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: isPremium ? AppColors.royalBlue : AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              if (isCurrent)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.successGreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'सध्याचा Plan',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isPremium ? AppColors.white : AppColors.primaryBlue,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                period,
                style: TextStyle(
                  fontSize: 13,
                  color: isPremium
                      ? AppColors.white.withValues(alpha: 0.8)
                      : AppColors.textLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 18,
                      color: isPremium ? AppColors.cyan : AppColors.successGreen,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        f,
                        style: TextStyle(
                          fontSize: 13,
                          color: isPremium ? AppColors.white : AppColors.textDark,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isCurrent
                  ? null
                  : () {
                      // ✅ Upgrade बटण दाबल्यावर पेमेंट डायलॉग उघडेल
                      _showPaymentDialog(name, price);
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: isCurrent
                    ? AppColors.lightGrey
                    : (isPremium ? AppColors.white : AppColors.primaryBlue),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                isCurrent ? 'सध्या वापरत आहात' : 'Upgrade करा (पेमेंट)',
                style: TextStyle(
                  color: isCurrent
                      ? AppColors.textLight
                      : (isPremium ? AppColors.primaryBlue : AppColors.white),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        title: const Text(
          'Subscription Plans',
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.successGreen.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: AppColors.successGreen),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'सध्याचा प्लॅन: $_currentPlan',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // === Plan 1: Free ===
            _buildPlanCard(
              context,
              name: 'Plan 1 — Free',
              price: '₹0',
              period: '/ कायम',
              isPremium: false,
              features: [
                '5 Products पर्यंत Listing',
                '1 जाहिरात Free',
                'Basic Analytics',
              ],
            ),

            // === Plan 2: ₹499 / 5 months ===
            _buildPlanCard(
              context,
              name: 'Plan 2 — Starter',
              price: '₹499',
              period: '/ 5 महिने',
              isPremium: false,
              features: [
                '10 Products पर्यंत Listing',
                '5 जाहिराती Free',
                'Basic Analytics',
                'Priority Support',
              ],
            ),

            // === Plan 3: ₹999 / 1 year (Popular) ===
            _buildPlanCard(
              context,
              name: 'Plan 3 — Premium',
              price: '₹999',
              period: '/ 1 वर्ष',
              isPremium: true,
              badgeColor: AppColors.cyan,
              features: [
                '20 Products पर्यंत Listing',
                'Advanced Analytics',
                'Priority Support',
                'Featured Listing',
                'Loyalty Program Access',
              ],
            ),

            // === Plan 4: ₹1500 / 1 year ===
            _buildPlanCard(
              context,
              name: 'Plan 4 — Business',
              price: '₹1,500',
              period: '/ 1 वर्ष',
              isPremium: false,
              features: [
                '100 Products पर्यंत Listing',
                'सर्व Premium Features',
                'Multi-location Support',
                'Dedicated Manager',
                'Custom Branding',
              ],
            ),
          ],
        ),
      ),
    );
  }
}
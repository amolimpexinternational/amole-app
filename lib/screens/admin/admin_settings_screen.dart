import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  // 1. Ad Rates
  final _adTextCtrl = TextEditingController(text: '0.10');
  final _adPhotoCtrl = TextEditingController(text: '0.25');
  final _adVideoCtrl = TextEditingController(text: '0.50');

  // 2. Reward %
  final _buyerRewardCtrl = TextEditingController(text: '2.0');
  final _refereeRewardCtrl = TextEditingController(text: '0.25');

  // 3. Poll Rewards
  final _pollTextCtrl = TextEditingController(text: '0.10');
  final _pollPhotoCtrl = TextEditingController(text: '0.20');
  final _pollVideoCtrl = TextEditingController(text: '0.40');

  // 4. Lucky Draw
  final _luckyTicketPriceCtrl = TextEditingController(text: '5');
  final _luckyCompanyShareCtrl = TextEditingController(text: '50');
  final _luckyWinnerCountCtrl = TextEditingController(text: '10');

  // 5. ZatPat Delivery Rates
  final _zatpat3kmCtrl = TextEditingController(text: '30');
  final _zatpat5kmCtrl = TextEditingController(text: '45');
  final _zatpat7kmCtrl = TextEditingController(text: '60');
  final _zatpat10kmCtrl = TextEditingController(text: '100');

  // 6. Ride Base Rates (Per km)
  final _bikeRateCtrl = TextEditingController(text: '7');
  final _rickshawRateCtrl = TextEditingController(text: '12');
  final _car5RateCtrl = TextEditingController(text: '15');

  // 7. Parcel Base Rates
  final _parcel3WheelerCtrl = TextEditingController(text: '15');
  final _parcel1TonCtrl = TextEditingController(text: '25');

  void _saveSettings() {
    // TODO: Stage 3 - Save to Supabase
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ सर्व सेटिंग्ज यशस्वीरित्या सेव्ह झाल्या!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  void dispose() {
    _adTextCtrl.dispose();
    _adPhotoCtrl.dispose();
    _adVideoCtrl.dispose();
    _buyerRewardCtrl.dispose();
    _refereeRewardCtrl.dispose();
    _pollTextCtrl.dispose();
    _pollPhotoCtrl.dispose();
    _pollVideoCtrl.dispose();
    _luckyTicketPriceCtrl.dispose();
    _luckyCompanyShareCtrl.dispose();
    _luckyWinnerCountCtrl.dispose();
    _zatpat3kmCtrl.dispose();
    _zatpat5kmCtrl.dispose();
    _zatpat7kmCtrl.dispose();
    _zatpat10kmCtrl.dispose();
    _bikeRateCtrl.dispose();
    _rickshawRateCtrl.dispose();
    _car5RateCtrl.dispose();
    _parcel3WheelerCtrl.dispose();
    _parcel1TonCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text('Master Settings (Admin)', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('१. जाहिरात दर (Ad Rates per view)'),
          _buildRateRow('फक्त मजकूर (Text)', _adTextCtrl),
          _buildRateRow('फोटो (Photo)', _adPhotoCtrl),
          _buildRateRow('व्हिडिओ (Video)', _adVideoCtrl),

          _buildSectionTitle('२. रिवॉर्ड पॉईंट्स (%)'),
          _buildRateRow('Buyer ला खरेदीवर (%)', _buyerRewardCtrl),
          _buildRateRow('Referee ला (%)', _refereeRewardCtrl),

          _buildSectionTitle('३. पोल रिवॉर्ड (Poll Rewards)'),
          _buildRateRow('Text पोल', _pollTextCtrl),
          _buildRateRow('Photo पोल', _pollPhotoCtrl),
          _buildRateRow('Video पोल', _pollVideoCtrl),

          _buildSectionTitle('४. लकी ड्रॉ (Lucky Draw)'),
          _buildRateRow('तिकीट किंमत (₹)', _luckyTicketPriceCtrl),
          _buildRateRow('कंपनी हिस्सा (%)', _luckyCompanyShareCtrl),
          _buildRateRow('विजेत्यांची संख्या (%)', _luckyWinnerCountCtrl),

          _buildSectionTitle('५. ZatPat डिलिव्हरी दर (₹)'),
          _buildRateRow('3 km पर्यंत', _zatpat3kmCtrl),
          _buildRateRow('5 km पर्यंत', _zatpat5kmCtrl),
          _buildRateRow('7 km पर्यंत', _zatpat7kmCtrl),
          _buildRateRow('10 km पर्यंत', _zatpat10kmCtrl),

          _buildSectionTitle('६. राईड दर (₹ प्रति km)'),
          _buildRateRow('बाईक (Bike)', _bikeRateCtrl),
          _buildRateRow('रिक्षा (Rickshaw)', _rickshawRateCtrl),
          _buildRateRow('कार ५ सीटर', _car5RateCtrl),

          _buildSectionTitle('७. पार्सल दर (₹ प्रति km)'),
          _buildRateRow('३ चाकी (3 Wheeler)', _parcel3WheelerCtrl),
          _buildRateRow('१ टन (1 Ton)', _parcel1TonCtrl),

          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _saveSettings,
              icon: const Icon(Icons.save, color: Colors.white),
              label: const Text('सर्व सेटिंग्ज सेव्ह करा', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.successGreen,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
      ),
    );
  }

  Widget _buildRateRow(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ),
          SizedBox(
            width: 100,
            height: 40,
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
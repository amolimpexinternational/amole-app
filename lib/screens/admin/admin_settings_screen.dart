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

  // 6. Ride दर — सर्व ८ वाहने, प्रत्येकी ४ slab
  final Map<String, List<TextEditingController>> _rideControllers = {};

  // 7. Parcel दर — सर्व ८ वाहने, प्रत्येकी ४ slab
  final Map<String, List<TextEditingController>> _parcelControllers = {};

  // ✅ 8. Subscription Plans (नवीन)
  final List<Map<String, dynamic>> _subscriptionPlans = [
    {'name': 'Free Plan', 'price': '0', 'duration': 'कायम', 'freeAds': '1', 'maxProducts': '5'},
    {'name': 'Plan 2', 'price': '499', 'duration': '5 महिने', 'freeAds': '5', 'maxProducts': '10'},
    {'name': 'Plan 3', 'price': '999', 'duration': '1 वर्ष', 'freeAds': '10', 'maxProducts': '20'},
    {'name': 'Plan 4', 'price': '1500', 'duration': '1 वर्ष', 'freeAds': '20', 'maxProducts': '100'},
  ];

  final List<Map<String, dynamic>> _rideVehicles = [
    {'key': 'bike', 'label': 'बाईक (Bike)', 'hasData': true},
    {'key': 'rickshaw', 'label': 'रिक्षा (Rickshaw)', 'hasData': true},
    {'key': 'car5', 'label': 'कार 5 सीटर', 'hasData': true},
    {'key': 'car7', 'label': 'कार 7 सीटर', 'hasData': true},
    {'key': 'suv', 'label': 'SUV', 'hasData': false},
    {'key': 'sedan', 'label': 'Special Sedan', 'hasData': true},
    {'key': 'mini_bus_12', 'label': '12 सीटर मिनी बस', 'hasData': true},
    {'key': 'mini_bus_18', 'label': '18 सीटर मिनी बस', 'hasData': true},
  ];

  final List<Map<String, dynamic>> _parcelVehicles = [
    {'key': 'bike', 'label': 'Two Wheeler'},
    {'key': 'three', 'label': 'Three Wheeler (3 चाकी)'},
    {'key': 'ton1', 'label': '1 टन छोटी गाडी'},
    {'key': 'ton2', 'label': '2 टन पिकअप'},
    {'key': 'tempo', 'label': '2 टन+ टेम्पो'},
    {'key': 'truck5', 'label': '5 टन+ ट्रक'},
    {'key': 'truck9', 'label': '9 टन+ ट्रक'},
    {'key': 'container', 'label': 'कंटेनर'},
  ];

  final List<String> _rideSlabLabels = ['0 ते 2 km (फिक्स)', '2 ते 5 km (प्रति km)', '5 ते 10 km (प्रति km)', '10 km नंतर (प्रति km)'];
  final List<String> _parcelSlabLabels = ['पहिले 5 km (फिक्स)', '5 ते 25 km (प्रति km)', '25 ते 100 km (प्रति km)', '100 km नंतर (प्रति km)'];

  @override
  void initState() {
    super.initState();

    final rideDefaults = {
      'bike': ['25', '15', '12', '10'],
      'rickshaw': ['35', '20', '17', '15'],
      'car5': ['50', '25', '22', '20'],
      'car7': ['90', '35', '30', '27'],
      'suv': ['', '', '', ''],
      'sedan': ['70', '30', '28', '25'],
      'mini_bus_12': ['120', '40', '35', '30'],
      'mini_bus_18': ['150', '50', '45', '40'],
    };
    for (final v in _rideVehicles) {
      final key = v['key'] as String;
      final vals = rideDefaults[key] ?? ['', '', '', ''];
      _rideControllers[key] = vals.map((e) => TextEditingController(text: e)).toList();
    }

    final parcelDefaults = {
      'bike': ['45', '10', '8', '7'],
      'three': ['100', '15', '13', '10'],
      'ton1': ['150', '20', '17', '15'],
      'ton2': ['220', '26', '22', '19'],
      'tempo': ['300', '32', '27', '23'],
      'truck5': ['500', '45', '38', '32'],
      'truck9': ['800', '65', '55', '46'],
      'container': ['1500', '100', '85', '70'],
    };
    for (final v in _parcelVehicles) {
      final key = v['key'] as String;
      final vals = parcelDefaults[key] ?? ['', '', '', ''];
      _parcelControllers[key] = vals.map((e) => TextEditingController(text: e)).toList();
    }
  }

  void _saveSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ सर्व सेटिंग्ज यशस्वीरित्या सेव्ह झाल्या!'), backgroundColor: Colors.green),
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
    for (final list in _rideControllers.values) {
      for (final c in list) { c.dispose(); }
    }
    for (final list in _parcelControllers.values) {
      for (final c in list) { c.dispose(); }
    }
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

          // ✅ 8. Subscription Plans Section
          _buildSectionTitle('८. सबस्क्रिप्शन प्लॅन्स (Subscription Plans)'),
          const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Text('प्लॅनवर क्लिक करून किंमत, कालावधी आणि फ्री जाहिराती बदला.', style: TextStyle(fontSize: 11, color: AppColors.textLight)),
          ),
          ..._subscriptionPlans.asMap().entries.map((entry) {
            return _buildPlanCard(entry.key, entry.value);
          }),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => _editPlan(-1, {}), // -1 म्हणजे नवीन प्लॅन
            icon: const Icon(Icons.add, color: AppColors.primaryBlue),
            label: const Text('नवीन प्लॅन जोडा', style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold)),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44),
              side: const BorderSide(color: AppColors.primaryBlue),
            ),
          ),

          _buildSectionTitle('६. राईड दर — सर्व वाहने (₹)'),
          ..._rideVehicles.map((v) {
            final key = v['key'] as String;
            return _buildVehicleExpansionTile(label: v['label'] as String, controllers: _rideControllers[key]!, slabLabels: _rideSlabLabels, hasData: v['hasData'] as bool? ?? true);
          }),

          _buildSectionTitle('७. पार्सल दर — सर्व वाहने (₹)'),
          ..._parcelVehicles.map((v) {
            final key = v['key'] as String;
            return _buildVehicleExpansionTile(label: v['label'] as String, controllers: _parcelControllers[key]!, slabLabels: _parcelSlabLabels, hasData: true);
          }),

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

  // === Helpers ===

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
    );
  }

  Widget _buildRateRow(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500))),
          SizedBox(
            width: 100, height: 40,
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                filled: true, fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Plan Card UI
  Widget _buildPlanCard(int index, Map<String, dynamic> plan) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade300)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        title: Text('${plan['name']} — ₹${plan['price']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text('कालावधी: ${plan['duration']} | फ्री जाहिराती: ${plan['freeAds']} | कमाल प्रॉडक्ट्स: ${plan['maxProducts']}', style: const TextStyle(fontSize: 11)),
        trailing: const Icon(Icons.edit, size: 18, color: AppColors.primaryBlue),
        onTap: () => _editPlan(index, plan),
      ),
    );
  }

  // ✅ Plan Edit Bottom Sheet
  void _editPlan(int index, Map<String, dynamic> plan) {
    final nameCtrl = TextEditingController(text: plan['name']?.toString() ?? '');
    final priceCtrl = TextEditingController(text: plan['price']?.toString() ?? '');
    final durationCtrl = TextEditingController(text: plan['duration']?.toString() ?? '');
    final freeAdsCtrl = TextEditingController(text: plan['freeAds']?.toString() ?? '');
    final maxProdCtrl = TextEditingController(text: plan['maxProducts']?.toString() ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, top: 20, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(index == -1 ? 'नवीन प्लॅन जोडा' : 'प्लॅन एडिट करा', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'प्लॅनचे नाव (उदा. Gold Plan)', border: OutlineInputBorder(), isDense: true)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: TextField(controller: priceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'किंमत (₹)', border: OutlineInputBorder(), isDense: true))),
                  const SizedBox(width: 10),
                  Expanded(child: TextField(controller: durationCtrl, decoration: const InputDecoration(labelText: 'कालावधी (उदा. 6 महिने)', border: OutlineInputBorder(), isDense: true))),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: TextField(controller: freeAdsCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'फ्री जाहिराती', border: OutlineInputBorder(), isDense: true))),
                  const SizedBox(width: 10),
                  Expanded(child: TextField(controller: maxProdCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'कमाल प्रॉडक्ट्स', border: OutlineInputBorder(), isDense: true))),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () {
                    final newPlan = {
                      'name': nameCtrl.text.trim(),
                      'price': priceCtrl.text.trim(),
                      'duration': durationCtrl.text.trim(),
                      'freeAds': freeAdsCtrl.text.trim(),
                      'maxProducts': maxProdCtrl.text.trim(),
                    };
                    setState(() {
                      if (index == -1) {
                        _subscriptionPlans.add(newPlan);
                      } else {
                        _subscriptionPlans[index] = newPlan;
                      }
                    });
                    Navigator.pop(ctx);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue),
                  child: const Text('सेव्ह करा', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVehicleExpansionTile({required String label, required List<TextEditingController> controllers, required List<String> slabLabels, required bool hasData}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade300)),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
        title: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        subtitle: hasData ? null : const Text('दर लवकरच येत आहेत', style: TextStyle(fontSize: 11, color: Colors.orange)),
        children: List.generate(4, (i) {
          return Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                Expanded(child: Text(slabLabels[i], style: const TextStyle(fontSize: 12.5, color: AppColors.textDark))),
                SizedBox(
                  width: 90, height: 38,
                  child: TextField(
                    controller: controllers[i],
                    enabled: hasData,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      prefixText: '₹', isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                      filled: true, fillColor: hasData ? Colors.white : Colors.grey.shade100,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
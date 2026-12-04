import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import 'seller_profile_screen.dart';

class PincodeShopsScreen extends StatefulWidget {
  final String? category;
  const PincodeShopsScreen({super.key, this.category});

  @override
  State<PincodeShopsScreen> createState() => _PincodeShopsScreenState();
}

class _PincodeShopsScreenState extends State<PincodeShopsScreen> {
  // ✅ डिफॉल्ट लोकेशन
  String _buyerState = 'महाराष्ट्र';
  String _buyerDistrict = 'पुणे';
  String _buyerTaluka = 'हवेली';
  String _buyerPincode = '411028';

  // ✅ Hierarchical Location Data (State -> District -> Taluka -> Pincodes)
  final Map<String, Map<String, Map<String, List<String>>>> _locationData = {
    'महाराष्ट्र': {
      'पुणे': {
        'हवेली': ['411028', '411014', '412308'],
        'मुळशी': ['412115', '412108'],
        'जुन्नर': ['410502', '410503'],
        'बारामती': ['413102', '413103'],
      },
      'मुंबई': {
        'अंधेरी': ['400053', '400058'],
        'बोरिवली': ['400066', '400091'],
        'दादर': ['400014', '400028'],
      },
      'नाशिक': {
        'नाशिक': ['422001', '422002'],
        'मालेगाव': ['423203', '423204'],
      },
    },
    'कर्नाटक': {
      'बेंगळुरू': {
        'बेंगळुरू उत्तर': ['560001', '560002'],
        'बेंगळुरू दक्षिण': ['560004', '560005'],
      },
    },
  };

  // ✅ अपडेटेड शॉप डेटा (State, District, Taluka, km सह)
  final List<Map<String, dynamic>> _shops = [
    // --- पुणे, हवेली ---
    {'name': 'श्री गणेश किराणा', 'category': 'किराणा', 'state': 'महाराष्ट्र', 'district': 'पुणे', 'taluka': 'हवेली', 'pincode': '411028', 'rating': '4.5', 'km': 0.3},
    {'name': 'राज मेडिकल', 'category': 'मेडिकल', 'state': 'महाराष्ट्र', 'district': 'पुणे', 'taluka': 'हवेली', 'pincode': '411028', 'rating': '4.8', 'km': 0.5},
    {'name': 'हडपसर भाजी मार्केट', 'category': 'भाजीपाला', 'state': 'महाराष्ट्र', 'district': 'पुणे', 'taluka': 'हवेली', 'pincode': '411028', 'rating': '4.6', 'km': 0.6},
    {'name': 'स्वाद हॉटेल', 'category': 'खाद्यपदार्थ', 'state': 'महाराष्ट्र', 'district': 'पुणे', 'taluka': 'हवेली', 'pincode': '411028', 'rating': '4.7', 'km': 0.8},
    {'name': 'फॅशन पॉईंट', 'category': 'कपडे', 'state': 'महाराष्ट्र', 'district': 'पुणे', 'taluka': 'हवेली', 'pincode': '411028', 'rating': '4.0', 'km': 1.0},
    {'name': 'सह्याद्री किराणा', 'category': 'किराणा', 'state': 'महाराष्ट्र', 'district': 'पुणे', 'taluka': 'हवेली', 'pincode': '411014', 'rating': '4.4', 'km': 4.2},
    {'name': 'ताजा भाजी मंडई', 'category': 'भाजीपाला', 'state': 'महाराष्ट्र', 'district': 'पुणे', 'taluka': 'हवेली', 'pincode': '411014', 'rating': '4.3', 'km': 4.8},
    // --- पुणे, मुळशी (१०km पेक्षा जास्त) ---
    {'name': 'मुळशी किराणा स्टोअर', 'category': 'किराणा', 'state': 'महाराष्ट्र', 'district': 'पुणे', 'taluka': 'मुळशी', 'pincode': '412115', 'rating': '4.2', 'km': 32.0},
    // --- मुंबई, अंधेरी ---
    {'name': 'अंधेरी किराणा', 'category': 'किराणा', 'state': 'महाराष्ट्र', 'district': 'मुंबई', 'taluka': 'अंधेरी', 'pincode': '400053', 'rating': '4.3', 'km': 1.2},
    {'name': 'बोरिवली मेडिकल', 'category': 'मेडिकल', 'state': 'महाराष्ट्र', 'district': 'मुंबई', 'taluka': 'बोरिवली', 'pincode': '400066', 'rating': '4.5', 'km': 2.0},
    // --- नाशिक ---
    {'name': 'नाशिक किराणा', 'category': 'किराणा', 'state': 'महाराष्ट्र', 'district': 'नाशिक', 'taluka': 'नाशिक', 'pincode': '422001', 'rating': '4.2', 'km': 1.5},
  ];

  // ✅ लोकेशन बदलण्यासाठी Bottom Sheet
  void _showChangeLocationDialog() {
    String tempState = _buyerState;
    String tempDistrict = _buyerDistrict;
    String tempTaluka = _buyerTaluka;
    String tempPincode = _buyerPincode;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          // डायनॅमिक लिस्ट्स
          List<String> districts = _locationData[tempState]?.keys.toList() ?? [];
          List<String> talukas = _locationData[tempState]?[tempDistrict]?.keys.toList() ?? [];
          List<String> pincodes = _locationData[tempState]?[tempDistrict]?[tempTaluka] ?? [];

          return Padding(
            padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: MediaQuery.of(ctx).viewInsets.bottom + 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.location_on, color: AppColors.primaryBlue),
                        SizedBox(width: 8),
                        Text('स्थान बदला', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      ],
                    ),
                    IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                  ],
                ),
                const SizedBox(height: 10),

                // १. राज्य
                DropdownButtonFormField<String>(
                  initialValue: tempState,
                  decoration: _inputDeco('राज्य निवडा', Icons.public),
                  items: _locationData.keys.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (v) {
                    setSheetState(() {
                      tempState = v!;
                      tempDistrict = _locationData[tempState]!.keys.first;
                      tempTaluka = _locationData[tempState]![tempDistrict]!.keys.first;
                      tempPincode = _locationData[tempState]![tempDistrict]![tempTaluka]!.first;
                    });
                  },
                ),
                const SizedBox(height: 12),

                // २. जिल्हा
                DropdownButtonFormField<String>(
                  initialValue: tempDistrict,
                  decoration: _inputDeco('जिल्हा निवडा', Icons.location_city),
                  items: districts.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                  onChanged: (v) {
                    setSheetState(() {
                      tempDistrict = v!;
                      tempTaluka = _locationData[tempState]![tempDistrict]!.keys.first;
                      tempPincode = _locationData[tempState]![tempDistrict]![tempTaluka]!.first;
                    });
                  },
                ),
                const SizedBox(height: 12),

                // ३. तालुका
                DropdownButtonFormField<String>(
                  initialValue: tempTaluka,
                  decoration: _inputDeco('तालुका निवडा', Icons.map_outlined),
                  items: talukas.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                  onChanged: (v) {
                    setSheetState(() {
                      tempTaluka = v!;
                      tempPincode = _locationData[tempState]![tempDistrict]![tempTaluka]!.first;
                    });
                  },
                ),
                const SizedBox(height: 12),

                // ४. पिनकोड
                DropdownButtonFormField<String>(
                  initialValue: tempPincode,
                  decoration: _inputDeco('पिनकोड निवडा', Icons.pin_drop_outlined),
                  items: pincodes.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                  onChanged: (v) => setSheetState(() => tempPincode = v!),
                ),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _buyerState = tempState;
                        _buyerDistrict = tempDistrict;
                        _buyerTaluka = tempTaluka;
                        _buyerPincode = tempPincode;
                      });
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('स्थान बदललं: $tempTaluka, $tempDistrict — $tempPincode'),
                          backgroundColor: AppColors.successGreen,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('स्थान बदला', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  InputDecoration _inputDeco(String hint, IconData icon) => InputDecoration(
    labelText: hint,
    prefixIcon: Icon(icon, color: AppColors.primaryBlue),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
  );

  @override
  Widget build(BuildContext context) {
    // ✅ फिल्टर: बायरच्या तालुक्यातील सर्व दुकाने + त्याच्या १० किमी परिसरातील दुकाने
    final filtered = _shops.where((s) {
      if (widget.category != null && s['category'] != widget.category) return false;

      // १. बायर त्याच तालुक्यात आहे का?
      bool sameTaluka = s['taluka'] == _buyerTaluka && s['district'] == _buyerDistrict;
      
      // २. दुकान बायरच्या १० किमी अंतरात आहे का? (GPS डेमो)
      bool within10km = (s['km'] as double) <= 10.0;

      return sameTaluka || within10km;
    }).toList()
      ..sort((a, b) {
        // आधी अंतरानुसार (जवळचे आधी), मग नावानुसार
        int cmp = (a['km'] as double).compareTo(b['km'] as double);
        if (cmp != 0) return cmp;
        return (a['name'] as String).compareTo(b['name'] as String);
      });

    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.category == null ? 'आपल्या गावातील दुकाने' : '${widget.category} — दुकाने',
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text('Pincode: $_buyerPincode', style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
      body: Column(
        children: [
          // लोकेशन बार
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(Icons.location_on, color: AppColors.primaryBlue, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '$_buyerTaluka, $_buyerDistrict — $_buyerPincode',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                TextButton.icon(
                  onPressed: _showChangeLocationDialog,
                  icon: const Icon(Icons.edit_outlined, size: 14),
                  label: const Text('बदला', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'या परिसरात सध्या कोणतंही दुकान नाही.\n\n"बदला" वर क्लिक करून दुसरं स्थान निवडा.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textLight),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final shop = filtered[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(
                          builder: (_) => SellerProfileScreen(sellerName: shop['name'] as String, category: shop['category'] as String),
                        )),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.lightGrey),
                            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 6, offset: const Offset(0, 2))],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 52, height: 52,
                                decoration: BoxDecoration(color: AppColors.primaryBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                                child: const Icon(Icons.store_outlined, color: AppColors.primaryBlue, size: 26),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(shop['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
                                    const SizedBox(height: 4),
                                    Text(shop['category'] as String, style: const TextStyle(fontSize: 12, color: AppColors.textLight)),
                                    const SizedBox(height: 4),
                                    Row(children: [
                                      const Icon(Icons.star, color: AppColors.primaryOrange, size: 14),
                                      const SizedBox(width: 4),
                                      Text(shop['rating'] as String, style: const TextStyle(fontSize: 12, color: AppColors.textDark)),
                                      const SizedBox(width: 12),
                                      const Icon(Icons.location_on_outlined, color: AppColors.textLight, size: 14),
                                      const SizedBox(width: 2),
                                      Text('${shop['km']} km', style: const TextStyle(fontSize: 12, color: AppColors.textLight)),
                                    ]),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: AppColors.textLight),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
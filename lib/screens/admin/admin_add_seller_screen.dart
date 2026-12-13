import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../constants/app_colors.dart';

class AdminAddSellerScreen extends StatefulWidget {
  const AdminAddSellerScreen({super.key});

  @override
  State<AdminAddSellerScreen> createState() => _AdminAddSellerScreenState();
}

class _AdminAddSellerScreenState extends State<AdminAddSellerScreen> {
  final _formKey = GlobalKey<FormState>();

  // --- हायरार्की (CP & Franchise) ---
  String? _selectedChannelPartner;
  String? _selectedFranchise;

  // --- मूलभूत माहिती ---
  final _shopNameController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _mobileController = TextEditingController();
  String _selectedCategory = 'किराणा';
  String _selectedPlan = 'Free Plan';

  // --- पत्ता व लोकेशन ---
  final _pincodeController = TextEditingController();
  final _addressController = TextEditingController();
  final _stateController = TextEditingController();
  final _districtController = TextEditingController();
  final _talukaController = TextEditingController();
  String _gpsLocation = '';

  // --- KYC माहिती ---
  final _aadhaarController = TextEditingController();
  final _panController = TextEditingController();
  final _bankAccController = TextEditingController();
  final _ifscController = TextEditingController();

  // --- फोटो अपलोड ---
  File? _shopPhoto;
  File? _aadhaarPhoto;
  File? _panPhoto;

  // --- शोध कीवर्ड ---
  final _keywordsController = TextEditingController();

  // Stage 2: Demo Data
  final List<Map<String, String>> _channelPartners = [
    {'id': 'CP-001', 'name': 'अमोल देशमुख', 'mobile': '9876543210'},
    {'id': 'CP-002', 'name': 'संजय पाटील', 'mobile': '9876543211'},
  ];

  final List<Map<String, String>> _franchises = [
    {'id': 'FR-001', 'name': 'नाशिक फ्रँचायझी', 'cpId': 'CP-001'},
    {'id': 'FR-002', 'name': 'पुणे फ्रँचायझी', 'cpId': 'CP-001'},
    {'id': 'FR-003', 'name': 'मुंबई फ्रँचायझी', 'cpId': 'CP-002'},
  ];

  final List<String> _categories = ['किराणा', 'भाजीपाला', 'मेडिकल', 'कपडे', 'खाद्यपदार्थ', 'इलेक्ट्रॉनिक्स'];
  final List<String> _plans = ['Free Plan', 'Plan 2 (₹499 / 5 months)', 'Plan 3 (₹999 / 1 year)', 'Plan 4 (₹1500 / 1 year)'];

  List<Map<String, String>> get _filteredFranchises {
    if (_selectedChannelPartner == null) return [];
    return _franchises.where((f) => f['cpId'] == _selectedChannelPartner).toList();
  }

  Future<void> _pickImage(String type) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (pickedFile != null) {
      setState(() {
        if (type == 'shop') _shopPhoto = File(pickedFile.path);
        if (type == 'aadhaar') _aadhaarPhoto = File(pickedFile.path);
        if (type == 'pan') _panPhoto = File(pickedFile.path);
      });
    }
  }

  void _getGpsLocation() {
    // Stage 3: Geolocator वापरून खरे लोकेशन घ्यावे लागेल. सध्या फक्त डेमो.
    setState(() {
      _gpsLocation = '18.5204° N, 73.8567° E (हवेली, पुणे)';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ GPS लोकेशन मिळालं (Demo)')),
    );
  }

  void _addSeller() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedChannelPartner == null || _selectedFranchise == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('कृपया CP आणि Franchise निवडा'), backgroundColor: Colors.red),
      );
      return;
    }

    if (_shopPhoto == null || _aadhaarPhoto == null || _panPhoto == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('कृपया सर्व फोटो अपलोड करा'), backgroundColor: Colors.red),
      );
      return;
    }

    // TODO: Stage 3 - Save to Supabase
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ नवीन Seller संपूर्ण KYC सह जोडला गेला! (Demo)'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _shopNameController.dispose();
    _ownerNameController.dispose();
    _mobileController.dispose();
    _pincodeController.dispose();
    _addressController.dispose();
    _stateController.dispose();
    _districtController.dispose();
    _talukaController.dispose();
    _aadhaarController.dispose();
    _panController.dispose();
    _bankAccController.dispose();
    _ifscController.dispose();
    _keywordsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('नवीन Seller जोडा (Admin)'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // === १. मूलभूत माहिती (आधीचा २) ===
            _sectionTitle('१. मूलभूत माहिती'),
            _buildField('दुकानाचे नाव *', _shopNameController, 'उदा. पाटील किराणा स्टोअर', isRequired: true),
            _buildField('मालकाचे नाव *', _ownerNameController, 'उदा. राजेश पाटील', isRequired: true),
            _buildField('मोबाईल नंबर *', _mobileController, '10 अंकी नंबर', keyboard: TextInputType.phone, isRequired: true),

            _label('श्रेणी (Category) *'),
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: _inputDecoration(''),
              items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (v) => setState(() => _selectedCategory = v!),
            ),
            const SizedBox(height: 14),

            _label('सबस्क्रिप्शन प्लॅन *'),
            DropdownButtonFormField<String>(
              initialValue: _selectedPlan,
              decoration: _inputDecoration(''),
              items: _plans.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (v) => setState(() => _selectedPlan = v!),
            ),

            // === २. पत्ता व लोकेशन (आधीचा ३) ===
            _sectionTitle('२. पत्ता व लोकेशन'),
            _buildField('पूर्ण पत्ता', _addressController, 'घर क्र., गल्ली, परिसर', maxLines: 2),
            Row(
              children: [
                Expanded(child: _buildField('राज्य', _stateController, 'उदा. महाराष्ट्र')),
                const SizedBox(width: 10),
                Expanded(child: _buildField('जिल्हा', _districtController, 'उदा. पुणे')),
              ],
            ),
            Row(
              children: [
                Expanded(child: _buildField('तालुका', _talukaController, 'उदा. हवेली')),
                const SizedBox(width: 10),
                Expanded(child: _buildField('पिनकोड *', _pincodeController, '6 अंकी', keyboard: TextInputType.number, isRequired: true)),
              ],
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _getGpsLocation,
              icon: const Icon(Icons.my_location, color: AppColors.primaryBlue),
              label: Text(_gpsLocation.isEmpty ? 'GPS लोकेशन घ्या' : _gpsLocation, style: const TextStyle(color: AppColors.primaryBlue)),
              style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 44)),
            ),

            // === ३. हायरार्की (CP & Franchise) (आधीचा १) ===
            _sectionTitle('३. हायरार्की (CP & Franchise)'),
            _label('Channel Partner निवडा *'),
            DropdownButtonFormField<String>(
              initialValue: _selectedChannelPartner,
              isExpanded: true,
              decoration: _inputDecoration('CP निवडा'),
              items: _channelPartners.map((cp) => DropdownMenuItem(
                value: cp['id'],
                child: Text('${cp['name']} (${cp['id']})'),
              )).toList(),
              onChanged: (v) => setState(() {
                _selectedChannelPartner = v;
                _selectedFranchise = null;
              }),
              validator: (v) => v == null ? 'CP निवडा' : null,
            ),
            const SizedBox(height: 14),
            _label('Franchise निवडा *'),
            DropdownButtonFormField<String>(
              key: ValueKey(_selectedChannelPartner),
              initialValue: _selectedFranchise,
              isExpanded: true,
              decoration: _inputDecoration(_selectedChannelPartner == null ? 'आधी CP निवडा' : 'Franchise निवडा'),
              items: _filteredFranchises.map((f) => DropdownMenuItem(
                value: f['id'],
                child: Text('${f['name']} (${f['id']})'),
              )).toList(),
              onChanged: _selectedChannelPartner == null ? null : (v) => setState(() => _selectedFranchise = v),
              validator: (v) => v == null ? 'Franchise निवडा' : null,
            ),

            // === ४. KYC माहिती ===
            _sectionTitle('४. KYC माहिती'),
            _buildField('आधार क्रमांक *', _aadhaarController, 'XXXX XXXX XXXX', keyboard: TextInputType.number, isRequired: true),
            _buildField('पॅन कार्ड क्रमांक *', _panController, 'ABCDE1234F', isRequired: true),
            _buildField('बँक खाते क्रमांक *', _bankAccController, 'Account Number', keyboard: TextInputType.number, isRequired: true),
            _buildField('IFSC कोड *', _ifscController, 'SBIN0001234', isRequired: true),

            // === ५. फोटो अपलोड ===
            _sectionTitle('५. फोटो अपलोड'),
            _buildUploadButton('दुकानाचा फोटो *', _shopPhoto, () => _pickImage('shop')),
            _buildUploadButton('आधार कार्ड फोटो *', _aadhaarPhoto, () => _pickImage('aadhaar')),
            _buildUploadButton('पॅन कार्ड फोटो *', _panPhoto, () => _pickImage('pan')),

            // === ६. शोध कीवर्ड ===
            _sectionTitle('६. शोध कीवर्ड'),
            _label('Keywords (स्वल्पविरामाने वेगळे करा)'),
            TextFormField(
              controller: _keywordsController,
              maxLines: 2,
              decoration: _inputDecoration('उदा. किराणा, तांदूळ, साखर, पुणे'),
            ),

            const SizedBox(height: 30),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _addSeller,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.successGreen,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'Seller जोडा (KYC सबमिट करा)',
                  style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // === Helpers ===

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
    );
  }

  Widget _buildField(String label, TextEditingController ctrl, String hint, {bool isRequired = false, TextInputType? keyboard, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label),
        TextFormField(
          controller: ctrl,
          keyboardType: keyboard,
          maxLines: maxLines,
          decoration: _inputDecoration(hint),
          validator: isRequired ? (v) => (v == null || v.trim().isEmpty) ? 'आवश्यक आहे' : null : null,
        ),
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _buildUploadButton(String label, File? file, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: file == null ? Colors.white : Colors.green.shade50,
            border: Border.all(color: file == null ? Colors.grey.shade300 : Colors.green),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(file == null ? Icons.upload_file : Icons.check_circle, color: file == null ? AppColors.primaryBlue : Colors.green),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  file == null ? label : 'फाईल निवडली ✓',
                  style: TextStyle(fontWeight: FontWeight.w600, color: file == null ? AppColors.primaryBlue : Colors.green),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: AppColors.lightGrey,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }
}
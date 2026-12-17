import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../constants/app_colors.dart';
import '../../services/seller_store_service.dart';

class SellerProfileDetailScreen extends StatefulWidget {
  const SellerProfileDetailScreen({super.key});

  @override
  State<SellerProfileDetailScreen> createState() => _SellerProfileDetailScreenState();
}

class _SellerProfileDetailScreenState extends State<SellerProfileDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  final SellerStoreService _storeService = SellerStoreService();
  bool _isLoadingProfile = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadExistingProfile();
  }

  Future<void> _loadExistingProfile() async {
    try {
      final profile = await _storeService.getMyProfile();
      if (!mounted || profile == null) return;

      _shopNameController.text = (profile['shopName'] ?? '').toString();
      _ownerNameController.text = (profile['ownerName'] ?? '').toString();
      _selectedCategory = _categories.contains(profile['category'])
          ? profile['category'] as String
          : _categories.first;
      _districtController.text = (profile['district'] ?? '').toString();
      _pincodeController.text = (profile['pincode'] ?? '').toString();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('जुनी प्रोफाइल लोड झाली नाही: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoadingProfile = false);
    }
  }

  // --- मूलभूत माहिती ---
  final _shopNameController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _mobileController = TextEditingController();
  String _selectedCategory = 'किराणा';
  String _selectedPlan = 'Free Plan';

  // --- पत्ता व लोकेशन ---
  final _addressController = TextEditingController();
  final _stateController = TextEditingController();
  final _districtController = TextEditingController();
  final _talukaController = TextEditingController();
  final _pincodeController = TextEditingController();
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
  File? _chequePhoto;

  // --- शोध कीवर्ड ---
  final _keywordsController = TextEditingController();

  final List<String> _categories = ['किराणा', 'भाजीपाला', 'मेडिकल', 'कपडे', 'खाद्यपदार्थ', 'इलेक्ट्रॉनिक्स'];
  final List<String> _plans = ['Free Plan', 'Plan 2 (₹499 / 5 months)', 'Plan 3 (₹999 / 1 year)', 'Plan 4 (₹1500 / 1 year)'];

  Future<void> _pickImage(String type) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (pickedFile != null) {
      setState(() {
        if (type == 'shop') _shopPhoto = File(pickedFile.path);
        if (type == 'aadhaar') _aadhaarPhoto = File(pickedFile.path);
        if (type == 'pan') _panPhoto = File(pickedFile.path);
        if (type == 'cheque') _chequePhoto = File(pickedFile.path);
      });
    }
  }

  void _getGpsLocation() {
    setState(() {
      _gpsLocation = '18.5204° N, 73.8567° E (हवेली, पुणे)';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ GPS लोकेशन मिळालं (Demo)')),
    );
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate() || _isLoadingProfile || _isSaving) return;

    setState(() => _isSaving = true);
    try {
      final sellerPublicId = await _storeService.savePublicProfile(
        shopName: _shopNameController.text,
        ownerName: _ownerNameController.text,
        category: _selectedCategory,
        district: _districtController.text,
        pincode: _pincodeController.text,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _selectedPlan == 'Free Plan'
                ? 'प्रोफाइल सेव्ह झाली. तुमचा Seller ID: $sellerPublicId'
                : 'प्रोफाइल सेव्ह झाली. Seller ID: $sellerPublicId. निवडलेल्या प्लॅनचे पेमेंट/अॅक्टिव्हेशन अजून जोडलेले नाही.',
          ),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('प्रोफाइल सेव्ह झाली नाही: $error'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  void dispose() {
    _shopNameController.dispose();
    _ownerNameController.dispose();
    _mobileController.dispose();
    _addressController.dispose();
    _stateController.dispose();
    _districtController.dispose();
    _talukaController.dispose();
    _pincodeController.dispose();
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
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text('प्रोफाइल एडिट करा', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: _isLoadingProfile
          ? const Center(child: CircularProgressIndicator())
          : Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ✅ दुकानाचा फोटो अपलोड (नवीन)
            Center(
              child: GestureDetector(
                onTap: () => _pickImage('shop'),
                child: Stack(
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primaryBlue, width: 2),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
                      ),
                      child: _shopPhoto != null
                          ? ClipOval(child: Image.file(_shopPhoto!, fit: BoxFit.cover))
                          : const Icon(Icons.storefront, size: 50, color: AppColors.primaryBlue),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(color: AppColors.primaryBlue, shape: BoxShape.circle),
                        child: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // === १. मूलभूत माहिती ===
            _sectionTitle('१. मूलभूत माहिती'),
            _buildField('दुकानाचे नाव *', _shopNameController, 'उदा. पाटील किराणा स्टोअर', isRequired: true),
            _buildField('मालकाचे नाव *', _ownerNameController, 'उदा. राजेश पाटील', isRequired: true),
            _buildField('मोबाईल नंबर (खाजगी)', _mobileController, '10 अंकी नंबर', keyboard: TextInputType.phone),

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
            if (_selectedPlan != 'Free Plan')
              Padding(
                padding: const EdgeInsets.only(top: 8, left: 4),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, size: 14, color: Colors.orange),
                    const SizedBox(width: 4),
                    Text('सेव्ह करताना पेमेंट विचारले जाईल.', style: TextStyle(fontSize: 12, color: Colors.orange.shade800, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),

            // === २. पत्ता व लोकेशन ===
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

            // === ३. KYC माहिती ===
            _sectionTitle('३. KYC माहिती'),
            const Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: Text(
                'KYC आणि बँक माहितीची सुरक्षित सेव्हिंग/अपलोड सुविधा अजून जोडलेली नाही. सध्या येथे खरी संवेदनशील माहिती भरू नका.',
                style: TextStyle(color: Colors.deepOrange, fontSize: 12),
              ),
            ),
            _buildField('आधार क्रमांक (खाजगी)', _aadhaarController, 'XXXX XXXX XXXX', keyboard: TextInputType.number),
            _buildField('पॅन कार्ड क्रमांक (खाजगी)', _panController, 'ABCDE1234F'),
            _buildField('बँक खाते क्रमांक (खाजगी)', _bankAccController, 'Account Number', keyboard: TextInputType.number),
            _buildField('IFSC कोड (खाजगी)', _ifscController, 'SBIN0001234'),

            // === ४. फोटो अपलोड ===
            _sectionTitle('४. KYC फोटो अपलोड'),
            _buildUploadButton('आधार कार्ड फोटो *', _aadhaarPhoto, () => _pickImage('aadhaar')),
            _buildUploadButton('पॅन कार्ड फोटो *', _panPhoto, () => _pickImage('pan')),
            _buildUploadButton('कॅन्सल चेक (Cancel Cheque) अपलोड करा', _chequePhoto, () => _pickImage('cheque')),

            // === ५. शोध कीवर्ड ===
            _sectionTitle('५. शोध कीवर्ड'),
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
                onPressed: _isSaving ? null : _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.successGreen,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                  'बदल सेव्ह करा',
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
      fillColor: AppColors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }
}
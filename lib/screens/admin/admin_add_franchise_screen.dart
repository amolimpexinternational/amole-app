import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../constants/app_colors.dart';

class AdminAddFranchiseScreen extends StatefulWidget {
  const AdminAddFranchiseScreen({super.key});

  @override
  State<AdminAddFranchiseScreen> createState() =>
      _AdminAddFranchiseScreenState();
}

class _AdminAddFranchiseScreenState extends State<AdminAddFranchiseScreen> {
  final _formKey = GlobalKey<FormState>();

  // Personal Info
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  String _gender = 'Male';
  String _dob = '';

  // Address
  final _addressController = TextEditingController();
  final _stateController = TextEditingController();
  final _districtController = TextEditingController();
  final _talukaController = TextEditingController();

  // KYC Documents
  final _aadhaarController = TextEditingController();
  File? _aadhaarFile;
  final _panController = TextEditingController();
  File? _panFile;

  // Bank Details
  final _bankNameController = TextEditingController();
  final _accNoController = TextEditingController();
  final _ifscController = TextEditingController();
  File? _chequeFile;

  // Working Area (Pincodes - Max 5)
  final List<TextEditingController> _pincodeControllers =
      List.generate(5, (_) => TextEditingController());

  // Infrastructure
  bool _hasVehicle = false;
  bool _hasOffice = false;
  bool _hasGodown = false;

  String? _selectedChannelPartner;

  // Demo Channel Partners
  final List<Map<String, String>> _channelPartners = [
    {'id': 'CP-001', 'name': 'अमोल देशमुख', 'mobile': '9876543210'},
    {'id': 'CP-002', 'name': 'संजय पाटील', 'mobile': '9876543211'},
    {'id': 'CP-003', 'name': 'राजेश शिंदे', 'mobile': '9876543212'},
  ];

  Future<void> _pickImage(String type) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (pickedFile != null) {
      setState(() {
        if (type == 'aadhaar') _aadhaarFile = File(pickedFile.path);
        if (type == 'pan') _panFile = File(pickedFile.path);
        if (type == 'cheque') _chequeFile = File(pickedFile.path);
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dob = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _addFranchise() {
    if (!_formKey.currentState!.validate()) return;

    // पिनकोड व्हॅलिडेशन (किमान १ पिनकोड असणे आवश्यक)
    bool hasPincode = _pincodeControllers.any((c) => c.text.trim().isNotEmpty);
    if (!hasPincode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('कृपया किमान एक पिनकोड टाका'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // TODO: Stage 3 - Save to Supabase (along with image uploads to R2)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ नवीन Franchise KYC सह जोडली गेली! (Demo)'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _addressController.dispose();
    _stateController.dispose();
    _districtController.dispose();
    _talukaController.dispose();
    _aadhaarController.dispose();
    _panController.dispose();
    _bankNameController.dispose();
    _accNoController.dispose();
    _ifscController.dispose();
    for (var c in _pincodeControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('नवीन Franchise जोडा (KYC)'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // === १. वैयक्तिक माहिती ===
            _sectionTitle('१. वैयक्तिक माहिती'),
            _buildField('Franchise नाव', _nameController, 'उदा. राजेश पाटील', isRequired: true),
            _buildField('मोबाईल नंबर', _mobileController, '10 अंकी नंबर', keyboard: TextInputType.phone, isRequired: true),
            
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('Gender'),
                      DropdownButtonFormField<String>(
                        initialValue: _gender,
                        decoration: _inputDecoration(''),
                        items: ['Male', 'Female'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                        onChanged: (v) => setState(() => _gender = v!),
                      ),
                      const SizedBox(height: 14),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('जन्मतारीख'),
                      GestureDetector(
                        onTap: () => _selectDate(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                          decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: BorderRadius.circular(10)),
                          child: Text(_dob.isEmpty ? 'तारीख निवडा' : _dob, style: TextStyle(color: _dob.isEmpty ? AppColors.textLight : Colors.black)),
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],
                  ),
                ),
              ],
            ),

            // === २. पत्ता ===
            _sectionTitle('२. पत्ता'),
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
              ],
            ),

            // === ३. KYC डॉक्युमेंट्स ===
            _sectionTitle('३. KYC डॉक्युमेंट्स'),
            _buildField('आधार क्रमांक', _aadhaarController, 'XXXX XXXX XXXX', keyboard: TextInputType.number, isRequired: true),
            _buildUploadButton('आधार कार्ड फोटो अपलोड करा', _aadhaarFile, () => _pickImage('aadhaar')),
            
            _buildField('पॅन कार्ड क्रमांक', _panController, 'ABCDE1234F', isRequired: true),
            _buildUploadButton('पॅन कार्ड फोटो अपलोड करा', _panFile, () => _pickImage('pan')),

            // === ४. बँक डिटेल्स ===
            _sectionTitle('४. बँक डिटेल्स'),
            _buildField('बँकेचे नाव', _bankNameController, 'उदा. SBI', isRequired: true),
            _buildField('खाते क्रमांक', _accNoController, 'Account Number', keyboard: TextInputType.number, isRequired: true),
            _buildField('IFSC कोड', _ifscController, 'SBIN0001234', isRequired: true),
            _buildUploadButton('रद्द केलेला धनादेश (Cancel Cheque) अपलोड करा', _chequeFile, () => _pickImage('cheque')),

            // === ५. काम करण्याचे क्षेत्र (पिनकोड) ===
            _sectionTitle('५. काम करण्याचे क्षेत्र (कमाल ५ पिनकोड)'),
            const Text('तुम्ही ज्या पिनकोडमध्ये काम करू इच्छिता ते टाका:', style: TextStyle(fontSize: 12, color: AppColors.textLight)),
            const SizedBox(height: 8),
            ..._pincodeControllers.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: TextFormField(
                  controller: entry.value,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  decoration: _inputDecoration('पिनकोड ${entry.key + 1}').copyWith(counterText: ''),
                ),
              );
            }),

            // === ६. इन्फ्रास्ट्रक्चर ===
            _sectionTitle('६. सुविधा उपलब्धता'),
            _buildSwitch('वाहन उपलब्ध आहे का? (Delivery Vehicle)', _hasVehicle, (v) => setState(() => _hasVehicle = v)),
            _buildSwitch('ऑफिस स्पेस उपलब्ध आहे का? (Office Space)', _hasOffice, (v) => setState(() => _hasOffice = v)),
            _buildSwitch('गोदाम उपलब्ध आहे का? (Godown Space)', _hasGodown, (v) => setState(() => _hasGodown = v)),

            // === ७. चॅनल पार्टनर ===
            _sectionTitle('७. चॅनल पार्टनर'),
            _label('संबंधित Channel Partner'),
            DropdownButtonFormField<String>(
              initialValue: _selectedChannelPartner,
              isExpanded: true,
              decoration: _inputDecoration('Channel Partner निवडा'),
              items: _channelPartners.map((cp) => DropdownMenuItem<String>(
                value: cp['id'],
                child: Text('${cp['name']} (${cp['id']})', overflow: TextOverflow.ellipsis),
              )).toList(),
              validator: (value) => value == null ? 'Channel Partner निवडा' : null,
              onChanged: (value) => setState(() => _selectedChannelPartner = value),
            ),

            const SizedBox(height: 30),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _addFranchise,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.successGreen,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'Franchise जोडा (KYC सबमिट करा)',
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
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
      ),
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
        _label(label + (isRequired ? ' *' : '')),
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

  Widget _buildSwitch(String label, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: BorderRadius.circular(10)),
      child: SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(label, style: const TextStyle(fontSize: 14)),
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.successGreen,
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: AppColors.lightGrey,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }
}
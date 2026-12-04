import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../constants/app_colors.dart';
import 'admin_edit_profile_screen.dart';
import '../channel_partner/channel_partner_home_screen.dart';

class AdminChannelPartnersScreen extends StatefulWidget {
  const AdminChannelPartnersScreen({super.key});

  @override
  State<AdminChannelPartnersScreen> createState() => _AdminChannelPartnersScreenState();
}

class _AdminChannelPartnersScreenState extends State<AdminChannelPartnersScreen> {
  final List<Map<String, dynamic>> _channelPartners = [
    {
      'name': 'राजेश कुलकर्णी',
      'district': 'पुणे जिल्हा',
      'id': 'CP-PUN-2024-001',
      'mobile': '+91 98765 43210',
      'email': 'rajesh@amole.in',
      'joinDate': 'जानेवारी 2024',
      'kyc': 'Verified',
      'franchise': '8',
      'sellers': '142',
      'buyers': '3,250',
      'revenue': '₹38,400',
      'active': true,
    },
  ];

  void _toggleCp(int index, bool value) {
    setState(() {
      _channelPartners[index]['active'] = value;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          value
              ? '${_channelPartners[index]["name"]} — Profile ON ✅'
              : '${_channelPartners[index]["name"]} — Profile OFF',
        ),
        backgroundColor: value ? Colors.green : Colors.orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          'Channel Partners (${_channelPartners.length})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: _channelPartners.isEmpty
          ? _emptyState(
              icon: Icons.hub_outlined,
              title: 'अजून कोणताही Channel Partner नाही',
              subtitle: '"+" बटण दाबून पहिला Channel Partner जोडा',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _channelPartners.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) => _cpCard(context, _channelPartners[index], index),
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryBlue,
        onPressed: () => _showAddCpSheet(context),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('नवीन CP', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _cpCard(BuildContext context, Map<String, dynamic> cp, int index) {
    final isActive = cp['active'] as bool;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isActive ? Colors.green.shade200 : Colors.grey.shade300),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AdminEditProfileScreen(
                  name: cp['name'] as String? ?? '',
                  roleLabel: 'Channel Partner',
                  idCode: cp['id'] as String? ?? '',
                  avatarIcon: Icons.hub_outlined,
                  avatarColor: Colors.indigo,
                  stats: [
                    MapEntry('Franchise', cp['franchise'] as String? ?? '0'),
                    MapEntry('Sellers', cp['sellers'] as String? ?? '0'),
                    MapEntry('Buyers', cp['buyers'] as String? ?? '0'),
                  ],
                  fields: [
                    ProfileField(label: 'मोबाईल', icon: Icons.phone_outlined, value: cp['mobile'] as String? ?? ''),
                    ProfileField(label: 'Email', icon: Icons.email_outlined, value: cp['email'] as String? ?? ''),
                    ProfileField(label: 'जिल्हा', icon: Icons.location_on_outlined, value: cp['district'] as String? ?? ''),
                    ProfileField(label: 'Join Date', icon: Icons.calendar_today_outlined, value: cp['joinDate'] as String? ?? ''),
                    ProfileField(label: 'KYC Status', icon: Icons.verified_outlined, value: cp['kyc'] as String? ?? ''),
                  ],
                  dashboardScreen: const ChannelPartnerHomeScreen(),
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: isActive ? Colors.indigo.shade50 : Colors.grey.shade200,
                    child: Icon(Icons.hub_outlined, color: isActive ? Colors.indigo : Colors.grey),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(cp['name'] as String? ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: isActive ? Colors.green.shade50 : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                isActive ? 'Active' : 'Inactive',
                                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isActive ? Colors.green.shade700 : Colors.grey.shade700),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(cp['district'] as String? ?? '', style: const TextStyle(color: AppColors.textLight, fontSize: 12)),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.grey.shade400),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.power_settings_new, size: 14, color: isActive ? Colors.green : Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      isActive ? 'Profile ON' : 'Profile OFF',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isActive ? Colors.green.shade700 : Colors.grey.shade700),
                    ),
                  ],
                ),
                Switch(
                  value: isActive,
                  onChanged: (v) => _toggleCp(index, v),
                  activeThumbColor: Colors.green.shade600,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState({required IconData icon, required String title, required String subtitle}) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(fontSize: 13, color: AppColors.textLight)),
        ],
      ),
    );
  }

  // ✅ नवीन: संपूर्ण KYC सह CP जोडण्याचा Bottom Sheet
  void _showAddCpSheet(BuildContext context) {
    final nameController = TextEditingController();
    final mobileController = TextEditingController();
    final stateController = TextEditingController(text: 'महाराष्ट्र');
    final districtController = TextEditingController();
    final talukaController = TextEditingController();
    final pincodeController = TextEditingController();
    final aadhaarController = TextEditingController();
    final panController = TextEditingController();
    final bankNameController = TextEditingController();
    final bankAccController = TextEditingController();
    final ifscController = TextEditingController();
    File? aadhaarPhoto, panPhoto, chequePhoto;
    String gender = 'Male';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom + 20, left: 20, right: 20, top: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('नवीन CP जोडा (Full KYC)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                  ],
                ),
                const SizedBox(height: 10),

                // === १. वैयक्तिक माहिती ===
                const Text('१. वैयक्तिक माहिती', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                _label('पूर्ण नाव *'),
                TextField(controller: nameController, decoration: _inputDeco('उदा. राजेश कुलकर्णी')),
                _label('मोबाईल *'),
                TextField(controller: mobileController, keyboardType: TextInputType.phone, maxLength: 10, decoration: _inputDeco('10 अंकी').copyWith(counterText: '')),
                
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('Gender'),
                          DropdownButtonFormField<String>(
                            initialValue: gender,
                            decoration: _inputDeco(''),
                            items: ['Male', 'Female'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                            onChanged: (v) => setSheetState(() => gender = v!),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // === २. पत्ता ===
                const SizedBox(height: 16),
                const Text('२. पत्ता', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                _label('राज्य *'),
                TextField(controller: stateController, decoration: _inputDeco('उदा. महाराष्ट्र')),
                _label('जिल्हा (कोणत्या जिल्ह्यात काम करायचे) *'),
                TextField(controller: districtController, decoration: _inputDeco('उदा. पुणे')),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('तालुका'),
                          TextField(controller: talukaController, decoration: _inputDeco('उदा. हवेली')),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('पिनकोड'),
                          TextField(controller: pincodeController, keyboardType: TextInputType.number, maxLength: 6, decoration: _inputDeco('411028').copyWith(counterText: '')),
                        ],
                      ),
                    ),
                  ],
                ),

                // === ३. KYC माहिती ===
                const SizedBox(height: 16),
                const Text('३. KYC माहिती', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                _label('आधार क्रमांक *'),
                TextField(controller: aadhaarController, keyboardType: TextInputType.number, maxLength: 12, decoration: _inputDeco('XXXX XXXX XXXX').copyWith(counterText: '')),
                _uploadBtn('आधार कार्ड फोटो', aadhaarPhoto, () async {
                  final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 60);
                  if (img != null) setSheetState(() => aadhaarPhoto = File(img.path));
                }),
                
                _label('पॅन क्रमांक *'),
                TextField(controller: panController, maxLength: 10, decoration: _inputDeco('ABCDE1234F').copyWith(counterText: '')),
                _uploadBtn('पॅन कार्ड फोटो', panPhoto, () async {
                  final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 60);
                  if (img != null) setSheetState(() => panPhoto = File(img.path));
                }),

                // === ४. बँक माहिती ===
                const SizedBox(height: 16),
                const Text('४. बँक माहिती', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                _label('बँकेचे नाव *'),
                TextField(controller: bankNameController, decoration: _inputDeco('उदा. SBI')),
                _label('खाते क्रमांक *'),
                TextField(controller: bankAccController, keyboardType: TextInputType.number, decoration: _inputDeco('Account No')),
                _label('IFSC कोड *'),
                TextField(controller: ifscController, maxLength: 11, decoration: _inputDeco('SBIN0001234').copyWith(counterText: '')),
                _uploadBtn('रद्द केलेला धनादेश (Cancel Cheque)', chequePhoto, () async {
                  final img = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 60);
                  if (img != null) setSheetState(() => chequePhoto = File(img.path));
                }),

                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (nameController.text.trim().isEmpty ||
                          mobileController.text.trim().isEmpty ||
                          districtController.text.trim().isEmpty ||
                          aadhaarController.text.trim().isEmpty ||
                          panController.text.trim().isEmpty ||
                          bankAccController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('कृपया सर्व * फील्ड्स भरा'), backgroundColor: Colors.red),
                        );
                        return;
                      }
                      if (aadhaarPhoto == null || panPhoto == null || chequePhoto == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('कृपया सर्व फोटो अपलोड करा'), backgroundColor: Colors.red),
                        );
                        return;
                      }

                      setState(() {
                        _channelPartners.insert(0, {
                          'name': nameController.text.trim(),
                          'district': '${districtController.text.trim()} जिल्हा',
                          'id': 'CP-NEW-${DateTime.now().millisecondsSinceEpoch}',
                          'mobile': mobileController.text.trim(),
                          'email': '',
                          'joinDate': 'आज',
                          'kyc': 'Pending',
                          'franchise': '0',
                          'sellers': '0',
                          'buyers': '0',
                          'revenue': '₹0',
                          'active': true,
                        });
                      });
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('✅ नवीन Channel Partner (KYC) जोडला!'), backgroundColor: Colors.green),
                      );
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.successGreen, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    child: const Text('CP जोडा (KYC सबमिट करा)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // === Helpers ===
  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(top: 10, bottom: 4),
    child: Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
  );

  InputDecoration _inputDeco(String hint) => InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: AppColors.lightGrey,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
  );

  Widget _uploadBtn(String label, File? file, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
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
              Expanded(child: Text(file == null ? '$label अपलोड करा' : 'फाईल निवडली ✓', style: TextStyle(fontWeight: FontWeight.w600, color: file == null ? AppColors.primaryBlue : Colors.green))),
            ],
          ),
        ),
      ),
    );
  }
}

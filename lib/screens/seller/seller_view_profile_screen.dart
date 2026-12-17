import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/auth_service.dart';
import '../../services/seller_store_service.dart';
import '../common/mobile_number_screen.dart';
import '../../constants/app_colors.dart';
import 'seller_profile_detail_screen.dart';

class SellerViewProfileScreen extends StatefulWidget {
  const SellerViewProfileScreen({super.key});

  @override
  State<SellerViewProfileScreen> createState() => _SellerViewProfileScreenState();
}

class _SellerViewProfileScreenState extends State<SellerViewProfileScreen> {
  final SellerStoreService _storeService = SellerStoreService();
  late Future<Map<String, dynamic>?> _profileFuture;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() {
    _profileFuture = _storeService.getMyProfile();
  }

  String get _storeProfileLink =>
      'https://amole.in/store/${FirebaseAuth.instance.currentUser!.uid}';

  Future<void> _shareStoreProfile() async {
    final link = _storeProfileLink;
    await SharePlus.instance.share(
      ShareParams(
        title: 'Amole Store Profile',
        text: 'माझे Amole Store Profile पाहा:\n$link',
      ),
    );
  }

  Future<void> _copyStoreProfileLink() async {
    await Clipboard.setData(ClipboardData(text: _storeProfileLink));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Store Profile Link कॉपी झाली.')),
    );
  }

  Widget _buildShareProfileSection() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('माझे Store Profile शेअर करा', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
          const SizedBox(height: 8),
          const Text('ही लिंक ग्राहकांना पाठवा. Profile पाहण्यासाठी Login आवश्यक नाही; Order करण्यासाठी Login आवश्यक असेल.'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: OutlinedButton.icon(onPressed: _copyStoreProfileLink, icon: const Icon(Icons.copy), label: const Text('Link कॉपी'))),
              const SizedBox(width: 10),
              Expanded(child: ElevatedButton.icon(onPressed: _shareStoreProfile, icon: const Icon(Icons.share, color: Colors.white), label: const Text('Share', style: TextStyle(color: Colors.white)), style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue))),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _openEditProfile() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SellerProfileDetailScreen()),
    );
    if (mounted) {
      setState(_loadProfile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('माझं प्रोफाइल', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'प्रोफाइल एडिट करा',
            onPressed: _openEditProfile,
          ),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: _profileFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'प्रोफाइल लोड करता आले नाही. कृपया इंटरनेट तपासून पुन्हा प्रयत्न करा.\n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final profile = snapshot.data;
          if (profile == null) {
            return _buildProfileNotSaved();
          }

          return _buildProfileContent(profile);
        },
      ),
    );
  }

  Widget _buildProfileNotSaved() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 40),
        const Icon(Icons.storefront_outlined, size: 72, color: AppColors.primaryBlue),
        const SizedBox(height: 16),
        const Text(
          'तुमची Store Profile अजून सेव्ह झालेली नाही.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'प्रोफाइल एडिट करा या पर्यायातून माहिती भरल्यानंतर ती येथे दिसेल.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: _openEditProfile,
          icon: const Icon(Icons.edit, color: Colors.white),
          label: const Text('प्रोफाइल एडिट करा', style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue),
        ),
        const SizedBox(height: 24),
        _buildLogoutButton(),
      ],
    );
  }

  Widget _buildProfileContent(Map<String, dynamic> profile) {
    final shopName = _profileText(profile, 'shopName', 'दुकानाचे नाव दिलेले नाही');
    final ownerName = _profileText(profile, 'ownerName', 'मालकाचे नाव दिलेले नाही');
    final category = _profileText(profile, 'category', 'वर्ग दिलेला नाही');
    final city = _profileText(profile, 'city', '');
    final district = _profileText(profile, 'district', '');
    final pincode = _profileText(profile, 'pincode', '');
    final description = _profileText(profile, 'description', '');

    final location = [city, district, pincode]
        .where((value) => value.isNotEmpty)
        .join(', ');

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildShareProfileSection(),
        Center(
          child: Column(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primaryBlue, width: 2),
                ),
                child: const Icon(Icons.storefront, size: 50, color: AppColors.primaryBlue),
              ),
              const SizedBox(height: 12),
              Text(
                shopName,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
              Text(
                category,
                style: const TextStyle(fontSize: 14, color: AppColors.textLight),
              ),
              if (description.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(description, textAlign: TextAlign.center),
              ],
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildSectionCard('मूलभूत माहिती', [
          _buildInfoRow(Icons.person, 'मालकाचे नाव', ownerName),
          if (location.isNotEmpty)
            _buildInfoRow(Icons.location_on, 'शहर / जिल्हा / पिनकोड', location),
          _buildInfoRow(Icons.verified_user_outlined, 'KYC स्थिती', 'स्वतंत्र पडताळणी आवश्यक'),
        ]),
        _buildSectionCard('हिशोब आणि वॉलेट', [
          const ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.currency_rupee, color: Colors.white, size: 18),
            ),
            title: Text('माझी कमाई (Revenue)', style: TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('Wallet माहिती जोडणी प्रलंबित'),
          ),
        ]),
        _buildSectionCard('माझे संपर्क', [
          _buildInfoRow(Icons.business, 'माझी फ्रँचायझी', 'माहिती उपलब्ध नाही'),
          _buildInfoRow(Icons.hub, 'माझा चॅनल पार्टनर', 'माहिती उपलब्ध नाही'),
          _buildInfoRow(Icons.support_agent, 'Amole कंपनी हेल्पलाइन', 'माहिती लवकरच उपलब्ध होईल', color: AppColors.primaryBlue),
        ]),
        _buildSectionCard('ॲप सेटिंग्ज', [
          ListTile(
            leading: const Icon(Icons.language, color: Colors.indigo),
            title: const Text('भाषा बदला (Language)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.notifications_active_outlined, color: Colors.orange),
            title: const Text('नोटिफिकेशन सेटिंग्ज'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.security, color: Colors.red),
            title: const Text('प्रायव्हसी आणि सुरक्षा'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ]),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: _openEditProfile,
            icon: const Icon(Icons.edit, color: Colors.white),
            label: const Text('प्रोफाइल एडिट करा', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        const SizedBox(height: 20),
        _buildLogoutButton(),
        const SizedBox(height: 30),
      ],
    );
  }

  String _profileText(Map<String, dynamic> profile, String key, String fallback) {
    final value = profile[key];
    if (value == null || value.toString().trim().isEmpty) return fallback;
    return value.toString().trim();
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: () async {
          await AuthService().signOut();

          if (context.mounted) {
            Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const MobileNumberScreen()),
              (route) => false,
            );
          }
        },
        icon: const Icon(Icons.logout, color: Colors.white),
        label: const Text('लॉगआउट करा (Logout)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, {Color? color}) {
    return ListTile(
      dense: true,
      leading: Icon(icon, size: 20, color: color ?? AppColors.textLight),
      title: Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textLight)),
      subtitle: Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: color ?? AppColors.textDark)),
    );
  }
}

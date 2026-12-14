import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // ✅ Logout साठी
import 'package:shared_preferences/shared_preferences.dart'; // ✅ Logout साठी
import '../../constants/app_colors.dart';
import 'seller_profile_detail_screen.dart'; 
import '../common/splash_screen.dart'; // ✅ Logout नंतर पाठवण्यासाठी

class SellerViewProfileScreen extends StatefulWidget {
  const SellerViewProfileScreen({super.key});

  @override
  State<SellerViewProfileScreen> createState() => _SellerViewProfileScreenState();
}

class _SellerViewProfileScreenState extends State<SellerViewProfileScreen> {
  final String _shopName = 'AMOLE Farmer Store';
  final String _ownerName = 'राजेश पाटील';
  final String _mobile = '9876543210';
  final String _category = 'किराणा';
  final String _address = 'गल्ली नं. ४, हडपसर, पुणे - 411028';
  final String _franchiseName = 'हडपसर फ्रँचाइजी (पुणे)';
  final String _cpName = 'राजेश कुलकर्णी (पुणे CP)';
  final String _plan = 'Free Plan';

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
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const SellerProfileDetailScreen()));
              setState(() {});
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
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
                Text(_shopName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                Text('$_category • $_plan', style: const TextStyle(fontSize: 14, color: AppColors.textLight)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          _buildSectionCard('मूलभूत माहिती', [
            _buildInfoRow(Icons.person, 'मालकाचे नाव', _ownerName),
            _buildInfoRow(Icons.phone, 'मोबाईल', _mobile),
            _buildInfoRow(Icons.location_on, 'पत्ता', _address),
            _buildInfoRow(Icons.verified, 'KYC स्थिती', 'Verified (Green Tick)', color: Colors.green),
          ]),

          _buildSectionCard('हिशोब आणि वॉलेट', [
            ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.currency_rupee, color: Colors.white, size: 18)),
              title: const Text('माझी कमाई (Revenue)', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('₹18,450 उपलब्ध'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Accounting स्क्रीन लवकरच...')));
              },
            ),
          ]),

          _buildSectionCard('माझे संपर्क', [
            _buildInfoRow(Icons.business, 'माझी फ्रँचायझी', _franchiseName),
            _buildInfoRow(Icons.hub, 'माझा चॅनल पार्टनर', _cpName),
            _buildInfoRow(Icons.support_agent, 'Amole कंपनी हेल्पलाइन', '+91 1800 123 4567', color: AppColors.primaryBlue),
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
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SellerProfileDetailScreen()));
              },
              icon: const Icon(Icons.edit, color: Colors.white),
              label: const Text('प्रोफाइल एडिट करा', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            ),
          ),

          // ✅ Logout बटन
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('selected_role');
                await prefs.remove('phone_number');

                if (context.mounted) {
                  Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const SplashScreen()),
                    (route) => false,
                  );
                }
              },
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text('लॉगआउट करा (Logout)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSectionCard(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 6)]),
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
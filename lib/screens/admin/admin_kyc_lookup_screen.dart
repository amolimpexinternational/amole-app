import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class AdminKycLookupScreen extends StatefulWidget {
  const AdminKycLookupScreen({super.key});

  @override
  State<AdminKycLookupScreen> createState() => _AdminKycLookupScreenState();
}

class _AdminKycLookupScreenState extends State<AdminKycLookupScreen> {
  final _searchController = TextEditingController();
  bool _isLoading = false;
  Map<String, dynamic>? _userData;
  String? _error;
  String? _matchedBy;

  // Stage 2: Demo Database
  final List<Map<String, dynamic>> _demoDatabase = [
    {
      'mobile': '9876543210',
      'name': 'राजेश पाटील',
      'role': 'Seller',
      'status': 'Active',
      'joined': '12 Jul 2026',
      'franchise': 'हडपसर फ्रँचाइजी',
      'cp': 'राजेश कुलकर्णी (पुणे CP)',
      'aadhaar': '1234 5678 9012',
      'pan': 'ABCDE1234F',
      'bank': 'SBI - 123456789012',
      'address': 'गल्ली नं. ४, हडपसर, पुणे - 411028',
      'vehicle': 'MH12 AB 1234',
    },
    {
      'mobile': '9876543211',
      'name': 'सुनील ड्रायव्हर',
      'role': 'Rider / Delivery Boy',
      'status': 'Active',
      'joined': '15 Aug 2026',
      'franchise': 'कोथरूड फ्रँचाइजी',
      'cp': 'संजय पाटील (मुंबई CP)',
      'aadhaar': '9876 5432 1098',
      'pan': 'XYZAB5678C',
      'bank': 'HDFC - 987654321012',
      'address': 'साई नगर, कोथरूड, पुणे - 411038',
      'vehicle': 'Bike - MH12 XY 9876',
    },
    {
      'mobile': '9876543212',
      'name': 'अनिता जोशी',
      'role': 'Buyer',
      'status': 'Active',
      'joined': '01 Sep 2026',
      'franchise': '-',
      'cp': '-',
      'aadhaar': '-',
      'pan': '-',
      'bank': '-',
      'address': 'शिवाजी नगर, पुणे - 411005',
      'vehicle': '-',
    },
    {
      'mobile': '9876543213',
      'name': 'प्रिया देशमुख',
      'role': 'Promoter',
      'status': 'Active',
      'joined': '20 Jul 2026',
      'franchise': 'हडपसर फ्रँचाइजी',
      'cp': 'राजेश कुलकर्णी (पुणे CP)',
      'aadhaar': '5555 6666 7777',
      'pan': 'PQRST1111K',
      'bank': 'ICICI - 555566667777',
      'address': 'हडपसर, पुणे - 411028',
      'vehicle': '-',
    },
  ];

  String _detectSearchType(String q) {
    final clean = q.replaceAll(' ', '').replaceAll('-', '');
    final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');

    if (RegExp(r'^\d{10}$').hasMatch(clean)) return 'मोबाईल';
    if (RegExp(r'^\d{12}$').hasMatch(clean)) return 'आधार';
    if (panRegex.hasMatch(clean.toUpperCase())) return 'PAN';
    return 'नाव';
  }

  void _searchUser() {
    FocusScope.of(context).unfocus();
    final query = _searchController.text.trim();

    if (query.isEmpty) {
      setState(() {
        _error = 'कृपया शोधण्यासाठी मोबाईल / आधार / PAN / नाव टाका';
        _userData = null;
        _matchedBy = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _userData = null;
      _matchedBy = null;
    });

    final searchType = _detectSearchType(query);
    final clean = query.replaceAll(' ', '').replaceAll('-', '').toLowerCase();

    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      Map<String, dynamic>? found;
      String? matchField;

      for (final u in _demoDatabase) {
        final mobile = (u['mobile'] as String).replaceAll(' ', '');
        final aadhaar = (u['aadhaar'] as String).replaceAll(' ', '');
        final pan = (u['pan'] as String).replaceAll(' ', '').toLowerCase();
        final name = (u['name'] as String).toLowerCase();

        if (searchType == 'मोबाईल' && mobile == clean) {
          found = u;
          matchField = 'मोबाईल';
          break;
        }
        if (searchType == 'आधार' && aadhaar == clean) {
          found = u;
          matchField = 'आधार';
          break;
        }
        if (searchType == 'PAN' && pan == clean) {
          found = u;
          matchField = 'PAN';
          break;
        }
        if (searchType == 'नाव' && name.contains(clean)) {
          found = u;
          matchField = 'नाव';
          break;
        }
      }

      setState(() {
        _isLoading = false;
        if (found != null) {
          _userData = found;
          _matchedBy = matchField;
        } else {
          _error = 'शोध सापडला नाही. $searchType ने ($query) कोणतीही नोंद नाही.';
        }
      });
    });
  }

  void _toggleStatus() {
    if (_userData == null) return;
    setState(() {
      _userData!['status'] = _userData!['status'] == 'Active' ? 'Inactive' : 'Active';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status बदलला: ${_userData!['status']}'),
        backgroundColor: _userData!['status'] == 'Active' ? Colors.green : Colors.orange,
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text('KYC Lookup', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search Bar
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 6)],
              ),
              child: Column(
                children: [
                  const Text(
                    'मोबाईल / आधार / PAN / नाव — कोणत्याही माध्यमातून शोधा',
                    style: TextStyle(fontSize: 12, color: AppColors.textLight),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          keyboardType: TextInputType.text,
                          textCapitalization: TextCapitalization.characters,
                          decoration: InputDecoration(
                            hintText: 'मोबाईल (10) / आधार (12) / PAN / नाव',
                            prefixIcon: const Icon(Icons.search, color: AppColors.primaryBlue),
                            filled: true,
                            fillColor: AppColors.lightGrey,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                          ),
                          onSubmitted: (_) => _searchUser(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _searchUser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryBlue,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: _isLoading
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : const Text('शोधा', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Demo: 9876543210 | आधार: 1234 5678 9012 | PAN: ABCDE1234F | नाव: राजेश',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),

            // Error Message
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(_error!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
              ),

            // Result
            if (_userData != null) ...[
              const SizedBox(height: 20),
              if (_matchedBy != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('$_matchedBy ने सापडलं: ${_searchController.text}',
                      style: const TextStyle(fontSize: 12, color: AppColors.successGreen, fontWeight: FontWeight.bold)),
                ),
              _buildProfileCard(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    final data = _userData!;
    final isActive = data['status'] == 'Active';
    final roleColor = (data['role'] as String).contains('Seller')
        ? Colors.teal
        : (data['role'] as String).contains('Rider')
            ? Colors.orange
            : (data['role'] as String).contains('Promoter')
                ? Colors.amber.shade700
                : Colors.purple;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isActive ? Colors.green.shade200 : Colors.red.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: roleColor.withValues(alpha: 0.08),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: roleColor.withValues(alpha: 0.2),
                  child: Text(data['name'][0], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: roleColor)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(data['role'], style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: roleColor)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(data['status'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),

          // Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _infoRow(Icons.phone, 'मोबाईल', data['mobile']),
                _infoRow(Icons.calendar_today, 'सामील तारीख', data['joined']),
                if (data['franchise'] != '-') _infoRow(Icons.storefront, 'Franchise', data['franchise']),
                if (data['cp'] != '-') _infoRow(Icons.hub, 'Channel Partner', data['cp']),

                const Divider(height: 24),
                const Text('KYC डॉक्युमेंट्स', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                const SizedBox(height: 8),
                _infoRow(Icons.badge, 'आधार क्रमांक', data['aadhaar']),
                _infoRow(Icons.credit_card, 'पॅन कार्ड', data['pan']),
                _infoRow(Icons.account_balance, 'बँक डिटेल्स', data['bank']),
                _infoRow(Icons.home, 'पत्ता', data['address']),
                if (data['vehicle'] != '-') _infoRow(Icons.directions_car, 'वाहन', data['vehicle']),

                const Divider(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Profile Status (ON/OFF)', style: TextStyle(fontWeight: FontWeight.bold)),
                    Switch(
                      value: isActive,
                      onChanged: (v) => _toggleStatus(),
                      activeThumbColor: Colors.green,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('संपूर्ण प्रोफाइल बघण्यासाठी Edit वर क्लिक करा (Stage 3)')));
                    },
                    icon: const Icon(Icons.edit, color: AppColors.primaryBlue),
                    label: const Text('KYC Edit करा', style: TextStyle(color: AppColors.primaryBlue)),
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.primaryBlue)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.textLight),
          const SizedBox(width: 10),
          SizedBox(width: 110, child: Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textLight))),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}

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

  String _selectedSearchType = 'Mobile Number';

  final List<String> _searchTypes = [
    'Mobile Number',
    'PAN Card',
    'Aadhaar Card',
    'Name',
  ];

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

  String get _searchHint {
    switch (_selectedSearchType) {
      case 'Mobile Number':
        return '10 अंकी Mobile Number टाका';
      case 'PAN Card':
        return 'उदा. ABCDE1234F';
      case 'Aadhaar Card':
        return '12 अंकी Aadhaar Number टाका';
      case 'Name':
        return 'व्यक्तीचे पूर्ण किंवा अर्धे नाव टाका';
      default:
        return 'शोधण्यासाठी माहिती टाका';
    }
  }

  TextInputType get _keyboardType {
    if (_selectedSearchType == 'Mobile Number' ||
        _selectedSearchType == 'Aadhaar Card') {
      return TextInputType.number;
    }
    return TextInputType.text;
  }

  int? get _maxLength {
    if (_selectedSearchType == 'Mobile Number') return 10;
    if (_selectedSearchType == 'Aadhaar Card') return 12;
    if (_selectedSearchType == 'PAN Card') return 10;
    return null;
  }

  void _changeSearchType(String? value) {
    if (value == null) return;

    setState(() {
      _selectedSearchType = value;
      _searchController.clear();
      _userData = null;
      _error = null;
      _matchedBy = null;
    });
  }

  void _searchUser() {
    FocusScope.of(context).unfocus();

    final query = _searchController.text.trim();

    if (query.isEmpty) {
      setState(() {
        _error = 'कृपया शोधण्यासाठी माहिती टाका.';
        _userData = null;
        _matchedBy = null;
      });
      return;
    }

    final clean = query
        .replaceAll(' ', '')
        .replaceAll('-', '')
        .toUpperCase();

    if (_selectedSearchType == 'Mobile Number' &&
        !RegExp(r'^\d{10}$').hasMatch(clean)) {
      setState(() {
        _error = 'कृपया योग्य 10 अंकी Mobile Number टाका.';
        _userData = null;
      });
      return;
    }

    if (_selectedSearchType == 'Aadhaar Card' &&
        !RegExp(r'^\d{12}$').hasMatch(clean)) {
      setState(() {
        _error = 'कृपया योग्य 12 अंकी Aadhaar Number टाका.';
        _userData = null;
      });
      return;
    }

    if (_selectedSearchType == 'PAN Card' &&
        !RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(clean)) {
      setState(() {
        _error = 'कृपया योग्य PAN Number टाका. उदा. ABCDE1234F';
        _userData = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _userData = null;
      _matchedBy = null;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      Map<String, dynamic>? found;

      for (final u in _demoDatabase) {
        final mobile = (u['mobile'] as String)
            .replaceAll(' ', '')
            .toUpperCase();

        final aadhaar = (u['aadhaar'] as String)
            .replaceAll(' ', '')
            .replaceAll('-', '')
            .toUpperCase();

        final pan = (u['pan'] as String)
            .replaceAll(' ', '')
            .toUpperCase();

        final name = (u['name'] as String).toLowerCase();

        if (_selectedSearchType == 'Mobile Number' &&
            mobile == clean) {
          found = u;
          break;
        }

        if (_selectedSearchType == 'Aadhaar Card' &&
            aadhaar == clean) {
          found = u;
          break;
        }

        if (_selectedSearchType == 'PAN Card' &&
            pan == clean) {
          found = u;
          break;
        }

        if (_selectedSearchType == 'Name' &&
            name.contains(query.toLowerCase())) {
          found = u;
          break;
        }
      }

      setState(() {
        _isLoading = false;

        if (found != null) {
          _userData = found;
          _matchedBy = _selectedSearchType;
        } else {
          _error =
              '$_selectedSearchType ने "$query" कोणतीही नोंद सापडली नाही.';
        }
      });
    });
  }

  void _toggleStatus() {
    if (_userData == null) return;

    setState(() {
      _userData!['status'] =
          _userData!['status'] == 'Active' ? 'Inactive' : 'Active';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status बदलला: ${_userData!['status']}'),
        backgroundColor:
            _userData!['status'] == 'Active' ? Colors.green : Colors.orange,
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
        title: const Text(
          'KYC Lookup',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search Section
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'KYC माहिती शोधा',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryBlue,
                    ),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    'Search By',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Search Type Dropdown
                  DropdownButtonFormField<String>(
                    value: _selectedSearchType,
                    isExpanded: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.manage_search,
                        color: AppColors.primaryBlue,
                      ),
                      filled: true,
                      fillColor: AppColors.lightGrey,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                    ),
                    items: _searchTypes.map((type) {
                      IconData icon;

                      switch (type) {
                        case 'Mobile Number':
                          icon = Icons.phone_android;
                          break;
                        case 'PAN Card':
                          icon = Icons.credit_card;
                          break;
                        case 'Aadhaar Card':
                          icon = Icons.badge;
                          break;
                        default:
                          icon = Icons.person;
                      }

                      return DropdownMenuItem<String>(
                        value: type,
                        child: Row(
                          children: [
                            Icon(
                              icon,
                              size: 20,
                              color: AppColors.primaryBlue,
                            ),
                            const SizedBox(width: 10),
                            Text(type),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: _changeSearchType,
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    'Search Details',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Search Input and Button
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          keyboardType: _keyboardType,
                          textCapitalization:
                              _selectedSearchType == 'PAN Card'
                                  ? TextCapitalization.characters
                                  : TextCapitalization.none,
                          maxLength: _maxLength,
                          decoration: InputDecoration(
                            hintText: _searchHint,
                            counterText: '',
                            prefixIcon: const Icon(
                              Icons.search,
                              color: AppColors.primaryBlue,
                            ),
                            filled: true,
                            fillColor: AppColors.lightGrey,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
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
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  'शोधा',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Demo Mobile: 9876543210\n'
                    'Demo Aadhaar: 1234 5678 9012\n'
                    'Demo PAN: ABCDE1234F\n'
                    'Demo Name: राजेश',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            // Error Message
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  _error!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

            // Search Result
            if (_userData != null) ...[
              const SizedBox(height: 20),
              if (_matchedBy != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    '$_matchedBy ने सापडलं: ${_searchController.text}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.successGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
        border: Border.all(
          color: isActive ? Colors.green.shade200 : Colors.red.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: roleColor.withValues(alpha: 0.08),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(14),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: roleColor.withValues(alpha: 0.2),
                  child: Text(
                    data['name'][0],
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: roleColor,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        data['role'],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: roleColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    data['status'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
                if (data['franchise'] != '-')
                  _infoRow(Icons.storefront, 'Franchise', data['franchise']),
                if (data['cp'] != '-')
                  _infoRow(Icons.hub, 'Channel Partner', data['cp']),

                const Divider(height: 24),

                const Text(
                  'KYC डॉक्युमेंट्स',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
                ),

                const SizedBox(height: 8),

                _infoRow(Icons.badge, 'आधार क्रमांक', data['aadhaar']),
                _infoRow(Icons.credit_card, 'पॅन कार्ड', data['pan']),
                _infoRow(Icons.account_balance, 'बँक डिटेल्स', data['bank']),
                _infoRow(Icons.home, 'पत्ता', data['address']),

                if (data['vehicle'] != '-')
                  _infoRow(Icons.directions_car, 'वाहन', data['vehicle']),

                const Divider(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'Profile Status (ON/OFF)',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'संपूर्ण प्रोफाइल बघण्यासाठी Edit वर क्लिक करा (Stage 3)',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.edit,
                      color: AppColors.primaryBlue,
                    ),
                    label: const Text(
                      'KYC Edit करा',
                      style: TextStyle(color: AppColors.primaryBlue),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: AppColors.primaryBlue,
                      ),
                    ),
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
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textLight,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

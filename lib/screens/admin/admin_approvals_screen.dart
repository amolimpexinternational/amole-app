import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import 'admin_edit_ad_screen.dart';
import '../../models/ad_model.dart';
import '../shared/top_offer_create_screen.dart'; // ✅ ऑफर एडिटसाठी नवीन इम्पोर्ट

class AdminApprovalsScreen extends StatefulWidget {
  const AdminApprovalsScreen({super.key});

  @override
  State<AdminApprovalsScreen> createState() =>
      _AdminApprovalsScreenState();
}

class _AdminApprovalsScreenState extends State<AdminApprovalsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // ============ ADS ============
  final List<Map<String, dynamic>> _adGroups = [
    {
      'cp': 'पुणे CP',
      'phone': '+91 9876543210',
      'franchises': [
        {
          'franchise': 'हडपसर फ्रँचाइजी',
          'phone': '+91 9876543211',
          'items': [
            {
              'title': 'पाटील किराणा स्टोअर — Photo Ad',
              'sender': 'पाटील किराणा स्टोअर',
              'senderPhone': '+91 9988776655',
              'senderType': 'Seller',
              'days': '3 दिवसांपूर्वी',
              'budget': '₹300',
              'status': 'pending',
              'description': 'दिवाळीनिमित्त 20% सूट संपूर्ण किराणा वस्तूंवर.',
              'contentType': 'photo',
              'targetAge': '18-45',
              'targetGender': 'सर्व',
              'targetArea': 'हडपसर, पुणे',
              'timeSlot': 'Full Day',
              'duration': '7 दिवस',
            },
          ],
        },
      ],
    },
  ];

  // ============ OFFERS ============
  final List<Map<String, dynamic>> _offerGroups = [
    {
      'cp': 'पुणे CP',
      'phone': '+91 9876543210',
      'franchises': [
        {
          'franchise': 'हडपसर फ्रँचाइजी',
          'phone': '+91 9876543211',
          'items': [
            {
              'title': 'पाटील किराणा — 10% Discount Offer',
              'sender': 'पाटील किराणा स्टोअर',
              'senderPhone': '+91 9988776655',
              'senderType': 'Seller',
              'days': '1 दिवसापूर्वी',
              'budget': '₹500',
              'status': 'pending',
              'description': 'सर्व किराणा वस्तूंवर 10% सूट. कमाल ₹200 पर्यंत.',
              'offerType': 'Paid',
              'validity': '7 दिवस',
              'productLink': 'https://amole.in/p/12345',
              'targetArea': 'हडपसर, पुणे',
            },
          ],
        },
      ],
    },
  ];

  // ============ ONBOARDING (KYC) ============
  final List<Map<String, dynamic>> _onboardingGroups = [
    {
      'cp': 'पुणे CP',
      'phone': '+91 9876543210',
      'franchises': [
        {
          'franchise': 'हडपसर फ्रँचाइजी',
          'phone': '+91 9876543211',
          'items': [
            {
              'title': 'न्यू फॅशन पॉईंट',
              'senderType': 'Seller',
              'senderPhone': '+91 9988776655',
              'days': '1 दिवसापूर्वी',
              'status': 'pending',
              'ownerName': 'राजेश पाटील',
              'business': 'कपडे व फॅशन',
              'aadhaar': '1234 5678 9012',
              'pan': 'ABCDE1234F',
              'bank': 'SBI — 123456789012',
              'ifsc': 'SBIN0001234',
              'address': 'गल्ली नं. ४, हडपसर, पुणे — 411028',
              'pincodes': '411028, 411001',
              'gps': '18.5089° N, 73.9260° E',
            },
          ],
        },
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  int _countPending(List<Map<String, dynamic>> groups) {
    int count = 0;
    for (final cp in groups) {
      for (final franchise in cp['franchises']) {
        for (final item in franchise['items']) {
          if (item['status'] == 'pending') count++;
        }
      }
    }
    return count;
  }

  void _updateStatus(Map<String, dynamic> item, String status) {
    setState(() {
      item['status'] = status;
    });
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          status == 'approved'
              ? '✅ विनंती मंजूर केली.'
              : '❌ विनंती नाकारली.',
        ),
        backgroundColor: status == 'approved' ? Colors.green : Colors.red,
      ),
    );
  }

  Color _typeColor(String type) {
    switch (type) {
      case 'Seller':
        return Colors.teal;
      case 'Franchise':
        return AppColors.primaryBlue;
      case 'Channel Partner':
        return Colors.purple;
      case 'Promoter':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        title: const Text('Pending Approvals (Admin)'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          isScrollable: true,
          tabs: [
            Tab(text: 'Ads (${_countPending(_adGroups)})'),
            Tab(text: 'Offers (${_countPending(_offerGroups)})'),
            Tab(text: 'Onboarding (${_countPending(_onboardingGroups)})'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildGroupedTab(_adGroups, title: 'जाहिराती', isOnboarding: false),
          _buildGroupedTab(_offerGroups, title: 'Offers', isOnboarding: false),
          _buildGroupedTab(_onboardingGroups, title: 'Onboarding विनंत्या', isOnboarding: true),
        ],
      ),
    );
  }

  Widget _buildGroupedTab(
    List<Map<String, dynamic>> groups, {
    required String title,
    required bool isOnboarding,
  }) {
    final pendingCount = _countPending(groups);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: isOnboarding ? Colors.blue.shade50 : Colors.orange.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isOnboarding ? Colors.blue.shade200 : Colors.orange.shade200),
          ),
          child: Row(
            children: [
              Icon(isOnboarding ? Icons.person_add_alt_1 : Icons.pending_actions, color: isOnboarding ? Colors.blue.shade700 : Colors.orange.shade700, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('एकूण $pendingCount $title प्रतीक्षेत', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isOnboarding ? Colors.blue.shade900 : Colors.orange.shade900)),
                    Text('${groups.length} Channel Partners अंतर्गत', style: TextStyle(fontSize: 12, color: isOnboarding ? Colors.blue.shade700 : Colors.orange.shade700)),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (pendingCount == 0)
          const Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              children: [
                Icon(Icons.check_circle_outline, size: 55, color: Colors.green),
                SizedBox(height: 12),
                Text('सध्या कोणतीही Pending विनंती नाही.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
              ],
            ),
          ),
        ...groups.map((cp) {
          final franchises = cp['franchises'] as List<Map<String, dynamic>>;
          int cpPending = 0;
          for (final franchise in franchises) {
            for (final item in franchise['items'] as List<Map<String, dynamic>>) {
              if (item['status'] == 'pending') cpPending++;
            }
          }
          if (cpPending == 0) return const SizedBox.shrink();

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.purple.shade200),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 6)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: const BorderRadius.vertical(top: Radius.circular(14))),
                  child: Row(
                    children: [
                      Icon(Icons.hub, color: Colors.purple.shade700, size: 22),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(cp['cp'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
                            Text(cp['phone'] as String, style: const TextStyle(fontSize: 12, color: AppColors.primaryBlue, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(12)),
                        child: Text('$cpPending Pending', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                    ],
                  ),
                ),
                ...franchises.map((franchise) {
                  final items = franchise['items'] as List<Map<String, dynamic>>;
                  final pendingItems = items.where((item) => item['status'] == 'pending').toList();
                  if (pendingItems.isEmpty) return const SizedBox.shrink();

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        color: AppColors.lightGrey.withValues(alpha: 0.5),
                        child: Row(
                          children: [
                            const Icon(Icons.business, size: 16, color: AppColors.textLight),
                            const SizedBox(width: 6),
                            Expanded(child: Text(franchise['franchise'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark))),
                          ],
                        ),
                      ),
                      ...pendingItems.map((item) => _buildRequestCard(item, isOnboarding: isOnboarding)),
                    ],
                  );
                }),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildRequestCard(Map<String, dynamic> item, {required bool isOnboarding}) {
    final type = item['senderType'] as String;
    final typeColor = _typeColor(type);

    return InkWell(
      onTap: () => _showApprovalDetail(item, isOnboarding: isOnboarding),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey.shade200))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: typeColor.withValues(alpha: 0.1),
                  child: Icon(isOnboarding ? Icons.store_outlined : (type == 'Seller' ? Icons.campaign_outlined : Icons.local_offer_outlined), color: typeColor, size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textDark)),
                      Text(isOnboarding ? '$type • ${item['days']}' : '${item['sender']} ($type)', style: const TextStyle(fontSize: 11, color: AppColors.textLight)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.textLight, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ============ DETAILS MODAL ============
  void _showApprovalDetail(Map<String, dynamic> item, {required bool isOnboarding}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (sheetCtx) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (ctx, scrollCtrl) => Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.primaryBlue, AppColors.royalBlue], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                children: [
                  Icon(isOnboarding ? Icons.fact_check_outlined : Icons.visibility, color: Colors.white, size: 24),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(isOnboarding ? 'KYC तपशील' : 'Preview', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
                        Text(item['title'] as String, style: const TextStyle(color: Colors.white70, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(sheetCtx)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                controller: scrollCtrl,
                padding: const EdgeInsets.all(16),
                children: [
                  if (isOnboarding) _buildKycDetail(item) else _buildAdPreview(item),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      // ✅ नवीन अपडेट: ऑफर आणि ॲड दोन्हींसाठी एडिट होईल
                      onPressed: () {
                        Navigator.pop(sheetCtx);
                        if (item.containsKey('offerType') || item.containsKey('validity')) {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => TopOfferCreateScreen(isSeller: false, initialOffer: item)));
                        } else {
                          final adModel = AdModel(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            sellerName: (item['sender'] ?? item['ownerName'] ?? 'Unknown').toString(),
                            category: 'General',
                            location: item['targetArea']?.toString() ?? 'पुणे',
                            ageGroup: item['targetAge']?.toString() ?? 'सर्व वयोगट',
                            gender: item['targetGender']?.toString() ?? 'सर्व',
                            timeSlot: item['timeSlot']?.toString() ?? 'Full Day',
                            type: item['contentType']?.toString() ?? 'text',
                            title: item['title']?.toString() ?? '',
                            desc: item['description']?.toString() ?? '',
                            avatar: ((item['sender'] ?? item['ownerName'] ?? 'A') as String)[0],
                            avatarColor: Colors.blue,
                            bgColor1: Colors.blue,
                            bgColor2: Colors.indigo,
                            budget: double.tryParse((item['budget'] ?? '0').toString().replaceAll('₹', '').trim()) ?? 0,
                            status: AdStatus.live,
                          );
                          Navigator.push(context, MaterialPageRoute(builder: (_) => AdminEditAdScreen(ad: adModel)));
                        }
                      },
                      icon: const Icon(Icons.edit_outlined, size: 16),
                      label: const Text('Edit', style: TextStyle(fontSize: 12)),
                      style: OutlinedButton.styleFrom(foregroundColor: AppColors.primaryBlue, side: const BorderSide(color: AppColors.primaryBlue), minimumSize: const Size(0, 44)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _updateStatus(item, 'rejected'),
                      icon: const Icon(Icons.close, size: 16),
                      label: const Text('नाकारा', style: TextStyle(fontSize: 12)),
                      style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red), minimumSize: const Size(0, 44)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _updateStatus(item, 'approved'),
                      icon: const Icon(Icons.check, size: 16, color: Colors.white),
                      label: const Text('मंजूर', style: TextStyle(fontSize: 12, color: Colors.white)),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.successGreen, minimumSize: const Size(0, 44)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdPreview(Map<String, dynamic> item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [AppColors.primaryBlue, AppColors.royalBlue], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item['title'] as String, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(item['description'] as String? ?? '', style: const TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _infoSection('📋 तपशील', [
          _infoRow('जाहिरातदार', (item['sender'] ?? item['ownerName'] ?? '—').toString()),
          _infoRow('संपर्क', item['senderPhone'] as String),
          _infoRow('बजेट', (item['budget'] ?? '—').toString()),
          if (item['validity'] != null) _infoRow('वैधता', item['validity'] as String),
          if (item['productLink'] != null) _infoRow('लिंक', item['productLink'] as String),
        ]),
      ],
    );
  }

  Widget _buildKycDetail(Map<String, dynamic> item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoSection('👤 वैयक्तिक माहिती', [
          _infoRow('मालकाचे नाव', item['ownerName'] as String? ?? '—'),
          _infoRow('व्यवसाय', item['business'] as String? ?? '—'),
          _infoRow('मोबाईल', item['senderPhone'] as String),
        ]),
        const SizedBox(height: 12),
        _infoSection('📄 KYC डॉक्युमेंट्स', [
          _infoRow('आधार', item['aadhaar'] as String? ?? '—'),
          _infoRow('पॅन', item['pan'] as String? ?? '—'),
          _infoRow('बँक', item['bank'] as String? ?? '—'),
        ]),
      ],
    );
  }

  Widget _infoSection(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.lightGrey.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 100, child: Text('$label:', style: const TextStyle(fontSize: 12, color: AppColors.textLight))),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark))),
        ],
      ),
    );
  }
}
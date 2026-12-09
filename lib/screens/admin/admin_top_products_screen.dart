import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../constants/app_colors.dart';

class AdminTopProductsScreen extends StatefulWidget {
  const AdminTopProductsScreen({super.key});

  @override
  State<AdminTopProductsScreen> createState() =>
      _AdminTopProductsScreenState();
}

class _AdminTopProductsScreenState extends State<AdminTopProductsScreen> {
  // 0 = Products, 1 = Sellers, 2 = Franchise, 3 = CP
  int _selectedCategory = 0;
  int _selectedTab = 0;
  String _selectedFilter = 'आज';

  DateTime? _startDate;
  DateTime? _endDate;

  // ============ PRODUCTS ============
  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Samsung Galaxy Mobile',
      'seller': 'राज इलेक्ट्रॉनिक्स',
      'category': 'Electronics',
      'sold': 125,
      'revenue': 1875000.0,
      'image': 'https://picsum.photos/seed/mobile/200',
    },
    {
      'name': 'Wireless Bluetooth Earbuds',
      'seller': 'श्री मोबाईल शॉपी',
      'category': 'Electronics',
      'sold': 210,
      'revenue': 315000.0,
      'image': 'https://picsum.photos/seed/earbuds/200',
    },
    {
      'name': 'Premium Cotton Saree',
      'seller': 'महालक्ष्मी साडी सेंटर',
      'category': 'Fashion',
      'sold': 95,
      'revenue': 285000.0,
      'image': 'https://picsum.photos/seed/saree/200',
    },
    {
      'name': 'Smart LED Television',
      'seller': 'राज इलेक्ट्रॉनिक्स',
      'category': 'Electronics',
      'sold': 42,
      'revenue': 840000.0,
      'image': 'https://picsum.photos/seed/tv/200',
    },
    {
      'name': 'Kitchen Mixer Grinder',
      'seller': 'अमोल होम अप्लायन्सेस',
      'category': 'Home Appliances',
      'sold': 78,
      'revenue': 156000.0,
      'image': 'https://picsum.photos/seed/mixer/200',
    },
    {
      'name': 'Sports Running Shoes',
      'seller': 'स्पोर्ट्स झोन',
      'category': 'Footwear',
      'sold': 65,
      'revenue': 130000.0,
      'image': 'https://picsum.photos/seed/shoes/200',
    },
  ];

  // ============ SELLERS ============
  final List<Map<String, dynamic>> _sellers = [
    {'name': 'श्री गणेश किराणा', 'category': 'किराणा', 'franchise': 'हडपसर', 'sold': 890, 'revenue': 145000.0},
    {'name': 'राज मेडिकल', 'category': 'मेडिकल', 'franchise': 'हडपसर', 'sold': 620, 'revenue': 98000.0},
    {'name': 'स्वाद हॉटेल', 'category': 'खाद्यपदार्थ', 'franchise': 'कोथरूड', 'sold': 540, 'revenue': 72000.0},
    {'name': 'न्यू फॅशन पॉइंट', 'category': 'कपडे', 'franchise': 'वडगाव', 'sold': 320, 'revenue': 65000.0},
    {'name': 'माती क्राफ्ट', 'category': 'हस्तकला', 'franchise': 'भोसरी', 'sold': 180, 'revenue': 42000.0},
  ];

  // ============ FRANCHISE ============
  final List<Map<String, dynamic>> _franchises = [
    {'name': 'हडपसर फ्रँचाइजी', 'district': 'पुणे', 'cp': 'राजेश कुलकर्णी', 'sellers': 45, 'sold': 2100, 'revenue': 280000.0},
    {'name': 'कोथरूड फ्रँचाइजी', 'district': 'पुणे', 'cp': 'राजेश कुलकर्णी', 'sellers': 38, 'sold': 1750, 'revenue': 235000.0},
    {'name': 'वडगाव फ्रँचाइजी', 'district': 'पुणे', 'cp': 'राजेश कुलकर्णी', 'sellers': 28, 'sold': 1280, 'revenue': 180000.0},
    {'name': 'भोसरी फ्रँचाइजी', 'district': 'पुणे', 'cp': 'राजेश कुलकर्णी', 'sellers': 22, 'sold': 950, 'revenue': 120000.0},
    {'name': 'कल्याण फ्रँचाइजी', 'district': 'ठाणे', 'cp': 'संजय पाटील', 'sellers': 18, 'sold': 780, 'revenue': 95000.0},
  ];

  // ============ CP ============
  final List<Map<String, dynamic>> _cps = [
    {'name': 'राजेश कुलकर्णी', 'district': 'पुणे', 'franchises': 4, 'sold': 5930, 'revenue': 815000.0},
    {'name': 'संजय पाटील', 'district': 'मुंबई', 'franchises': 6, 'sold': 4850, 'revenue': 680000.0},
    {'name': 'प्रकाश जाधव', 'district': 'नाशिक', 'franchises': 3, 'sold': 2200, 'revenue': 320000.0},
  ];

  List<Map<String, dynamic>> get _sortedProducts {
    final result = List<Map<String, dynamic>>.from(_products);
    if (_selectedTab == 0) {
      result.sort((a, b) => (b['sold'] as int).compareTo(a['sold'] as int));
    } else {
      result.sort(
          (a, b) => (b['revenue'] as double).compareTo(a['revenue'] as double));
    }
    return result;
  }

  List<Map<String, dynamic>> get _sortedSellers {
    final result = List<Map<String, dynamic>>.from(_sellers);
    if (_selectedTab == 0) {
      result.sort((a, b) => (b['sold'] as int).compareTo(a['sold'] as int));
    } else {
      result.sort(
          (a, b) => (b['revenue'] as double).compareTo(a['revenue'] as double));
    }
    return result;
  }

  List<Map<String, dynamic>> get _sortedFranchises {
    final result = List<Map<String, dynamic>>.from(_franchises);
    if (_selectedTab == 0) {
      result.sort((a, b) => (b['sold'] as int).compareTo(a['sold'] as int));
    } else {
      result.sort(
          (a, b) => (b['revenue'] as double).compareTo(a['revenue'] as double));
    }
    return result;
  }

  List<Map<String, dynamic>> get _sortedCPs {
    final result = List<Map<String, dynamic>>.from(_cps);
    if (_selectedTab == 0) {
      result.sort((a, b) => (b['sold'] as int).compareTo(a['sold'] as int));
    } else {
      result.sort(
          (a, b) => (b['revenue'] as double).compareTo(a['revenue'] as double));
    }
    return result;
  }

  String _formatCurrency(double amount) {
    if (amount >= 10000000) {
      return '₹${(amount / 10000000).toStringAsFixed(1)}Cr';
    }
    if (amount >= 100000) {
      return '₹${(amount / 100000).toStringAsFixed(1)}L';
    }
    if (amount >= 1000) {
      return '₹${(amount / 1000).toStringAsFixed(1)}K';
    }
    return '₹${NumberFormat('#,##,##0').format(amount)}';
  }

  String get _dateLabel {
    if (_selectedFilter == 'Custom Date Range' &&
        _startDate != null &&
        _endDate != null) {
      return '${DateFormat('dd MMM yyyy').format(_startDate!)} - '
          '${DateFormat('dd MMM yyyy').format(_endDate!)}';
    }
    return _selectedFilter;
  }

  Future<void> _selectCustomDateRange() async {
    final now = DateTime.now();
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: now,
      initialDateRange: DateTimeRange(
        start: _startDate ?? now.subtract(const Duration(days: 6)),
        end: _endDate ?? now,
      ),
      helpText: 'तारीख निवडा',
      saveText: 'निवडा',
    );
    if (range != null) {
      setState(() {
        _startDate = range.start;
        _endDate = range.end;
        _selectedFilter = 'Custom Date Range';
      });
    }
  }

  void _selectFilter(String filter) {
    if (filter == 'Custom Date Range') {
      _selectCustomDateRange();
      return;
    }
    setState(() {
      _selectedFilter = filter;
      _startDate = null;
      _endDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text(
          'Top Performers',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildCategoryChips(),
            _buildSummaryRow(),
            const SizedBox(height: 12),
            _buildTopTypeToggle(),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _buildDateFilter(),
            ),
            const SizedBox(height: 8),
            _buildListHeader(),
            const SizedBox(height: 8),
            Expanded(child: _buildList()),
          ],
        ),
      ),
    );
  }

  // ============ CATEGORY CHIPS ============
  Widget _buildCategoryChips() {
    final cats = [
      {'label': 'उत्पादने', 'icon': Icons.shopping_bag_outlined},
      {'label': 'Sellers', 'icon': Icons.store_outlined},
      {'label': 'Franchise', 'icon': Icons.business_outlined},
      {'label': 'Channel Partners', 'icon': Icons.hub_outlined},
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: AppColors.primaryBlue,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: cats.asMap().entries.map((e) {
            final i = e.key;
            final c = e.value;
            final selected = _selectedCategory == i;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: InkWell(
                onTap: () => setState(() {
                  _selectedCategory = i;
                  _selectedTab = 0;
                }),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        c['icon'] as IconData,
                        size: 14,
                        color: selected
                            ? AppColors.primaryBlue
                            : Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        c['label'] as String,
                        style: TextStyle(
                          color: selected
                              ? AppColors.primaryBlue
                              : Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ============ SUMMARY ROW ============
  Widget _buildSummaryRow() {
    final data = _currentList;
    final totalSold =
        data.fold<int>(0, (s, i) => s + (i['sold'] as int));
    final totalRevenue =
        data.fold<double>(0, (s, i) => s + (i['revenue'] as double));

    final soldLabel = _selectedCategory == 0 ? 'एकूण विक्री' : 'एकूण ऑर्डर्स';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: AppColors.primaryBlue,
      child: Row(
        children: [
          Expanded(
            child: _summaryCard(
              title: soldLabel,
              value: '$totalSold',
              icon: Icons.shopping_bag_outlined,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _summaryCard(
              title: 'एकूण Revenue',
              value: _formatCurrency(totalRevenue),
              icon: Icons.currency_rupee,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(height: 8),
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // ============ TOP TYPE TOGGLE (Selling / Revenue) ============
  Widget _buildTopTypeToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(child: _buildTab(title: 'Top Selling', index: 0)),
          const SizedBox(width: 10),
          Expanded(child: _buildTab(title: 'Top Revenue', index: 1)),
        ],
      ),
    );
  }

  Widget _buildTab({required String title, required int index}) {
    final selected = _selectedTab == index;
    return InkWell(
      onTap: () => setState(() => _selectedTab = index),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryBlue : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color:
                  selected ? AppColors.primaryBlue : Colors.grey.shade300),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  // ============ DATE FILTER ============
  Widget _buildDateFilter() {
    final filters = ['आज', '7 दिवस', '30 दिवस', 'Custom Date Range'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('कालावधी निवडा',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((filter) {
              final selected = filter == _selectedFilter;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(
                    filter == 'Custom Date Range' ? 'Custom Date' : filter,
                    style: TextStyle(
                        color: selected ? Colors.white : Colors.black87,
                        fontSize: 12),
                  ),
                  selected: selected,
                  selectedColor: AppColors.primaryBlue,
                  backgroundColor: Colors.white,
                  onSelected: (_) => _selectFilter(
                    filter == '7 दिवस'
                        ? 'मागील 7 दिवस'
                        : filter == '30 दिवस'
                            ? 'मागील 30 दिवस'
                            : filter,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        if (_selectedFilter == 'Custom Date Range')
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(_dateLabel,
                style: TextStyle(
                    fontSize: 12, color: Colors.grey.shade700)),
          ),
      ],
    );
  }

  // ============ LIST HEADER ============
  Widget _buildListHeader() {
    final String heading;
    if (_selectedCategory == 0) {
      heading = _selectedTab == 0
          ? 'सर्वाधिक विक्री झालेली उत्पादने'
          : 'सर्वाधिक Revenue देणारी उत्पादने';
    } else if (_selectedCategory == 1) {
      heading = _selectedTab == 0
          ? 'सर्वाधिक ऑर्डर्स असलेले Sellers'
          : 'सर्वाधिक Revenue देणारे Sellers';
    } else if (_selectedCategory == 2) {
      heading = _selectedTab == 0
          ? 'सर्वाधिक ऑर्डर्स असलेले Franchise'
          : 'सर्वाधिक Revenue देणारे Franchise';
    } else {
      heading = _selectedTab == 0
          ? 'सर्वाधिक ऑर्डर्स असलेले CP'
          : 'सर्वाधिक Revenue देणारे CP';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(heading,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.bold)),
          ),
          Text('${_currentList.length}',
              style: TextStyle(
                  fontSize: 12, color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> get _currentList {
    switch (_selectedCategory) {
      case 0:
        return _sortedProducts;
      case 1:
        return _sortedSellers;
      case 2:
        return _sortedFranchises;
      case 3:
        return _sortedCPs;
      default:
        return _sortedProducts;
    }
  }

  // ============ LIST ============
  Widget _buildList() {
    final list = _currentList;
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        if (_selectedCategory == 0) {
          return _buildProductCard(product: item, rank: index + 1);
        }
        return _buildEntityCard(item: item, rank: index + 1);
      },
    );
  }

  // ============ PRODUCT CARD ============
  Widget _buildProductCard({
    required Map<String, dynamic> product,
    required int rank,
  }) {
    final int sold = product['sold'] as int;
    final double revenue = product['revenue'] as double;

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            _rankBadge(rank),
            const SizedBox(width: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: Image.network(
                product['image'] as String,
                width: 65,
                height: 65,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 65,
                    height: 65,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product['name'] as String,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(product['seller'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 11, color: Colors.grey.shade700)),
                  const SizedBox(height: 5),
                  Text(product['category'] as String,
                      style: TextStyle(
                          fontSize: 10, color: Colors.grey.shade600)),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Expanded(
                        child: Text('विक्री: $sold नग',
                            style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600)),
                      ),
                      Expanded(
                        child: Text(_formatCurrency(revenue),
                            textAlign: TextAlign.end,
                            style: const TextStyle(
                                color: AppColors.primaryBlue,
                                fontSize: 12,
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============ ENTITY CARD (Sellers / Franchise / CP) ============
  Widget _buildEntityCard({
    required Map<String, dynamic> item,
    required int rank,
  }) {
    final int sold = item['sold'] as int;
    final double revenue = item['revenue'] as double;

    Color color = Colors.teal;
    IconData icon = Icons.store_outlined;
    String subtitle = '';
    String countLabel = 'ऑर्डर्स';

    if (_selectedCategory == 1) {
      color = Colors.teal;
      icon = Icons.store_outlined;
      subtitle = '${item['category']} • ${item['franchise']}';
    } else if (_selectedCategory == 2) {
      color = Colors.purple;
      icon = Icons.business_outlined;
      subtitle =
          '${item['district']} • CP: ${item['cp']} • ${item['sellers']} Sellers';
    } else if (_selectedCategory == 3) {
      color = Colors.indigo;
      icon = Icons.hub_outlined;
      subtitle =
          '${item['district']} • ${item['franchises']} Franchise';
      countLabel = 'ऑर्डर्स';
    }

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _rankBadge(rank),
            const SizedBox(width: 10),
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['name'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 11, color: Colors.grey.shade700)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.shopping_bag_outlined,
                          size: 12, color: Colors.grey.shade600),
                      const SizedBox(width: 3),
                      Text('$sold $countLabel',
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700)),
                      const Spacer(),
                      Text(_formatCurrency(revenue),
                          style: TextStyle(
                              color: color,
                              fontSize: 13,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rankBadge(int rank) {
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: rank == 1
            ? Colors.amber.shade100
            : rank == 2
                ? Colors.grey.shade200
                : rank == 3
                    ? Colors.brown.shade100
                    : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text('$rank',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: rank <= 3 ? Colors.black87 : Colors.grey)),
    );
  }
}
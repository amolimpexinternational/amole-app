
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
  int _selectedTab = 0;
  String _selectedFilter = 'आज';

  DateTime? _startDate;
  DateTime? _endDate;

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

  List<Map<String, dynamic>> get _sortedProducts {
    final List<Map<String, dynamic>> result =
        List<Map<String, dynamic>>.from(_products);

    if (_selectedTab == 0) {
      result.sort(
        (a, b) => (b['sold'] as int).compareTo(a['sold'] as int),
      );
    } else {
      result.sort(
        (a, b) =>
            (b['revenue'] as double).compareTo(a['revenue'] as double),
      );
    }

    return result;
  }

  String _formatCurrency(double amount) {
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
    final DateTime now = DateTime.now();

    final DateTimeRange? range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: now,
      initialDateRange: DateTimeRange(
        start: _startDate ?? now.subtract(const Duration(days: 6)),
        end: _endDate ?? now,
      ),
      helpText: 'तारीख निवडा',
      saveText: 'निवडा',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context),
          child: child!,
        );
      },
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
    final products = _sortedProducts;

    final int totalSold = _products.fold<int>(
      0,
      (sum, item) => sum + (item['sold'] as int),
    );

    final double totalRevenue = _products.fold<double>(
      0,
      (sum, item) => sum + (item['revenue'] as double),
    );

    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text(
          'Top Products',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: AppColors.primaryBlue,
              child: Row(
                children: [
                  Expanded(
                    child: _buildSummaryCard(
                      title: 'एकूण विक्री',
                      value: '$totalSold',
                      subtitle: 'Products Sold',
                      icon: Icons.shopping_bag_outlined,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildSummaryCard(
                      title: 'एकूण Revenue',
                      value: _formatCurrency(totalRevenue),
                      subtitle: 'Total Revenue',
                      icon: Icons.currency_rupee,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: _buildTab(
                      title: 'Top Selling',
                      index: 0,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildTab(
                      title: 'Top Revenue',
                      index: 1,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _buildDateFilter(),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedTab == 0
                          ? 'सर्वाधिक विक्री झालेली उत्पादने'
                          : 'सर्वाधिक Revenue देणारी उत्पादने',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '${products.length} Products',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];

                  return _buildProductCard(
                    product: product,
                    rank: index + 1,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab({
    required String title,
    required int index,
  }) {
    final bool selected = _selectedTab == index;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedTab = index;
        });
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryBlue : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.primaryBlue : Colors.grey.shade300,
          ),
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

  Widget _buildDateFilter() {
    final filters = [
      'आज',
      '7 दिवस',
      '30 दिवस',
      'Custom Date Range',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'कालावधी निवडा',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((filter) {
              final bool selected = filter == _selectedFilter;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(
                    filter == 'Custom Date Range' ? 'Custom Date' : filter,
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.black87,
                      fontSize: 12,
                    ),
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
            child: Text(
              _dateLabel,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
              ),
            ),
          ),
      ],
    );
  }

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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Container(
              width: 25,
              height: 25,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: rank <= 3
                    ? Colors.orange.shade100
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$rank',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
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
                  Text(
                    product['name'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['seller'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    product['category'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'विक्री: $sold नग',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          _formatCurrency(revenue),
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            color: AppColors.primaryBlue,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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
}

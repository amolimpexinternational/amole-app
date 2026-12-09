import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class AdminAccountingScreen extends StatefulWidget {
  const AdminAccountingScreen({super.key});

  @override
  State<AdminAccountingScreen> createState() => _AdminAccountingScreenState();
}

class _AdminAccountingScreenState extends State<AdminAccountingScreen> {
  String _selectedPeriod = 'आज';
  DateTimeRange? _selectedRange;

  late final List<_AccountingEntry> _entries;

  // ============ DEMO DATA ============
  final List<Map<String, dynamic>> _topSellers = [
    {'name': 'श्री गणेश किराणा', 'franchise': 'हडपसर', 'revenue': 145000, 'orders': 890},
    {'name': 'राज मेडिकल', 'franchise': 'हडपसर', 'revenue': 98000, 'orders': 620},
    {'name': 'स्वाद हॉटेल', 'franchise': 'कोथरूड', 'revenue': 72000, 'orders': 540},
    {'name': 'न्यू फॅशन पॉइंट', 'franchise': 'वडगाव', 'revenue': 65000, 'orders': 320},
    {'name': 'माती क्राफ्ट', 'franchise': 'भोसरी', 'revenue': 42000, 'orders': 180},
  ];

  final List<Map<String, dynamic>> _topFranchises = [
    {'name': 'हडपसर फ्रँचाइजी', 'district': 'पुणे', 'revenue': 280000, 'sellers': 45},
    {'name': 'कोथरूड फ्रँचाइजी', 'district': 'पुणे', 'revenue': 235000, 'sellers': 38},
    {'name': 'वडगाव फ्रँचाइजी', 'district': 'पुणे', 'revenue': 180000, 'sellers': 28},
    {'name': 'भोसरी फ्रँचाइजी', 'district': 'पुणे', 'revenue': 120000, 'sellers': 22},
  ];

  final List<Map<String, dynamic>> _topCPs = [
    {'name': 'राजेश कुलकर्णी', 'district': 'पुणे', 'revenue': 815000, 'franchises': 4},
    {'name': 'संजय पाटील', 'district': 'मुंबई', 'revenue': 680000, 'franchises': 6},
    {'name': 'प्रकाश जाधव', 'district': 'नाशिक', 'revenue': 320000, 'franchises': 3},
  ];

  final List<Map<String, dynamic>> _topProducts = [
    {'name': 'तांदूळ 5kg', 'seller': 'श्री गणेश किराणा', 'revenue': 112500, 'qty': 450},
    {'name': 'हातमाग साडी', 'seller': 'सुनीता जाधव', 'revenue': 102000, 'qty': 85},
    {'name': 'सेंद्रिय मध', 'seller': 'शेतकरी गट', 'revenue': 54000, 'qty': 120},
    {'name': 'भरतकामाची पिशवी', 'seller': 'प्रिया देशमुख', 'revenue': 40000, 'qty': 50},
  ];

  final List<Map<String, dynamic>> _wallets = [
    {'name': 'Company Main', 'type': 'कंपनी', 'balance': 1250000, 'icon': Icons.account_balance, 'color': Colors.blue},
    {'name': 'Franchise Payouts Pending', 'type': 'Payouts', 'balance': 180000, 'icon': Icons.business_outlined, 'color': Colors.purple},
    {'name': 'CP Payouts Pending', 'type': 'Payouts', 'balance': 95000, 'icon': Icons.hub_outlined, 'color': Colors.teal},
    {'name': 'Seller Settlements Pending', 'type': 'Settlement', 'balance': 320000, 'icon': Icons.store_outlined, 'color': Colors.orange},
    {'name': 'Reward Points Liability', 'type': 'Liability', 'balance': 45000, 'icon': Icons.card_giftcard_outlined, 'color': Colors.pink},
  ];

  final List<Map<String, dynamic>> _settlements = [
    {'name': 'Seller Payments', 'pending': 12, 'completed': 145, 'failed': 2, 'amount': 320000},
    {'name': 'Franchise Payouts', 'pending': 3, 'completed': 42, 'failed': 0, 'amount': 180000},
    {'name': 'CP Payouts', 'pending': 1, 'completed': 18, 'failed': 0, 'amount': 95000},
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();

    _entries = [
      _entry(now, 'Product Sales', 'पाटील किराणा स्टोअर', 12500, true, 'Product Sales मधून मिळालेले उत्पन्न'),
      _entry(now, 'Commission', 'Company 10% share', 1250, true, '10% commission — Product sales'),
      _entry(now, 'Subscription', 'Seller Subscription', 4500, true, 'Seller Subscription मधून मिळालेले उत्पन्न'),
      _entry(now, 'Advertisement', 'Ad Revenue', 2800, true, 'जाहिरातींमधून मिळणारे उत्पन्न'),
      _entry(now, 'Seller Payment', 'पाटील किराणा स्टोअर', 3200, false, 'Seller ला केलेले Payment'),
      _entry(now, 'Franchise Payment', 'हडपसर फ्रँचाइजी', 1800, false, 'Franchise Settlement'),
      _entry(now, 'CP Payment', 'पुणे Channel Partner', 1200, false, 'Channel Partner Commission'),
      _entry(now, 'Promoter Payment', 'अमोल प्रमोटर', 500, false, 'Promoter Commission'),
      _entry(now, 'Advertisement Budget', 'Advertising Department', 800, false, 'Advertisement खर्च'),
      _entry(now, 'Lucky Draw', 'Lucky Draw Rewards', 1000, false, 'Lucky Draw खर्च'),
      _entry(now, 'Rewards', 'Buyer Rewards', 350, false, 'Buyer Rewards खर्च'),
      _entry(now, 'Operations', 'Server + Cloud', 4500, false, 'Firebase + Server खर्च'),
      _entry(now, 'Shipping', 'Shiprocket Fees', 2200, false, 'Global Shopping shipping cost'),
      _entry(now, 'Payment Gateway', 'Cashfree Fees', 1200, false, 'Payment gateway charges'),
      _entry(now.subtract(const Duration(days: 1)), 'Product Sales', 'जोशी किराणा', 8500, true, 'Product Sales उत्पन्न'),
      _entry(now.subtract(const Duration(days: 1)), 'Commission', 'Company 10%', 850, true, 'Commission'),
      _entry(now.subtract(const Duration(days: 1)), 'Seller Payment', 'जोशी किराणा', 2500, false, 'Seller Settlement'),
      _entry(now.subtract(const Duration(days: 2)), 'Subscription', 'Franchise Subscription', 3000, true, 'Franchise Subscription'),
      _entry(now.subtract(const Duration(days: 3)), 'CP Payment', 'नागपूर Channel Partner', 900, false, 'CP Payment'),
      _entry(now.subtract(const Duration(days: 5)), 'Product Sales', 'श्री साई मेडिकल', 6500, true, 'Product Sales उत्पन्न'),
      _entry(now.subtract(const Duration(days: 8)), 'Seller Payment', 'श्री साई मेडिकल', 2200, false, 'Seller Settlement'),
      _entry(now.subtract(const Duration(days: 12)), 'Subscription', 'Seller Subscription', 2500, true, 'Subscription उत्पन्न'),
      _entry(now.subtract(const Duration(days: 15)), 'Marketing', 'Social Media Ads', 3500, false, 'Marketing खर्च'),
      _entry(now.subtract(const Duration(days: 18)), 'Rewards', 'Buyer Rewards', 600, false, 'Rewards खर्च'),
    ];
  }

  _AccountingEntry _entry(DateTime date, String category, String name,
      double amount, bool isIncome, String description) {
    return _AccountingEntry(
        date: date,
        category: category,
        name: name,
        amount: amount,
        isIncome: isIncome,
        description: description);
  }

  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  List<_AccountingEntry> get _filteredEntries {
    final now = DateTime.now();
    final today = _dateOnly(now);

    return _entries.where((entry) {
      final entryDate = _dateOnly(entry.date);
      switch (_selectedPeriod) {
        case 'आज':
          return entryDate == today;
        case 'आठवडा':
          final start = today.subtract(Duration(days: today.weekday - 1));
          return !entryDate.isBefore(start) && !entryDate.isAfter(today);
        case 'महिना':
          return entry.date.year == now.year &&
              entry.date.month == now.month;
        case 'Calendar':
          if (_selectedRange == null) return true;
          final start = _dateOnly(_selectedRange!.start);
          final end = _dateOnly(_selectedRange!.end);
          return !entryDate.isBefore(start) && !entryDate.isAfter(end);
        default:
          return true;
      }
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  double get _totalIncome => _filteredEntries
      .where((e) => e.isIncome)
      .fold(0.0, (sum, e) => sum + e.amount);

  double get _totalExpense => _filteredEntries
      .where((e) => !e.isIncome)
      .fold(0.0, (sum, e) => sum + e.amount);

  double get _netIncome => _totalIncome - _totalExpense;

  Map<String, double> get _incomeByCategory {
    final map = <String, double>{};
    for (final e in _filteredEntries.where((e) => e.isIncome)) {
      map[e.category] = (map[e.category] ?? 0) + e.amount;
    }
    return map;
  }

  Map<String, double> get _expenseByCategory {
    final map = <String, double>{};
    for (final e in _filteredEntries.where((e) => !e.isIncome)) {
      map[e.category] = (map[e.category] ?? 0) + e.amount;
    }
    return map;
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  String _formatAmount(double amount) {
    if (amount >= 10000000) return '₹${(amount / 10000000).toStringAsFixed(1)}Cr';
    if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)}L';
    if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(1)}K';
    return '₹${amount.toStringAsFixed(0)}';
  }

  String _formatFull(double amount) {
    final str = amount.toStringAsFixed(0);
    if (str.length <= 3) return '₹$str';
    final last3 = str.substring(str.length - 3);
    final rest = str.substring(0, str.length - 3);
    return '₹${rest.replaceAllMapped(RegExp(r'(\d)(?=(\d{2})+$)'), (m) => '${m[1]},')}$last3';
  }

  Future<void> _pickRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: _selectedRange,
      helpText: 'कालावधी निवडा',
      saveText: 'लागू करा',
    );
    if (picked != null) {
      setState(() {
        _selectedRange = picked;
        _selectedPeriod = 'Calendar';
      });
    }
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Product Sales':
        return Icons.shopping_bag_outlined;
      case 'Commission':
        return Icons.percent;
      case 'Subscription':
        return Icons.card_membership_outlined;
      case 'Advertisement':
      case 'Advertisement Budget':
        return Icons.ads_click_outlined;
      case 'Seller Payment':
        return Icons.store_outlined;
      case 'Franchise Payment':
        return Icons.business_outlined;
      case 'CP Payment':
        return Icons.hub_outlined;
      case 'Promoter Payment':
        return Icons.campaign_outlined;
      case 'Lucky Draw':
        return Icons.emoji_events_outlined;
      case 'Rewards':
        return Icons.card_giftcard_outlined;
      case 'Operations':
        return Icons.cloud_outlined;
      case 'Shipping':
        return Icons.local_shipping_outlined;
      case 'Payment Gateway':
        return Icons.payment;
      case 'Marketing':
        return Icons.campaign_outlined;
      default:
        return Icons.account_balance_wallet_outlined;
    }
  }

  String get _periodLabel {
    if (_selectedPeriod == 'Calendar' && _selectedRange != null) {
      final s = _selectedRange!.start;
      final e = _selectedRange!.end;
      return '${s.day}/${s.month}/${s.year} ते ${e.day}/${e.month}/${e.year}';
    }
    return _selectedPeriod;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        title: const Text('Accounting (हिशोब)'),
      ),
      body: ListView(
        children: [
          _buildPeriodSelector(),
          _buildSummaryCard(),
          _buildGrowthCard(),
          _buildBreakdownSection(),
          _buildTopPerformers(),
          _buildWalletsSection(),
          _buildSettlementSection(),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Text('व्यवहारांची माहिती',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark)),
          ),
          _buildTransactionList(),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Text(
              'टीप: ही माहिती Demo / Mock Data आहे. प्रत्यक्ष Accounting आणि Firestore जोडणी Stage 3 मध्ये होईल.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: AppColors.textLight),
            ),
          ),
        ],
      ),
    );
  }

  // ============ PERIOD SELECTOR ============
  Widget _buildPeriodSelector() {
    final periods = ['आज', 'आठवडा', 'महिना', 'Calendar'];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: periods.map((period) {
          final selected = _selectedPeriod == period;
          return ChoiceChip(
            label: Text(
              period == 'Calendar'
                  ? '📅 ${_selectedRange == null ? 'कालावधी' : _periodLabel}'
                  : period,
              style: TextStyle(fontSize: 12),
            ),
            selected: selected,
            selectedColor: AppColors.primaryBlue,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
                color: selected ? Colors.white : AppColors.textDark,
                fontWeight: FontWeight.w600,
                fontSize: 12),
            onSelected: (_) {
              if (period == 'Calendar') {
                _pickRange();
              } else {
                setState(() => _selectedPeriod = period);
              }
            },
          );
        }).toList(),
      ),
    );
  }

  // ============ SUMMARY ============
  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            colors: [AppColors.royalBlue, AppColors.primaryBlue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Net Company Income',
                  style: TextStyle(color: Colors.white70, fontSize: 13)),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(_periodLabel,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(_formatFull(_netIncome),
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          const Divider(color: Colors.white30),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                  child: _summaryItem('एकूण जमा', _formatAmount(_totalIncome),
                      Icons.arrow_downward, Colors.greenAccent)),
              Expanded(
                  child: _summaryItem('एकूण खर्च', _formatAmount(_totalExpense),
                      Icons.arrow_upward, Colors.orangeAccent)),
            ],
          ),
          const SizedBox(height: 10),
          Text('एकूण ${_filteredEntries.length} व्यवहार',
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _summaryItem(String title, String amount, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Icon(icon, color: color, size: 15),
          const SizedBox(width: 5),
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ]),
        const SizedBox(height: 5),
        Text(amount,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
      ],
    );
  }

  // ============ GROWTH ============
  Widget _buildGrowthCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: _growthTile(
                'या महिन्याची वाढ', '+18.5%', Icons.trending_up, Colors.green),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _growthTile(
                'नवीन ग्राहक', '+124', Icons.people_outline, Colors.blue),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _growthTile(
                'Repeat खरेदी', '32%', Icons.repeat, Colors.orange),
          ),
        ],
      ),
    );
  }

  Widget _growthTile(
      String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(value,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 10, color: AppColors.textLight),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  // ============ BREAKDOWN ============
  Widget _buildBreakdownSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('उत्पन्न व खर्च विभाजन',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 10),
          _breakdownCard('💰 उत्पन्न स्रोत', _incomeByCategory, Colors.green),
          const SizedBox(height: 10),
          _breakdownCard('💸 खर्च विभाग', _expenseByCategory, Colors.orange),
        ],
      ),
    );
  }

  Widget _breakdownCard(
      String title, Map<String, double> data, Color color) {
    if (data.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Text(title,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark)),
      );
    }
    final entries = data.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = data.values.fold(0.0, (a, b) => a + b);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 10),
          ...entries.map((e) {
            final percent = total == 0 ? 0.0 : e.value / total;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(_categoryIcon(e.key), size: 14, color: color),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(e.key,
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600))),
                      Text(_formatAmount(e.value),
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: color)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: percent,
                      minHeight: 6,
                      backgroundColor: color.withValues(alpha: 0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ============ TOP PERFORMERS ============
  Widget _buildTopPerformers() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('🏆 Top Performers',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 10),
          _topPerformersCard('🏆 Top Sellers', _topSellers,
              subtitleKey: 'franchise', valueKey: 'revenue', countKey: 'orders', countLabel: 'ऑर्डर्स'),
          const SizedBox(height: 10),
          _topPerformersCard('🏢 Top Franchise', _topFranchises,
              subtitleKey: 'district', valueKey: 'revenue', countKey: 'sellers', countLabel: 'Sellers'),
          const SizedBox(height: 10),
          _topPerformersCard('🤝 Top Channel Partners', _topCPs,
              subtitleKey: 'district', valueKey: 'revenue', countKey: 'franchises', countLabel: 'Franchise'),
          const SizedBox(height: 10),
          _topPerformersCard('📦 Top Products', _topProducts,
              subtitleKey: 'seller', valueKey: 'revenue', countKey: 'qty', countLabel: 'विकले'),
        ],
      ),
    );
  }

  Widget _topPerformersCard(String title, List<Map<String, dynamic>> items,
      {required String subtitleKey,
      required String valueKey,
      required String countKey,
      required String countLabel}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 8),
          ...items.asMap().entries.map((entry) {
            final i = entry.key;
            final item = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: i == 0
                          ? Colors.amber.shade100
                          : i == 1
                              ? Colors.grey.shade200
                              : i == 2
                                  ? Colors.brown.shade100
                                  : AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text('${i + 1}',
                        style: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['name'],
                            style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        Text('${item[subtitleKey]} • ${item[countKey]} $countLabel',
                            style: const TextStyle(
                                fontSize: 10, color: AppColors.textLight),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  Text(_formatAmount((item[valueKey] as num).toDouble()),
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.successGreen)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ============ WALLETS ============
  Widget _buildWalletsSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('💼 Wallets / Balances',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: _wallets.map((w) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor:
                            (w['color'] as Color).withValues(alpha: 0.12),
                        child: Icon(w['icon'] as IconData,
                            color: w['color'] as Color, size: 16),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(w['name'] as String,
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600)),
                            Text(w['type'] as String,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: AppColors.textLight)),
                          ],
                        ),
                      ),
                      Text(
                          _formatAmount((w['balance'] as num).toDouble()),
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: w['color'] as Color)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ============ SETTLEMENT ============
  Widget _buildSettlementSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('📊 Settlement Status',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 10),
          ..._settlements.map((s) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(s['name'] as String,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.bold)),
                      Text(_formatAmount((s['amount'] as num).toDouble()),
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.successGreen)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _settlementChip('Pending', s['pending'] as int, Colors.orange),
                      const SizedBox(width: 6),
                      _settlementChip('Completed', s['completed'] as int, Colors.green),
                      const SizedBox(width: 6),
                      _settlementChip('Failed', s['failed'] as int, Colors.red),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _settlementChip(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text('$label: $count',
          style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color)),
    );
  }

  // ============ TRANSACTIONS ============
  Widget _buildTransactionList() {
    final entries = _filteredEntries;
    if (entries.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(35),
        child: Column(children: [
          Icon(Icons.receipt_long_outlined, size: 55, color: Colors.grey),
          SizedBox(height: 12),
          Text('या कालावधीमध्ये कोणतेही व्यवहार नाहीत.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textLight, fontSize: 14)),
        ]),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      itemCount: entries.length,
      separatorBuilder: (_, __) => const SizedBox(height: 9),
      itemBuilder: (context, index) {
        final entry = entries[index];
        return InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => _AccountingDetailScreen(entry: entry))),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade200)),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: entry.isIncome
                      ? Colors.green.withValues(alpha: 0.1)
                      : Colors.orange.withValues(alpha: 0.1),
                  child: Icon(_categoryIcon(entry.category),
                      color: entry.isIncome ? Colors.green : Colors.orange,
                      size: 21),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.name,
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      const SizedBox(height: 3),
                      Text(entry.category,
                          style: const TextStyle(
                              fontSize: 11, color: AppColors.textLight)),
                      const SizedBox(height: 3),
                      Text(_formatDate(entry.date),
                          style: const TextStyle(
                              fontSize: 10, color: AppColors.textLight)),
                    ],
                  ),
                ),
                const SizedBox(width: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                        '${entry.isIncome ? '+' : '-'}${_formatAmount(entry.amount)}',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: entry.isIncome
                                ? Colors.green
                                : Colors.red)),
                    const SizedBox(height: 4),
                    const Text('Details →',
                        style: TextStyle(
                            fontSize: 10, color: AppColors.primaryBlue)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AccountingEntry {
  final DateTime date;
  final String category;
  final String name;
  final double amount;
  final bool isIncome;
  final String description;

  const _AccountingEntry({
    required this.date,
    required this.category,
    required this.name,
    required this.amount,
    required this.isIncome,
    required this.description,
  });
}

class _AccountingDetailScreen extends StatelessWidget {
  final _AccountingEntry entry;
  const _AccountingDetailScreen({super.key, required this.entry});

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  @override
  Widget build(BuildContext context) {
    final color = entry.isIncome ? Colors.green : Colors.red;
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: Colors.white,
          title: const Text('Transaction Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                  child: CircleAvatar(
                      radius: 30,
                      backgroundColor: color.withValues(alpha: 0.1),
                      child: Icon(
                          entry.isIncome
                              ? Icons.arrow_downward
                              : Icons.arrow_upward,
                          color: color,
                          size: 30))),
              const SizedBox(height: 16),
              Center(
                  child: Text(
                      '${entry.isIncome ? '+' : '-'}₹${entry.amount.toStringAsFixed(0)}',
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: color))),
              const SizedBox(height: 22),
              const Divider(),
              _detailRow('व्यवहाराचा प्रकार', entry.category),
              _detailRow('नाव', entry.name),
              _detailRow('तारीख', _formatDate(entry.date)),
              _detailRow('प्रकार',
                  entry.isIncome ? 'जमा / Income' : 'खर्च / Expense'),
              const SizedBox(height: 12),
              const Text('Description',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              const SizedBox(height: 6),
              Text(entry.description,
                  style: const TextStyle(
                      color: AppColors.textLight, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              child: Text(title,
                  style: const TextStyle(
                      color: AppColors.textLight, fontSize: 12))),
          Expanded(
              child: Text(value,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12,
                      fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}
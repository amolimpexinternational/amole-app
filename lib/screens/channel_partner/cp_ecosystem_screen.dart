
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class CpEcosystemScreen extends StatelessWidget {
  const CpEcosystemScreen({super.key});

  static const Map<String, int> _globalData = {
    'Buyers': 25000,
    'Sellers': 1250,
    'Promoters': 5000,
    'Channel Partners': 50,
    'Franchise': 200,
  };

  static const List<Map<String, dynamic>> _topSellers = [
    {
      'name': 'Ganesh Kirana Mart',
      'location': 'हडपसर, पुणे',
      'sales': '₹1,85,000',
      'details': '186 Orders',
    },
    {
      'name': 'Raj Electronics',
      'location': 'कोथरूड, पुणे',
      'sales': '₹1,42,000',
      'details': '142 Orders',
    },
    {
      'name': 'Shri Medical',
      'location': 'पिंपरी, पुणे',
      'sales': '₹98,000',
      'details': '98 Orders',
    },
  ];

  static const List<Map<String, dynamic>> _topFranchises = [
    {
      'name': 'हडपसर फ्रँचायझी',
      'location': 'पुणे',
      'sales': '₹4,85,000',
      'details': '24 Sellers',
    },
    {
      'name': 'कोथरूड फ्रँचायझी',
      'location': 'पुणे',
      'sales': '₹3,92,000',
      'details': '20 Sellers',
    },
    {
      'name': 'पिंपरी फ्रँचायझी',
      'location': 'पुणे',
      'sales': '₹3,45,000',
      'details': '17 Sellers',
    },
  ];

  static const List<Map<String, dynamic>> _topChannelPartners = [
    {
      'name': 'Pune Channel Partner',
      'location': 'पुणे विभाग',
      'sales': '₹12,85,000',
      'details': '18 Franchises',
    },
    {
      'name': 'Nashik Channel Partner',
      'location': 'नाशिक विभाग',
      'sales': '₹9,45,000',
      'details': '14 Franchises',
    },
    {
      'name': 'Mumbai Channel Partner',
      'location': 'मुंबई विभाग',
      'sales': '₹8,25,000',
      'details': '12 Franchises',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.white,
        title: const Text(
          'Amole Ecosystem',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEcosystemHierarchy(),
            const SizedBox(height: 24),

            _buildPerformanceReport(),
            const SizedBox(height: 24),

            _buildTopList(
              title: 'TOP SELLER',
              subtitle: 'तुमच्या Network मधील उत्कृष्ट Sellers',
              icon: Icons.storefront_outlined,
              color: AppColors.successGreen,
              items: _topSellers,
            ),
            const SizedBox(height: 24),

            _buildTopList(
              title: 'TOP FRANCHISE',
              subtitle: 'तुमच्या अंतर्गत उत्कृष्ट कामगिरी करणाऱ्या Franchises',
              icon: Icons.business_outlined,
              color: Colors.teal,
              items: _topFranchises,
            ),
            const SizedBox(height: 24),

            _buildTopList(
              title: 'TOP CHANNEL PARTNER',
              subtitle: 'Amole मधील उत्कृष्ट Channel Partners',
              icon: Icons.hub_outlined,
              color: Colors.deepPurple,
              items: _topChannelPartners,
            ),
            const SizedBox(height: 16),

            _buildDemoNote(),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // ECOSYSTEM HIERARCHY
  // =========================================================

  Widget _buildEcosystemHierarchy() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeading(
          'ECOSYSTEM HIERARCHY',
          'Amole App ची संपूर्ण रचना',
          Icons.account_tree_outlined,
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.primaryBlue.withValues(alpha: 0.15),
            ),
          ),
          child: Column(
            children: [
              _buildHierarchyItem(
                icon: Icons.public,
                title: 'Amole App',
                subtitle: 'संपूर्ण Amole Ecosystem',
                color: AppColors.primaryBlue,
                count: 'Global',
              ),
              _buildHierarchyLine(),
              _buildHierarchyItem(
                icon: Icons.hub_outlined,
                title: 'Channel Partners',
                subtitle: 'District Level Network',
                color: Colors.deepPurple,
                count: '${_globalData['Channel Partners']}',
              ),
              _buildHierarchyLine(),
              _buildHierarchyItem(
                icon: Icons.business_outlined,
                title: 'Franchise',
                subtitle: 'Channel Partner अंतर्गत',
                color: Colors.teal,
                count: '${_globalData['Franchise']}',
              ),
              _buildHierarchyLine(),
              _buildHierarchyItem(
                icon: Icons.storefront_outlined,
                title: 'Sellers',
                subtitle: 'Franchise अंतर्गत विक्रेते',
                color: AppColors.successGreen,
                count: '${_globalData['Sellers']}',
              ),
              _buildHierarchyLine(),
              Row(
                children: [
                  Expanded(
                    child: _buildHierarchyItem(
                      icon: Icons.people_outline,
                      title: 'Buyers',
                      subtitle: 'ग्राहक',
                      color: AppColors.primaryBlue,
                      count: '${_globalData['Buyers']}',
                      compact: true,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildHierarchyItem(
                      icon: Icons.campaign_outlined,
                      title: 'Promoters',
                      subtitle: 'प्रचारक',
                      color: AppColors.primaryOrange,
                      count: '${_globalData['Promoters']}',
                      compact: true,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHierarchyLine() {
    return Padding(
      padding: const EdgeInsets.only(left: 25),
      child: Container(
        height: 18,
        width: 2,
        color: AppColors.primaryBlue.withValues(alpha: 0.25),
      ),
    );
  }

  Widget _buildHierarchyItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required String count,
    bool compact = false,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 10 : 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: color.withValues(alpha: 0.18),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: compact ? 17 : 20,
            backgroundColor: color.withValues(alpha: 0.13),
            child: Icon(
              icon,
              color: color,
              size: compact ? 18 : 21,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: compact ? 12 : 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          Text(
            count,
            style: TextStyle(
              fontSize: compact ? 12 : 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // PERFORMANCE REPORT
  // =========================================================

  Widget _buildPerformanceReport() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeading(
          'PERFORMANCE REPORT',
          'तुमच्या Channel Partner Network ची कामगिरी',
          Icons.analytics_outlined,
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.primaryBlue.withValues(alpha: 0.12),
            ),
          ),
          child: Column(
            children: [
              _buildPerformanceRow(
                icon: Icons.business_outlined,
                title: 'एकूण Franchises',
                value: '18',
                color: Colors.teal,
              ),
              const Divider(height: 22),
              _buildPerformanceRow(
                icon: Icons.shopping_bag_outlined,
                title: 'एकूण Orders',
                value: '3,248',
                color: AppColors.primaryBlue,
              ),
              const Divider(height: 22),
              _buildPerformanceRow(
                icon: Icons.currency_rupee,
                title: 'एकूण Sales',
                value: '₹12,82,600',
                color: AppColors.successGreen,
              ),
              const Divider(height: 22),
              _buildPerformanceRow(
                icon: Icons.trending_up,
                title: 'Target Achievement',
                value: '82%',
                color: AppColors.primaryOrange,
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: const LinearProgressIndicator(
                  value: 0.82,
                  minHeight: 9,
                  backgroundColor: Color(0xFFE8EDF3),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.successGreen,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '82% Target पूर्ण',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.successGreen,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceRow({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 21),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textDark,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  // =========================================================
  // TOP SELLER / FRANCHISE / CHANNEL PARTNER
  // =========================================================

  Widget _buildTopList({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required List<Map<String, dynamic>> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeading(title, subtitle, icon),
        const SizedBox(height: 12),
        ...List.generate(
          items.length,
          (index) => _buildRankCard(
            item: items[index],
            rank: index + 1,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildRankCard({
    required Map<String, dynamic> item,
    required int rank,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: color.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 38,
            width: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text(
              '#$rank',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'] as String,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['location'] as String,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['details'] as String,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            item['sales'] as String,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SECTION HEADING
  // =========================================================

  Widget _buildSectionHeading(
    String title,
    String subtitle,
    IconData icon,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppColors.primaryBlue,
          size: 25,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textLight,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =========================================================
  // DEMO NOTE
  // =========================================================

  Widget _buildDemoNote() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.orange.shade100,
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: AppColors.primaryOrange,
            size: 19,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Demo Data: हे आकडे केवळ स्क्रीन तपासण्यासाठी आहेत. Stage 3 मध्ये Firebase मधून Global आणि My Network ची वास्तविक आकडेवारी योग्य परवानग्यांनुसार आणली जाईल.',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.textDark,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/notification_model.dart';
import '../../widgets/notification_list_view.dart';
import 'admin_approvals_screen.dart';
import 'admin_settlement_screen.dart';

class AdminNotificationScreen extends StatelessWidget {
  const AdminNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      NotificationModel(
        id: 'a1',
        icon: Icons.person_add_alt_1_outlined,
        color: Colors.blue,
        title: 'नवीन Joins',
        desc: 'नवीन Buyer, Seller, Franchise किंवा CP प्लॅटफॉर्मवर जोडले गेले आहेत.',
        time: '10 मिनिटांपूर्वी',
        onTap: () => _showNewJoinsSheet(context),
      ),
      NotificationModel(
        id: 'a2',
        icon: Icons.payments_outlined,
        color: Colors.green,
        title: 'Payment Requests',
        desc: 'काही Sellers, Franchise किंवा CP कडून Payment Requests आलेल्या आहेत.',
        time: '20 मिनिटांपूर्वी',
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminSettlementScreen())),
      ),
      NotificationModel(
        id: 'a3',
        icon: Icons.fact_check_outlined,
        color: Colors.orange,
        title: 'Join Requests',
        desc: 'Franchise किंवा Channel Partner कडून नवीन Join Requests Approval साठी आल्या आहेत.',
        time: '35 मिनिटांपूर्वी',
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminApprovalsScreen())),
      ),
      NotificationModel(
        id: 'a4',
        icon: Icons.event_busy_outlined,
        color: Colors.red,
        title: 'Expired Subscriptions',
        desc: 'काही Sellers आणि इतर सदस्यांचे Subscription संपले आहेत.',
        time: '1 तासापूर्वी',
        onTap: () => _showSubscriptionListSheet(context, isExpired: true),
      ),
      NotificationModel(
        id: 'a5',
        icon: Icons.warning_amber_rounded,
        color: Colors.deepOrange,
        title: 'Expiring in 10 Days',
        desc: 'काही सदस्यांचे Subscription १० दिवसांत संपणार आहेत.',
        time: '2 तासांपूर्वी',
        onTap: () => _showSubscriptionListSheet(context, isExpired: false),
      ),
      NotificationModel(
        id: 'a6',
        icon: Icons.shopping_bag_outlined,
        color: Colors.indigo,
        title: 'आजचे Orders',
        desc: 'आज Buyer कडून आलेल्या सर्व Orders ची module-wise माहिती.',
        time: 'आज',
        onTap: () => _showTodayOrdersSheet(context),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text('नोटिफिकेशन'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: NotificationListView(notifications: notifications),
    );
  }

  // === १. New Joins Sheet (प्रोफाइलसह) ===
  void _showNewJoinsSheet(BuildContext context) {
    final joins = [
      {'name': 'गणेश किराणा मार्ट', 'role': 'Seller', 'date': 'आज', 'icon': Icons.store_outlined, 'color': Colors.teal},
      {'name': 'हडपसर फ्रँचाइजी', 'role': 'Franchise', 'date': 'आज', 'icon': Icons.storefront_outlined, 'color': Colors.blue},
      {'name': 'राजेश कुलकर्णी', 'role': 'Channel Partner', 'date': 'उद्या', 'icon': Icons.hub_outlined, 'color': Colors.indigo},
      {'name': 'प्रिया देशमुख', 'role': 'Promoter', 'date': 'उद्या', 'icon': Icons.workspace_premium, 'color': Colors.amber},
    ];

    _showBottomSheet(context, 'नवीन Joins (${joins.length})', ListView.separated(
      shrinkWrap: true,
      itemCount: joins.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (ctx, i) {
        final j = joins[i];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: (j['color'] as Color).withValues(alpha: 0.15),
            child: Icon(j['icon'] as IconData, color: j['color'] as Color),
          ),
          title: Text(j['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('${j['role']} • ${j['date']}'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // TODO: Stage 3 मध्ये प्रोफाइलवर नेईल
            Navigator.pop(ctx);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${j['name']} चे प्रोफाइल Stage 3 मध्ये')));
          },
        );
      },
    ));
  }

  // === २. Expired / Expiring Subscription Sheet ===
  void _showSubscriptionListSheet(BuildContext context, {required bool isExpired}) {
    final members = [
      {'name': 'पाटील किराणा स्टोअर', 'role': 'Seller', 'expiry': '31 Dec 2026', 'status': isExpired ? 'Expired' : '10 दिवस शिल्लक'},
      {'name': 'श्री साई मेडिकल', 'role': 'Seller', 'expiry': '05 Jan 2027', 'status': isExpired ? 'Expired' : '5 दिवस शिल्लक'},
      {'name': 'हडपसर फ्रँचाइजी', 'role': 'Franchise', 'expiry': '15 Jan 2027', 'status': isExpired ? 'Expired' : '8 दिवस शिल्लक'},
      {'name': 'कोथरूड फ्रँचाइजी', 'role': 'Franchise', 'expiry': '20 Dec 2026', 'status': isExpired ? 'Expired' : '2 दिवस शिल्लक'},
    ];

    _showBottomSheet(context, isExpired ? 'Expired Subscriptions' : 'Expiring in 10 Days', ListView.separated(
      shrinkWrap: true,
      itemCount: members.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (ctx, i) {
        final m = members[i];
        return ListTile(
          leading: Icon(
            isExpired ? Icons.error : Icons.warning_amber,
            color: isExpired ? Colors.red : Colors.orange,
          ),
          title: Text(m['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('${m['role']} • Expiry: ${m['expiry']}'),
          trailing: Text(
            m['status'] as String,
            style: TextStyle(
              color: isExpired ? Colors.red : Colors.orange.shade800,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        );
      },
    ));
  }

  // === ३. Today's Orders Sheet (Module-wise) ===
  void _showTodayOrdersSheet(BuildContext context) {
    final moduleOrders = [
      {'name': 'Global Shopping', 'orders': 45, 'icon': Icons.shopping_bag, 'color': Colors.indigo},
      {'name': 'ZatPat', 'orders': 120, 'icon': Icons.bolt, 'color': Colors.orange},
      {'name': 'Hotel Food', 'orders': 80, 'icon': Icons.restaurant, 'color': Colors.red},
      {'name': 'Taxi / Rikshaw', 'orders': 25, 'icon': Icons.local_taxi, 'color': Colors.amber.shade700},
      {'name': 'Parcel Cargo', 'orders': 15, 'icon': Icons.local_shipping, 'color': Colors.brown},
      {'name': "Mom's Miracle", 'orders': 30, 'icon': Icons.child_care, 'color': Colors.pink},
      {'name': 'Services & Repair', 'orders': 10, 'icon': Icons.build, 'color': Colors.blueGrey},
      {'name': 'Jobs', 'orders': 5, 'icon': Icons.work_outline, 'color': Colors.teal},
    ];

    final totalOrders = moduleOrders.fold<int>(0, (sum, m) => sum + (m['orders'] as int));

    _showBottomSheet(context, 'आजचे Orders — एकूण $totalOrders', Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.primaryBlue, AppColors.royalBlue]),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              const Text('एकूण ऑर्डर्स (आज)', style: TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 4),
              Text('$totalOrders', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: moduleOrders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (ctx, i) {
              final m = moduleOrders[i];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: (m['color'] as Color).withValues(alpha: 0.12),
                      child: Icon(m['icon'] as IconData, color: m['color'] as Color, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(m['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
                    Text(
                      '${m['orders']}',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: m['color'] as Color),
                    ),
                    const SizedBox(width: 4),
                    const Text('ऑर्डर्स', style: TextStyle(fontSize: 11, color: AppColors.textLight)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ));
  }

  // === Helper: Common Bottom Sheet ===
  void _showBottomSheet(BuildContext context, String title, Widget content) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (ctx, scrollCtrl) => Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(child: content),
          ],
        ),
      ),
    );
  }
}

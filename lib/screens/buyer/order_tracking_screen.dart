import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../data/buyer_order_history_data.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  // ✅ नवीन: runtime placed orders
  static final List<Map<String, dynamic>> placedOrders = [];

  void _cancelOrder(Map<String, dynamic> order) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('ऑर्डर रद्द करायची?'),
        content: Text('${order['id']} रद्द होईल.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('नको')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.errorRed),
            onPressed: () {
              setState(() {
                order['status'] = 'रद्द (Cancelled)';
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('ऑर्डर रद्द केली'), backgroundColor: Colors.red),
              );
            },
            child: const Text('हो, रद्द', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildPlacedOrderCard(Map<String, dynamic> order) {
    final isCancelled = order['status'] == 'रद्द (Cancelled)';
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isCancelled ? Colors.red.shade200 : Colors.green.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.receipt_long, color: AppColors.primaryBlue, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'ऑर्डर ${order['id']}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: (isCancelled ? Colors.red : Colors.green).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    isCancelled ? 'रद्द' : '${order['status']}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isCancelled ? Colors.red : Colors.green.shade700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('दिनांक: ${order['date']}', style: const TextStyle(fontSize: 12, color: AppColors.textLight)),
            Text('Seller: ${order['seller']}', style: const TextStyle(fontSize: 12, color: AppColors.textDark)),
            const SizedBox(height: 6),
            Text('वस्तू: ${order['items']}', style: const TextStyle(fontSize: 12)),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('एकूण: ₹${order['total']}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                Text('Payment: ${order['payment']}', style: const TextStyle(fontSize: 11, color: AppColors.textLight)),
              ],
            ),
            if (!isCancelled) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _cancelOrder(order),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.errorRed),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: const Text('ऑर्डर रद्द करा', style: TextStyle(color: AppColors.errorRed, fontSize: 12)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text('ऑर्डर ट्रॅकिंग'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ✅ नवीन: placed orders (वर)
          if (placedOrders.isNotEmpty) ...[
            const Text('तुमच्या ऑर्डर्स', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 10),
            ...placedOrders.map(_buildPlacedOrderCard),
            const SizedBox(height: 20),
          ],

          // Demo ऑर्डर्स
          const Text('Demo ऑर्डर्स', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textLight)),
          const SizedBox(height: 8),

          ...BuyerOrderHistoryData.orders.map(
            (order) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('#${order['id']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(
                          order['status'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: order['status'] == 'पूर्ण' ? AppColors.successGreen : AppColors.errorRed,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('दिनांक: ${order['date']}'),
                    Text('Seller: ${order['seller']}'),
                    Text('Products: ${order['items']}'),
                    Text('एकूण: ${order['total']}'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
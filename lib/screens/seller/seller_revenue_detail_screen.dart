import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class SellerRevenueDetailScreen extends StatefulWidget {
  const SellerRevenueDetailScreen({super.key});

  @override
  State<SellerRevenueDetailScreen> createState() =>
      _SellerRevenueDetailScreenState();
}

class _SellerRevenueDetailScreenState
    extends State<SellerRevenueDetailScreen> {

  String filter = "Last 30 Days";
  DateTime? startDate;
  DateTime? endDate;
  String selectedRangeStr = "";

  Widget summaryCard(
      String title,
      String value,
      IconData icon,
      Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: .12),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title),
          ),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          )
        ],
      ),
    );
  }

  Widget paymentTile(
      String date,
      String gross,
      bool settled) {
    return Card(
      child: ListTile(
        leading: Icon(
          settled ? Icons.check_circle : Icons.pending,
          color: settled ? Colors.green : Colors.orange,
        ),
        title: Text(date),
        subtitle: Text("विक्री : $gross"),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              gross,
              style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
            ),
            Text(
              settled ? "मिळाले" : "प्रतीक्षेत",
              style: TextStyle(fontSize: 11, color: settled ? Colors.green : Colors.orange),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ नवीन: Date Range Picker
  Future<void> _pickDateRange() async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(DateTime.now().year - 3),
      lastDate: DateTime.now(),
      initialDateRange: DateTimeRange(
        start: DateTime.now().subtract(const Duration(days: 7)),
        end: DateTime.now(),
      ),
      helpText: 'कालावधी निवडा (Start ते End)',
      saveText: 'लागू करा',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryBlue,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppColors.textDark,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        startDate = picked.start;
        endDate = picked.end;
        selectedRangeStr =
            "${picked.start.day}/${picked.start.month}/${picked.start.year} ते ${picked.end.day}/${picked.end.month}/${picked.end.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text("Wallet & Income"),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            initialValue: filter,
            decoration: const InputDecoration(
              labelText: "Income Period",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: "Last 7 Days",
                child: Text("Last 7 Days"),
              ),
              DropdownMenuItem(
                value: "Last 30 Days",
                child: Text("Last 30 Days"),
              ),
              DropdownMenuItem(
                value: "Custom Date",
                child: Text("Custom Range (X ते Y दिवस)"),
              ),
            ],
            onChanged: (v) async {
              setState(() {
                filter = v!;
                startDate = null;
                endDate = null;
                selectedRangeStr = "";
              });
              if (v == "Custom Date") {
                await _pickDateRange();
              }
            },
          ),

          const SizedBox(height: 12),

          // ✅ निवडलेला कालावधी दाखवणे
          if (filter == "Custom Date" && selectedRangeStr.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.primaryBlue.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, color: AppColors.primaryBlue, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "निवडलेला कालावधी: $selectedRangeStr",
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primaryBlue),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh, size: 18, color: AppColors.primaryBlue),
                      onPressed: _pickDateRange,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      tooltip: 'पुन्हा निवडा',
                    ),
                  ],
                ),
              ),
            ),

          const SizedBox(height: 10),
          summaryCard(
            "माझी कमाई",
            "₹52,000",
            Icons.account_balance_wallet,
            Colors.green,
          ),

          const SizedBox(height: 24),

          const Text(
            "Payment History",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 10),

          paymentTile(
            "04 Jul 2026",
            "₹8,500",
            true,
          ),
          paymentTile(
            "03 Jul 2026",
            "₹12,400",
            true,
          ),
          paymentTile(
            "02 Jul 2026",
            "₹4,800",
            false,
          ),

          const SizedBox(height: 20),

          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Statement Export झाले!'), backgroundColor: Colors.green),
              );
            },
            icon: const Icon(Icons.download),
            label: const Text("Export Statement"),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
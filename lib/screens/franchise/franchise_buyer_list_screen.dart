import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class FranchiseBuyerListScreen extends StatelessWidget {
  const FranchiseBuyerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> buyers = [
      {
        "name": "सचिन जाधव",
        "mobile": "9898989898",
        "pincode": "411001",
        "joined": "05 Jul 2026",
        "orders": "18",
        "spent": "₹4,200"
      },
      {
        "name": "प्रिया देशमुख",
        "mobile": "9797979797",
        "pincode": "411002",
        "joined": "20 Jul 2026",
        "orders": "32",
        "spent": "₹9,800"
      },
      {
        "name": "विकास मोरे",
        "mobile": "9696969696",
        "pincode": "411001",
        "joined": "03 Aug 2026",
        "orders": "7",
        "spent": "₹1,450"
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        title: const Text("Total Buyers"),
      ),
      body: buyers.isEmpty
          ? const Center(
              child: Text(
                "अजून कोणीही बायर लिंक नाही",
                style: TextStyle(color: AppColors.textLight),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: buyers.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final b = buyers[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor:
                            AppColors.primaryOrange.withValues(alpha: 0.1),
                        child: const Icon(
                          Icons.person_outline,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              b["name"]!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: AppColors.textDark,
                              ),
                            ),
                            Text(
                              "📱 ${b["mobile"]}   📍 ${b["pincode"]}",
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textLight,
                              ),
                            ),
                            Text(
                              "सामील: ${b["joined"]}   ऑर्डर्स: ${b["orders"]}   खर्च: ${b["spent"]}",
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

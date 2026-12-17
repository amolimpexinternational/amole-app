import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/product_model.dart';
import 'product_detail_screen.dart';
import 'qr_payment_screen.dart';

class SellerProfileScreen extends StatelessWidget {
  final String sellerName;
  final String category;
  final String? storeId;

  const SellerProfileScreen({
    super.key,
    required this.sellerName,
    required this.category,
    this.storeId,
  });

  Future<Map<String, dynamic>?> _loadProfile() async {
    final id = storeId?.trim() ?? '';
    if (id.isEmpty) return null;

    final snapshot = await FirebaseFirestore.instance
        .collection('sellerProfiles')
        .doc(id)
        .get();
    final data = snapshot.data();

    if (!snapshot.exists ||
        data == null ||
        data['isPublic'] != true ||
        data['isActive'] != true) {
      return null;
    }
    return data;
  }

  Widget _message(String message, {IconData icon = Icons.info_outline}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 42, color: AppColors.textLight),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textDark),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productCard(BuildContext context, ProductModel product) {
    final price = product.sellingPrice;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        width: 145,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.lightGrey),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 100,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: product.image.isNotEmpty
                  ? ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.network(
                        product.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const Icon(
                          Icons.image_not_supported_outlined,
                          color: AppColors.textLight,
                          size: 32,
                        ),
                      ),
                    )
                  : const Icon(
                      Icons.image_outlined,
                      color: AppColors.textLight,
                      size: 32,
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.bold,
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

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: _loadProfile(),
      builder: (context, profileSnapshot) {
        if (profileSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (profileSnapshot.hasError) {
          return Scaffold(
            backgroundColor: AppColors.lightGrey,
            appBar: AppBar(title: const Text('Seller Store')),
            body: _message(
              'Seller Profile लोड करता आले नाही. कृपया पुन्हा प्रयत्न करा.',
              icon: Icons.cloud_off_outlined,
            ),
          );
        }

        final profile = profileSnapshot.data;
        if (profile == null) {
          return Scaffold(
            backgroundColor: AppColors.lightGrey,
            appBar: AppBar(title: const Text('Seller Store')),
            body: _message(
              storeId == null || storeId!.trim().isEmpty
                  ? 'ही Store Link अपूर्ण आहे. कृपया Seller ची पूर्ण लिंक उघडा.'
                  : 'ही Seller Store सध्या उपलब्ध नाही.',
              icon: Icons.store_mall_directory_outlined,
            ),
          );
        }

        final shopName = (profile['shopName'] ?? sellerName).toString();
        final shopCategory = (profile['category'] ?? category).toString();
        final description = (profile['description'] ?? '').toString();
        final city = (profile['city'] ?? '').toString();
        final district = (profile['district'] ?? '').toString();

        return Scaffold(
          backgroundColor: AppColors.lightGrey,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 180,
                pinned: true,
                backgroundColor: AppColors.primaryBlue,
                iconTheme: const IconThemeData(color: AppColors.white),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primaryBlue, AppColors.royalBlue],
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 36,
                            backgroundColor: AppColors.white,
                            backgroundImage:
                                (profile['logoUrl'] ?? '').toString().isNotEmpty
                                    ? NetworkImage(
                                        profile['logoUrl'].toString(),
                                      )
                                    : null,
                            child:
                                (profile['logoUrl'] ?? '').toString().isEmpty
                                    ? const Icon(
                                        Icons.store,
                                        size: 40,
                                        color: AppColors.primaryBlue,
                                      )
                                    : null,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            shopName,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            shopCategory,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => QrPaymentScreen(
                                  sellerName: shopName,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.qr_code, size: 18),
                          label: const Text('QR Pay करा'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.cyan,
                            foregroundColor: AppColors.textDark,
                          ),
                        ),
                      ),
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        const Text(
                          'माहिती',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          description,
                          style: const TextStyle(
                            color: AppColors.textDark,
                            fontSize: 14,
                          ),
                        ),
                      ],
                      if (city.isNotEmpty || district.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 18,
                              color: AppColors.textLight,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              [city, district]
                                  .where((value) => value.isNotEmpty)
                                  .join(', '),
                              style: const TextStyle(
                                color: AppColors.textDark,
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 20),
                      const Text(
                        'Products',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 170,
                        child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                          stream: FirebaseFirestore.instance
                              .collection('products')
                              .where('sellerId', isEqualTo: storeId)
                              .where('isActive', isEqualTo: true)
                              .snapshots(),
                          builder: (context, productsSnapshot) {
                            if (productsSnapshot.hasError) {
                              return _message(
                                'Products लोड करता आले नाहीत.',
                                icon: Icons.cloud_off_outlined,
                              );
                            }
                            if (!productsSnapshot.hasData) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            final products = productsSnapshot.data!.docs
                                .map(
                                  (doc) => ProductModel.fromMap(
                                    doc.data(),
                                    doc.id,
                                  ),
                                )
                                .toList();

                            if (products.isEmpty) {
                              return _message(
                                'या Store मध्ये सध्या Active Products नाहीत.',
                                icon: Icons.inventory_2_outlined,
                              );
                            }

                            return ListView(
                              scrollDirection: Axis.horizontal,
                              children: products
                                  .map(
                                    (product) =>
                                        _productCard(context, product),
                                  )
                                  .toList(),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../data/buyer_shopping_data.dart';
import '../../data/product_database.dart';
import '../../models/product_model.dart';

class PromoterCatalogScreen extends StatefulWidget {
  const PromoterCatalogScreen({super.key});

  @override
  State<PromoterCatalogScreen> createState() => _PromoterCatalogScreenState();
}

class _PromoterCatalogScreenState extends State<PromoterCatalogScreen> {
  final List<ProductModel> _catalog = [];

  void _addProduct(ProductModel p) {
    if (_catalog.length >= 50) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('कमाल ५० प्रॉडक्ट्स!'), backgroundColor: Colors.red),
      );
      return;
    }
    if (_catalog.any((e) => e.id == p.id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('हा प्रॉडक्ट आधीच जोडलेला आहे'), backgroundColor: Colors.orange),
      );
      return;
    }
    setState(() => _catalog.add(p));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${p.name} जोडले!'), backgroundColor: Colors.green),
    );
  }

  void _removeProduct(ProductModel p) {
    setState(() => _catalog.removeWhere((e) => e.id == p.id));
  }

  void _shareProduct(ProductModel p) {
    final link = 'https://amole.in/product/${p.id}?ref=AMOLE-P123';
    Clipboard.setData(ClipboardData(text: link));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${p.name} लिंक कॉपी झाली!'), backgroundColor: Colors.green),
    );
  }

  void _shareFullCatalog() {
    final link = 'https://amole.in/promoter/AMOLE-P123';
    Clipboard.setData(ClipboardData(text: link));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('संपूर्ण कॅटलॉग लिंक कॉपी झाली:\n$link'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showAddProductSheet() {
    final available = ProductDatabase.products
        .where((p) => p.isActive && p.stock > 0)
        .where((p) => !_catalog.any((e) => e.id == p.id))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (ctx, scrollCtrl) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.add_shopping_cart, color: AppColors.primaryBlue),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text('कॅटलॉगमध्ये प्रॉडक्ट जोडा', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: available.isEmpty
                  ? const Center(child: Text('कोणतेही प्रॉडक्ट उपलब्ध नाही'))
                  : ListView.builder(
                      controller: scrollCtrl,
                      itemCount: available.length,
                      itemBuilder: (ctx, i) {
                        final p = available[i];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColors.primaryBlue.withValues(alpha: 0.1),
                            child: const Icon(Icons.shopping_bag, color: AppColors.primaryBlue),
                          ),
                          title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text('₹${p.sellingPrice.toStringAsFixed(0)} • ${p.sellerName}'),
                          trailing: IconButton(
                            icon: const Icon(Icons.add_circle, color: Colors.green),
                            onPressed: () {
                              _addProduct(p);
                              Navigator.pop(ctx);
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        title: const Text('प्रमोटर कॅटलॉग'),
        actions: [
          if (_catalog.isNotEmpty)
            IconButton(
              tooltip: 'संपूर्ण कॅटलॉग शेअर करा',
              icon: const Icon(Icons.share),
              onPressed: _shareFullCatalog,
            ),
        ],
      ),
      floatingActionButton: _catalog.length >= 50
          ? null
          : FloatingActionButton.extended(
              onPressed: _showAddProductSheet,
              backgroundColor: AppColors.primaryBlue,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('प्रॉडक्ट जोडा', style: TextStyle(color: Colors.white)),
            ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('एकूण प्रॉडक्ट्स', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('${_catalog.length} / 50', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
              ],
            ),
          ),
          if (_catalog.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _shareFullCatalog,
                  icon: const Icon(Icons.share, color: Colors.white),
                  label: const Text('संपूर्ण कॅटलॉग शेअर करा', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ),
          Expanded(
            child: _catalog.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Text(
                        'कॅटलॉग रिकामा आहे.\n\n"प्रॉडक्ट जोडा" वर क्लिक करून प्रॉडक्ट्स जोडा.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textLight),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _catalog.length,
                    itemBuilder: (ctx, i) {
                      final p = _catalog[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 56, height: 56,
                              decoration: BoxDecoration(color: AppColors.lightGrey, borderRadius: BorderRadius.circular(8)),
                              child: const Icon(Icons.shopping_bag, color: AppColors.primaryBlue),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                  const SizedBox(height: 2),
                                  Text('₹${p.sellingPrice.toStringAsFixed(0)} • ${p.sellerName}', style: const TextStyle(fontSize: 11, color: AppColors.textLight)),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Share',
                              icon: const Icon(Icons.share, color: Colors.green),
                              onPressed: () => _shareProduct(p),
                            ),
                            IconButton(
                              tooltip: 'Delete',
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              onPressed: () => _removeProduct(p),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

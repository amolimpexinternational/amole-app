import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../data/product_database.dart';
import '../../models/product_model.dart';

class EditProductScreen extends StatefulWidget {
  final ProductModel product;
  const EditProductScreen({super.key, required this.product});
  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _mrpCtrl; // ग्राहकाची किंमत
  late final TextEditingController _stockCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _keywordsCtrl;
  late String _category;

  // ✅ नवीन: Promoter Commission (5%) — फिक्स, फक्त Admin बदलू शकतो
  static const double _promoterCommissionPercent = 5.0;

  final List<String> _categories = [
    'GR','FV','DA','BK','RS','MD','EL','CF','JW','BP','ED','AU','CH','AG','FS','HS','OT','KD'
  ];
  final Map<String,String> _catNames = {
    'GR':'किराणा','FV':'फळे व भाजीपाला','DA':'दुग्धजन्य','BK':'बेकरी',
    'RS':'हॉटेल/रेस्टराँ','MD':'मेडिकल','EL':'इलेक्ट्रॉनिक्स','CF':'कपडे',
    'JW':'दागिने','BP':'ब्युटी','ED':'शिक्षण','AU':'वाहन','CH':'बांधकाम',
    'AG':'शेती','FS':'आर्थिक','HS':'गृहसेवा','KD':'लहान मुले','OT':'इतर'
  };

  // ✅ ग्राहकाची किंमत (हे सेलर बदलू शकतो)
  double get customerPrice => double.tryParse(_mrpCtrl.text) ?? 0;

  // ✅ तुम्हाला मिळणारे (Seller Price) — ग्राहक किंमतीतून 5% वजा करून
  double get sellerPrice {
    final commission = customerPrice * _promoterCommissionPercent / 100;
    return customerPrice - commission;
  }

  // ✅ Discount (%) — जुना discount आणि नवीन किंमत यातील फरक
  double get discountPercent {
    if (widget.product.mrp <= 0) return 0;
    return ((widget.product.mrp - customerPrice) / widget.product.mrp * 100).clamp(0, 100);
  }

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _nameCtrl = TextEditingController(text: p.name);
    // ✅ MRP च्या जागी sellingPrice वापर (जे ग्राहकाला दिसते)
    _mrpCtrl = TextEditingController(text: p.sellingPrice.toStringAsFixed(0));
    _stockCtrl = TextEditingController(text: p.stock.toString());
    _descCtrl = TextEditingController(text: p.description);
    _keywordsCtrl = TextEditingController(text: p.keywords);
    _category = _categories.contains(p.category) ? p.category : 'OT';
  }

  @override
  void dispose() {
    _nameCtrl.dispose(); _mrpCtrl.dispose();
    _stockCtrl.dispose(); _descCtrl.dispose(); _keywordsCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (_nameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product नाव आवश्यक आहे'), backgroundColor: Colors.red));
      return;
    }
    if (customerPrice <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ग्राहकाची किंमत आवश्यक आहे'), backgroundColor: Colors.red));
      return;
    }

    final updated = ProductModel(
      id: widget.product.id,
      name: _nameCtrl.text.trim(),
      mrp: widget.product.mrp, // जुना MRP तसाच ठेव (फक्त प्रदर्शनासाठी)
      discount: discountPercent, // ✅ आपोआप मोजलेला discount
      stock: int.tryParse(_stockCtrl.text) ?? 0,
      category: _category,
      description: _descCtrl.text.trim(),
      keywords: _keywordsCtrl.text.trim(),
      isActive: widget.product.isActive,
      isReturnable: widget.product.isReturnable,
      deliveryAvailable: widget.product.deliveryAvailable,
      image: widget.product.image,
    );
    ProductDatabase.updateProduct(updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Product Update झाला! ✅'), backgroundColor: Colors.green));
    Navigator.pop(context);
  }

  Widget _field(String label, TextEditingController ctrl,
      {TextInputType kb = TextInputType.text, int maxLines = 1, String? hint, bool readOnly = false}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: ctrl,
        keyboardType: kb,
        maxLines: maxLines,
        readOnly: readOnly,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: label, hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2)),
          filled: true, fillColor: readOnly ? AppColors.lightGrey : Colors.white,
        ),
      ),
    );

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 10),
    child: Row(children: [
      Container(width: 4, height: 18,
        decoration: BoxDecoration(color: AppColors.primaryBlue, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 8),
      Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text('Product Edit करा'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('Save', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('Product माहिती'),
          _field('Product नाव', _nameCtrl, hint: 'उदा: Organic Mango'),
          _field('Description', _descCtrl, maxLines: 3, hint: 'Product बद्दल सांगा...'),
          _field('Search Keywords', _keywordsCtrl, hint: 'उदा: mango, आंबा, फळे'),

          _sectionTitle('Category'),
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300)),
            child: DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
              items: _categories.map((c) =>
                DropdownMenuItem(value: c, child: Text(_catNames[c] ?? c))).toList(),
              onChanged: (v) => setState(() => _category = v!),
            ),
          ),

          // ✅ किंमत आणि Stock (नवीन नियम)
          _sectionTitle('किंमत आणि Stock'),
          _field('ग्राहकाची किंमत (₹)', _mrpCtrl, kb: TextInputType.number, hint: 'ग्राहकाला हे दिसेल'),
          
          // ✅ तुम्हाला मिळणारे (आपोआप मोजले जाते)
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.successGreen.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.successGreen.withValues(alpha: 0.3))),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Row(children: [
                Icon(Icons.account_balance_wallet, size: 18, color: AppColors.successGreen),
                SizedBox(width: 6),
                Text('तुम्हाला मिळणारे:', style: TextStyle(fontSize: 13, color: AppColors.textDark, fontWeight: FontWeight.w600)),
              ]),
              Text('₹${sellerPrice.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.successGreen)),
            ]),
          ),

          // ✅ Promoter Commission (फक्त माहिती)
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.orange.shade200)),
            child: Row(children: [
              Icon(Icons.info_outline, size: 16, color: Colors.orange.shade800),
              const SizedBox(width: 6),
              Expanded(child: Text(
                'Promoter Commission: $_promoterCommissionPercent% (Admin द्वारे निर्धारित)',
                style: TextStyle(fontSize: 11, color: Colors.orange.shade900))),
            ]),
          ),

          // ✅ Discount (आपोआप मोजले जाते)
          if (widget.product.mrp > 0 && customerPrice > 0 && customerPrice < widget.product.mrp)
            Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red.shade200)),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Row(children: [
                  Icon(Icons.local_offer, size: 18, color: Colors.red),
                  SizedBox(width: 6),
                  Text('Discount:', style: TextStyle(fontSize: 13, color: AppColors.textDark, fontWeight: FontWeight.w600)),
                ]),
                Text('${discountPercent.toStringAsFixed(0)}% OFF',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
              ]),
            ),

          _field('Stock (किती शिल्लक)', _stockCtrl, kb: TextInputType.number),

          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity, height: 52,
            child: ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Text('Product Save करा',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

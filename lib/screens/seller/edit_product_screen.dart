import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../constants/app_colors.dart';
import '../../data/product_database.dart';
import '../../models/product_model.dart';
import '../../services/product_service.dart';

class EditProductScreen extends StatefulWidget {
  final ProductModel product;
  const EditProductScreen({super.key, required this.product});
  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _customerPriceCtrl;
  late final TextEditingController _sellerPriceCtrl;
  late final TextEditingController _stockCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _keywordsCtrl;
  late String _category;

  bool _promoterOn = false; // Product मधील सध्याची स्थिती initState मध्ये घेतली जाते.
  bool _isSaving = false;

  static const double _companyPercent = 10.0;
  static const double _promoterPercent = 5.0;

  final List<String> _categories = [
    'GR','FV','DA','BK','RS','MD','EL','CF','JW','BP','ED','AU','CH','AG','FS','HS','OT','KD'
  ];
  final Map<String,String> _catNames = {
    'GR':'किराणा','FV':'फळे व भाजीपाला','DA':'दुग्धजन्य','BK':'बेकरी',
    'RS':'हॉटेल/रेस्टराँ','MD':'मेडिकल','EL':'इलेक्ट्रॉनिक्स','CF':'कपडे',
    'JW':'दागिने','BP':'ब्युटी','ED':'शिक्षण','AU':'वाहन','CH':'बांधकाम',
    'AG':'शेती','FS':'आर्थिक','HS':'गृहसेवा','KD':'लहान मुले','OT':'इतर'
  };

  double get customerPrice => double.tryParse(_customerPriceCtrl.text) ?? 0;
  double get sellerPrice => double.tryParse(_sellerPriceCtrl.text) ?? 0;

  // Company 10% + Promoter 5% (if ON)
  double get totalCommissionPercent =>
      _companyPercent + (_promoterOn ? _promoterPercent : 0);

  double get totalCommissionAmount =>
      customerPrice * totalCommissionPercent / 100;

  // ग्राहक किंमत बदलली → तुम्हाला मिळणारे आपोआप
  void _onCustomerPriceChanged(String _) {
    if (customerPrice > 0) {
      final newSellerPrice = customerPrice - totalCommissionAmount;
      _sellerPriceCtrl.text = newSellerPrice.clamp(0, double.infinity).toStringAsFixed(0);
    }
    setState(() {});
  }

  // तुम्हाला मिळणारे बदललं → ग्राहक किंमत आपोआप
  void _onSellerPriceChanged(String _) {
    if (sellerPrice > 0 && totalCommissionPercent < 100) {
      final newCustomerPrice = sellerPrice / (1 - totalCommissionPercent / 100);
      _customerPriceCtrl.text = newCustomerPrice.toStringAsFixed(0);
    }
    setState(() {});
  }

  // Promoter ON/OFF बदलला → पुन्हा हिशोब
  void _onPromoterToggle(bool v) {
    setState(() {
      _promoterOn = v;
      if (customerPrice > 0) {
        final newSellerPrice = customerPrice - totalCommissionAmount;
        _sellerPriceCtrl.text = newSellerPrice.clamp(0, double.infinity).toStringAsFixed(0);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _promoterOn = p.isPromoterAdd;
    _nameCtrl = TextEditingController(text: p.name);
    // जुना sellingPrice = ग्राहक किंमत
    _customerPriceCtrl = TextEditingController(text: p.sellingPrice.toStringAsFixed(0));
    _stockCtrl = TextEditingController(text: p.stock.toString());
    _descCtrl = TextEditingController(text: p.description);
    _keywordsCtrl = TextEditingController(text: p.keywords);
    _category = _categories.contains(p.category) ? p.category : 'OT';
    // तुम्हाला मिळणारे initial
    final initial = p.sellingPrice - (p.sellingPrice * totalCommissionPercent / 100);
    _sellerPriceCtrl = TextEditingController(text: initial.toStringAsFixed(0));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _customerPriceCtrl.dispose();
    _sellerPriceCtrl.dispose();
    _stockCtrl.dispose();
    _descCtrl.dispose();
    _keywordsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;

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

    setState(() => _isSaving = true);

    try {
      final oldProduct = widget.product;
      // ग्राहक किंमत ही Product ची sellingPrice आहे. जुना discount कायम ठेवून MRP मोजतो.
      final safeDiscount = oldProduct.discount.clamp(0.0, 99.99);
      final updatedMrp = customerPrice / (1 - safeDiscount / 100);

      final updated = oldProduct.copyWith(
        name: _nameCtrl.text.trim(),
        mrp: updatedMrp,
        discount: safeDiscount,
        stock: int.tryParse(_stockCtrl.text) ?? 0,
        category: _category,
        description: _descCtrl.text.trim(),
        keywords: _keywordsCtrl.text.trim(),
        isPromoterAdd: _promoterOn,
      );

      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        await ProductService().updateProduct(updated.id, updated.toMap());
      }

      // Demo/local list सुद्धा अद्ययावत ठेवतो.
      ProductDatabase.updateProduct(updated);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(currentUser != null
              ? 'Product Firestore मध्ये Update झाला! ✅'
              : 'Demo Product Update झाला!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Product Update झाला नाही: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Widget _field(String label, TextEditingController ctrl,
      {TextInputType kb = TextInputType.text, int maxLines = 1, String? hint, ValueChanged<String>? onChanged, bool readOnly = false}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: ctrl,
        keyboardType: kb,
        maxLines: maxLines,
        readOnly: readOnly,
        onChanged: onChanged ?? (_) => setState(() {}),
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
            onPressed: _isSaving ? null : _save,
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

          _sectionTitle('किंमत आणि Stock'),

          // ✅ Promoter Commission ON/OFF
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Promoter Commission (5%)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      Text('ON केल्यास ग्राहक किंमतीतून 5% वजा होईल', style: TextStyle(fontSize: 10, color: AppColors.textLight)),
                    ],
                  ),
                ),
                Switch(
                  value: _promoterOn,
                  onChanged: _onPromoterToggle,
                  activeThumbColor: AppColors.successGreen,
                ),
              ],
            ),
          ),

          _field('ग्राहकाची किंमत (₹)', _customerPriceCtrl,
              kb: TextInputType.number,
              hint: 'ग्राहकाला हे दिसेल',
              onChanged: _onCustomerPriceChanged),

          _field('तुम्हाला मिळणारे (₹)', _sellerPriceCtrl,
              kb: TextInputType.number,
              hint: 'Company 10% + Promoter 5% वजा करून',
              onChanged: _onSellerPriceChanged),

          // ✅ हिशोब summary
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.primaryBlue.withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('हिशोब', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primaryBlue)),
                const SizedBox(height: 8),
                _calcRow('ग्राहक किंमत', '₹${customerPrice.toStringAsFixed(0)}', AppColors.textDark),
                _calcRow('Company Commission (10%)', '− ₹${(customerPrice * _companyPercent / 100).toStringAsFixed(0)}', Colors.red),
                if (_promoterOn)
                  _calcRow('Promoter (5%)', '− ₹${(customerPrice * _promoterPercent / 100).toStringAsFixed(0)}', Colors.orange),
                const Divider(),
                _calcRow('तुम्हाला मिळणारे', '₹${sellerPrice.toStringAsFixed(0)}', AppColors.successGreen, bold: true),
              ],
            ),
          ),

          _field('Stock (किती शिल्लक)', _stockCtrl, kb: TextInputType.number),

          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity, height: 52,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: Text(_isSaving ? 'सेव्ह होत आहे...' : 'Product Save करा',
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _calcRow(String label, String value, Color color, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: AppColors.textLight, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontSize: bold ? 15 : 13, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import '../../constants/app_colors.dart';
import '../../data/product_database.dart';
import '../../models/product_model.dart';
import '../../services/product_service.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});
  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _nameCtrl = TextEditingController();
  final _mrpCtrl = TextEditingController();
  final _discountCtrl = TextEditingController(text: '0');
  final _stockCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _keywordsCtrl = TextEditingController();

  String _category = 'GR';
  bool _promoterAdd = false;
  bool _isSaving = false;

  File? _mainImage;
  final List<File> _extraImages = [];

  // ✅ Category नुसार dynamic fields
  final Map<String, Map<String, String>> _specValues = {};

  // Category नुसार कोणती fields दाखवायची
  final Map<String, List<String>> _categoryFields = {
    'GR': ['वजन', 'एक्सपायरी', 'ब्रँड'],
    'FV': ['वजन', 'ताजेपणा', 'उत्पत्ती'],
    'DA': ['वजन', 'एक्सपायरी', 'ब्रँड'],
    'BK': ['वजन', 'एक्सपायरी', 'प्रकार'],
    'RS': ['प्रकार', 'व्हेज/नॉनव्हेज', 'प्रमाण'],
    'MD': ['ब्रँड', 'एक्सपायरी', 'प्रकार'],
    'EL': ['ब्रँड', 'वॉरंटी', 'मॉडेल', 'रंग'],
    'CF': ['साईज', 'रंग', 'मटेरियल', 'ब्रँड'],
    'JW': ['मटेरियल', 'वजन', 'डिझाईन'],
    'BP': ['ब्रँड', 'प्रकार', 'एक्सपायरी'],
    'ED': ['प्रकार', 'स्तर'],
    'AU': ['ब्रँड', 'मॉडेल', 'वर्ष'],
    'CH': ['प्रकार', 'गुणवत्ता', 'प्रमाण'],
    'AG': ['प्रकार', 'प्रमाण', 'हंगाम'],
    'FS': ['प्रकार', 'कालावधी'],
    'HS': ['प्रकार', 'कालावधी'],
    'KD': ['वयोगट', 'ब्रँड', 'साईज'],
    'OT': ['प्रकार', 'तपशील'],
  };

  final Map<String, String> _catNames = {
    'GR':'किराणा','FV':'फळे व भाजीपाला','DA':'दुग्धजन्य','BK':'बेकरी',
    'RS':'हॉटेल/रेस्टराँ','MD':'मेडिकल','EL':'इलेक्ट्रॉनिक्स','CF':'कपडे',
    'JW':'दागिने','BP':'ब्युटी','ED':'शिक्षण','AU':'वाहन','CH':'बांधकाम',
    'AG':'शेती','FS':'आर्थिक','HS':'गृहसेवा','KD':'लहान मुले','OT':'इतर'
  };

  // ✅ Photo categories
  final List<String> _multiPhotoCategories = ['CF', 'JW', 'EL'];

  double get mrp => double.tryParse(_mrpCtrl.text) ?? 0;
  double get discount => double.tryParse(_discountCtrl.text) ?? 0;
  double get sellingPrice => mrp - (mrp * discount / 100);
  double get companyComm => sellingPrice * 0.10;
  double get promoterComm => _promoterAdd ? (sellingPrice * 0.05) : 0;
  double get netIncome => sellingPrice - companyComm - promoterComm;

  bool _isPickingImage = false;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _recoverLostImage();
  }

  Future<void> _recoverLostImage() async {
    try {
      final response = await _imagePicker.retrieveLostData();
      if (response.isEmpty || response.files == null || response.files!.isEmpty) {
        return;
      }
      final file = File(response.files!.first.path);
      final size = await file.length();
      if (size > _maxOriginalImageBytes) return;
      if (!mounted) return;
      setState(() => _mainImage = file);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('निवडलेला फोटो परत मिळवला. Crop करायचा असल्यास Crop बटण दाबा.')),
      );
    } catch (_) {
      // Picker मधून परत आलेला फोटो recover झाला नाही तर स्क्रीन चालू ठेवायची.
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose(); _mrpCtrl.dispose(); _discountCtrl.dispose();
    _stockCtrl.dispose(); _descCtrl.dispose(); _keywordsCtrl.dispose();
    super.dispose();
  }

  static const int _maxOriginalImageBytes = 5 * 1024 * 1024;
  static const int _targetImageBytes = 200 * 1024;
  static const int _maxCompressedImageBytes = 500 * 1024;

  Future<File> _compressProductImage(File imageFile) async {
    final dimensions = [1600, 1280, 1024];
    final qualities = [85, 75, 65, 55, 45];
    List<int>? bestBytes;

    for (final dimension in dimensions) {
      for (final quality in qualities) {
        final compressed = await FlutterImageCompress.compressWithFile(
          imageFile.path,
          minWidth: dimension,
          minHeight: dimension,
          quality: quality,
          format: CompressFormat.jpeg,
          keepExif: false,
        );

        if (compressed == null || compressed.isEmpty) continue;

        if (bestBytes == null || compressed.length < bestBytes.length) {
          bestBytes = compressed;
        }

        if (compressed.length <= _targetImageBytes) {
          final output = File(
            '${Directory.systemTemp.path}/amole_product_${DateTime.now().microsecondsSinceEpoch}.jpg',
          );
          await output.writeAsBytes(compressed, flush: true);
          return output;
        }
      }
    }

    if (bestBytes == null || bestBytes.isEmpty) {
      throw Exception('फोटो Compress करता आला नाही. दुसरा फोटो निवडा.');
    }

    if (bestBytes.length > _maxCompressedImageBytes) {
      throw Exception(
        'फोटो 500 KB पेक्षा कमी करता आला नाही. कृपया कमी आकाराचा किंवा वेगळा फोटो निवडा.',
      );
    }

    final output = File(
      '${Directory.systemTemp.path}/amole_product_${DateTime.now().microsecondsSinceEpoch}.jpg',
    );
    await output.writeAsBytes(bestBytes, flush: true);
    return output;
  }

  Future<void> _pickImage(ImageSource source, bool isMain) async {
    if (_isPickingImage || (!isMain && _extraImages.length >= 4)) return;

    setState(() => _isPickingImage = true);
    try {
      final img = await _imagePicker.pickImage(
        source: source,
        maxWidth: 2400,
        maxHeight: 2400,
        imageQuality: 95,
      );
      if (img == null) return;

      final selectedFile = File(img.path);
      final originalSize = await selectedFile.length();
      if (originalSize > _maxOriginalImageBytes) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('मूळ फोटो 5 MB पेक्षा मोठा आहे. कृपया 5 MB पेक्षा लहान फोटो निवडा.'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (!mounted) return;
      setState(() {
        if (isMain) {
          _mainImage = selectedFile;
        } else if (_extraImages.length < 4) {
          _extraImages.add(selectedFile);
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('फोटो निवडला. आता हवा असल्यास Crop करा.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('फोटो निवडता आला नाही: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) setState(() => _isPickingImage = false);
    }
  }

  Future<void> _cropSelectedImage(bool isMain, {int? extraIndex}) async {
    final selectedFile = isMain
        ? _mainImage
        : (extraIndex != null && extraIndex < _extraImages.length
            ? _extraImages[extraIndex]
            : null);
    if (selectedFile == null || _isPickingImage) return;

    setState(() => _isPickingImage = true);
    try {
      final cropped = await ImageCropper().cropImage(
        sourcePath: selectedFile.path,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'फोटो Crop करा',
            toolbarColor: AppColors.primaryBlue,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
          ),
          IOSUiSettings(title: 'फोटो Crop करा'),
        ],
      );

      // Crop रद्द केल्यास आधी निवडलेला फोटो तसाच ठेवायचा.
      if (cropped == null) return;

      final compressedFile = await _compressProductImage(File(cropped.path));
      final finalSize = await compressedFile.length();
      if (!mounted) return;

      setState(() {
        if (isMain) {
          _mainImage = compressedFile;
        } else if (extraIndex != null && extraIndex < _extraImages.length) {
          _extraImages[extraIndex] = compressedFile;
        }
      });

      final sizeKb = (finalSize / 1024).ceil();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            sizeKb <= 200
                ? 'फोटो Crop आणि Compress झाला: $sizeKb KB'
                : 'फोटो Compress झाला: $sizeKb KB (200 KB लक्ष्य; 500 KB मर्यादा)',
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('फोटो Crop/Compress करता आला नाही: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) setState(() => _isPickingImage = false);
    }
  }

  void _showImageOptions(bool isMain) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) => SafeArea(child: Wrap(children: [
        ListTile(leading: const Icon(Icons.photo_library_outlined), title: const Text('Gallery'),
          onTap: () { Navigator.pop(ctx); _pickImage(ImageSource.gallery, isMain); }),
        ListTile(leading: const Icon(Icons.camera_alt_outlined), title: const Text('Camera'),
          onTap: () { Navigator.pop(ctx); _pickImage(ImageSource.camera, isMain); }),
      ])),
    );
  }

  Future<void> _save() async {
    if (_isSaving) return;

    if (_nameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Product नाव आवश्यक आहे'), backgroundColor: Colors.red));
      return;
    }
    if (mrp <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('MRP टाका'), backgroundColor: Colors.red));
      return;
    }

    setState(() => _isSaving = true);

    try {
      // ✅ Specs description मध्ये जोड
      String finalDesc = _descCtrl.text.trim();
      final specs = _specValues[_category] ?? {};
      if (specs.isNotEmpty) {
        final specLines = specs.entries
            .where((e) => e.value.trim().isNotEmpty)
            .map((e) => '${e.key}: ${e.value}')
            .join('\n');
        if (specLines.isNotEmpty) {
          finalDesc = finalDesc.isEmpty ? specLines : '$finalDesc\n\n$specLines';
        }
      }

      final currentUser = FirebaseAuth.instance.currentUser;

      final p = ProductModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        sellerId: currentUser?.uid ?? '',
        name: _nameCtrl.text.trim(),
        mrp: mrp,
        discount: discount,
        stock: int.tryParse(_stockCtrl.text) ?? 0,
        category: _category,
        description: finalDesc,
        keywords: _keywordsCtrl.text.trim(),
        isActive: true,
        isReturnable: true,
        deliveryAvailable: false,
        isPromoterAdd: _promoterAdd,
      );

      if (currentUser != null) {
        // Firebase Login असल्यास Product प्रत्यक्ष Firestore मध्ये सेव्ह होईल.
        await ProductService().addProduct(p.toMap());
      }

      // जुनी Local Demo सुविधा कायम ठेवली आहे.
      ProductDatabase.addProduct(p);

      if (!mounted) return;

      final message = currentUser != null
          ? 'Product Firestore मध्ये सेव्ह झाला! ✅'
          : 'Demo Product जोडला! Firebase Login नसल्यामुळे Firestore मध्ये सेव्ह झाला नाही.';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: currentUser != null ? Colors.green : Colors.orange,
          duration: const Duration(seconds: 4),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Product Firestore मध्ये सेव्ह झाला नाही: $e'),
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

  Widget _field(String label, TextEditingController ctrl, {TextInputType kb = TextInputType.text, int maxLines = 1, String? hint, ValueChanged<String>? onChanged}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: ctrl,
        keyboardType: kb,
        maxLines: maxLines,
        onChanged: onChanged ?? (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: label, hintText: hint,
          filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2)),
        ),
      ),
    );

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 10),
    child: Row(children: [
      Container(width: 4, height: 18, decoration: BoxDecoration(color: AppColors.primaryBlue, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 8),
      Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
    ]),
  );

  // ✅ Category नुसार dynamic fields
  Widget _buildCategorySpecs() {
    final fields = _categoryFields[_category] ?? [];
    if (fields.isEmpty) return const SizedBox.shrink();

    final categorySpecs = _specValues.putIfAbsent(_category, () => {});
    for (final f in fields) {
      categorySpecs.putIfAbsent(f, () => '');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('${_catNames[_category]} तपशील'),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.primaryBlue.withValues(alpha: 0.15)),
          ),
          child: Column(
            children: fields.map((f) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TextField(
                  controller: TextEditingController(text: categorySpecs[f])
                    ..selection = TextSelection.collapsed(offset: categorySpecs[f]!.length),
                  onChanged: (v) {
                    setState(() => categorySpecs[f] = v);
                  },
                  decoration: InputDecoration(
                    labelText: f,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    isDense: true,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMultiPhoto = _multiPhotoCategories.contains(_category);

    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        title: const Text('नवीन Product टाका'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        actions: [
          TextButton(onPressed: _isSaving ? null : _save, child: const Text('Save', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('Category निवडा'),
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade300)),
            child: DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12)),
              items: _catNames.entries.map((e) => DropdownMenuItem(value: e.key, child: Text(e.value))).toList(),
              onChanged: (v) => setState(() { _category = v!; _specValues[_category] ??= {}; }),
            ),
          ),

          // ✅ Category नुसार Dynamic Fields
          _buildCategorySpecs(),

          _sectionTitle('फोटो'),
          Center(
            child: GestureDetector(
              onTap: _isPickingImage ? null : () => _showImageOptions(true),
              child: Container(
                width: 110, height: 110,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.primaryBlue.withValues(alpha: 0.3), width: 2)),
                child: _mainImage != null
                  ? ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.file(_mainImage!, fit: BoxFit.cover))
                  : const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.add_photo_alternate_outlined, color: AppColors.primaryBlue, size: 36),
                      SizedBox(height: 6),
                      Text('मुख्य फोटो', style: TextStyle(color: AppColors.primaryBlue, fontSize: 12)),
                    ]),
              ),
            ),
          ),
          if (_mainImage != null) ...[
            const SizedBox(height: 8),
            Center(
              child: OutlinedButton.icon(
                onPressed: _isPickingImage ? null : () => _cropSelectedImage(true),
                icon: const Icon(Icons.crop),
                label: const Text('फोटो Crop करा (ऐच्छिक)'),
              ),
            ),
          ],
          if (isMultiPhoto) ...[
            const SizedBox(height: 16),
            const Text('अजून ४ फोटो जोडा (ऐच्छिक)', style: TextStyle(fontSize: 12, color: AppColors.textLight)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) {
                return GestureDetector(
                  onTap: () {
                    if (_isPickingImage) return;
                    if (index < _extraImages.length) {
                      _cropSelectedImage(false, extraIndex: index);
                    } else {
                      _showImageOptions(false);
                    }
                  },
                  child: Container(
                    width: 65, height: 65,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade300)),
                    child: index < _extraImages.length
                      ? Stack(children: [
                          ClipRRect(borderRadius: BorderRadius.circular(9), child: Image.file(_extraImages[index], fit: BoxFit.cover, width: 65, height: 65)),
                          Positioned(top: 0, right: 0,
                            child: GestureDetector(
                              onTap: () => setState(() => _extraImages.removeAt(index)),
                              child: const CircleAvatar(radius: 8, backgroundColor: Colors.red, child: Icon(Icons.close, size: 10, color: Colors.white)),
                            ),
                          ),
                        ])
                      : const Icon(Icons.add, color: AppColors.textLight),
                  ),
                );
              }),
            ),
          ],

          _sectionTitle('Product माहिती'),
          _field('Product नाव *', _nameCtrl, hint: 'उदा: Organic Mango'),
          _field('Description', _descCtrl, maxLines: 3, hint: 'Product बद्दल सांगा...'),
          _field('Search Keywords', _keywordsCtrl, hint: 'उदा: mango, आंबा, फळे'),

          _sectionTitle('किंमत आणि Stock'),
          Row(children: [
            Expanded(child: _field('MRP (₹) *', _mrpCtrl, kb: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: _field('Discount (%)', _discountCtrl, kb: TextInputType.number)),
          ]),

          if (mrp > 0) ...[
            Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.primaryBlue.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.primaryBlue.withValues(alpha: 0.2))),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('ग्राहकाला दिसणारी किंमत:', style: TextStyle(fontSize: 13, color: AppColors.textDark)),
                  Text('₹${sellingPrice.toStringAsFixed(0)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                ]),
                const Divider(),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('कंपनी कमिशन (१०%):', style: TextStyle(fontSize: 12, color: AppColors.textLight)),
                  Text('- ₹${companyComm.toStringAsFixed(0)}', style: const TextStyle(fontSize: 13, color: Colors.red)),
                ]),
                if (_promoterAdd) ...[
                  const SizedBox(height: 4),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text('प्रमोटर कमिशन (५%):', style: TextStyle(fontSize: 12, color: AppColors.textLight)),
                    Text('- ₹${promoterComm.toStringAsFixed(0)}', style: const TextStyle(fontSize: 13, color: Colors.red)),
                  ]),
                ],
                const Divider(),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('तुम्हाला मिळणारी रक्कम:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  Text('₹${netIncome.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.successGreen)),
                ]),
              ]),
            ),
          ],

          _field('Stock (किती शिल्लक) *', _stockCtrl, kb: TextInputType.number),

          // ✅ फक्त Promoter toggle (Settings काढलं)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade200)),
            child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('प्रमोटर जोड (Promoter Add)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                Text('प्रमोटरला ५% कमिशन मिळेल', style: TextStyle(fontSize: 11, color: AppColors.textLight)),
              ])),
              Switch(value: _promoterAdd, onChanged: (v) => setState(() => _promoterAdd = v), activeThumbColor: AppColors.primaryBlue),
            ]),
          ),

          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity, height: 52,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _save,
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: Text(_isSaving ? 'सेव्ह होत आहे...' : 'Product जोडा', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

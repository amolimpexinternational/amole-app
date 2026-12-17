class ProductModel {
  final String id;
  final String sellerId;
  String name;
  double mrp;
  double discount;
  int stock;
  String category;
  String description;
  String keywords;
  bool isActive;
  bool isReturnable;
  bool deliveryAvailable;
  bool isPromoterAdd;

  // नवीन फील्ड्स
  String brand;
  String sellerName;
  String image;
  List<String> images;
  double productWeight;
  String weightUnit;
  double shippingWeight;
  double packageLength;
  double packageWidth;
  double packageHeight;
  String dimensionUnit;
  String sku;
  int minimumOrderQty;
  int packageCount;
  double volumetricWeight;
  bool amoleDelivery;
  bool sellerSelfDelivery;
  bool courierDelivery;
  bool localDelivery;
  bool interCityDelivery;
  String processingTime;
  bool fragile;
  bool liquid;
  bool perishable;
  bool oversized;
  bool codEligible;
  bool reversePickup;
  Map<String, dynamic> attributes;

  ProductModel({
    required this.id,
    this.sellerId = '',
    required this.name,
    required this.mrp,
    required this.discount,
    required this.stock,
    required this.category,
    required this.description,
    required this.keywords,
    this.isActive = true,
    this.isReturnable = true,
    this.deliveryAvailable = false,
    this.isPromoterAdd = false,
    this.brand = '',
    this.sellerName = '',
    this.image = '',
    this.images = const [],
    this.productWeight = 0,
    this.weightUnit = 'kg',
    this.shippingWeight = 0,
    this.packageLength = 0,
    this.packageWidth = 0,
    this.packageHeight = 0,
    this.dimensionUnit = 'cm',
    this.sku = '',
    this.minimumOrderQty = 1,
    this.packageCount = 1,
    this.volumetricWeight = 0,
    this.amoleDelivery = true,
    this.sellerSelfDelivery = false,
    this.courierDelivery = true,
    this.localDelivery = true,
    this.interCityDelivery = true,
    this.processingTime = '1-2 दिवस',
    this.fragile = false,
    this.liquid = false,
    this.perishable = false,
    this.oversized = false,
    this.codEligible = true,
    this.reversePickup = true,
    this.attributes = const {},
  });

  // ✅ किंमत मोजण्यासाठी
  double get sellingPrice => mrp - (mrp * discount / 100);

  // ✅ फायरबेसमध्ये सेव्ह करण्यासाठी (Dart Object -> Map)
  Map<String, dynamic> toMap() {
    return {
      'sellerId': sellerId,
      'name': name,
      'mrp': mrp,
      'discount': discount,
      'stock': stock,
      'category': category,
      'description': description,
      'keywords': keywords,
      'isActive': isActive,
      'isReturnable': isReturnable,
      'deliveryAvailable': deliveryAvailable,
      'isPromoterAdd': isPromoterAdd,
      'brand': brand,
      'sellerName': sellerName,
      'image': image,
      'images': images,
      'productWeight': productWeight,
      'weightUnit': weightUnit,
      'shippingWeight': shippingWeight,
      'packageLength': packageLength,
      'packageWidth': packageWidth,
      'packageHeight': packageHeight,
      'dimensionUnit': dimensionUnit,
      'sku': sku,
      'minimumOrderQty': minimumOrderQty,
      'packageCount': packageCount,
      'volumetricWeight': volumetricWeight,
      'amoleDelivery': amoleDelivery,
      'sellerSelfDelivery': sellerSelfDelivery,
      'courierDelivery': courierDelivery,
      'localDelivery': localDelivery,
      'interCityDelivery': interCityDelivery,
      'processingTime': processingTime,
      'fragile': fragile,
      'liquid': liquid,
      'perishable': perishable,
      'oversized': oversized,
      'codEligible': codEligible,
      'reversePickup': reversePickup,
      'attributes': attributes,
      // 'id' इथे ठेवत नाही कारण Firestore स्वतःच ID तयार करतो
    };
  }

  // ✅ फायरबेसमधून डेटा आणण्यासाठी (Map -> Dart Object)
  factory ProductModel.fromMap(Map<String, dynamic> map, String documentId) {
    return ProductModel(
      id: documentId,
      sellerId: map['sellerId'] ?? '',
      name: map['name'] ?? '',
      mrp: (map['mrp'] as num?)?.toDouble() ?? 0.0,
      discount: (map['discount'] as num?)?.toDouble() ?? 0.0,
      stock: (map['stock'] as num?)?.toInt() ?? 0,
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      keywords: map['keywords'] ?? '',
      isActive: map['isActive'] ?? true,
      isReturnable: map['isReturnable'] ?? true,
      deliveryAvailable: map['deliveryAvailable'] ?? false,
      isPromoterAdd: map['isPromoterAdd'] ?? false,
      brand: map['brand'] ?? '',
      sellerName: map['sellerName'] ?? '',
      image: map['image'] ?? '',
      images: map['images'] is List
          ? List<String>.from(map['images'] as List)
          : (map['image'] is String && (map['image'] as String).isNotEmpty
              ? <String>[map['image'] as String]
              : <String>[]),
      productWeight: (map['productWeight'] as num?)?.toDouble() ?? 0.0,
      weightUnit: map['weightUnit'] ?? 'kg',
      shippingWeight: (map['shippingWeight'] as num?)?.toDouble() ?? 0.0,
      packageLength: (map['packageLength'] as num?)?.toDouble() ?? 0.0,
      packageWidth: (map['packageWidth'] as num?)?.toDouble() ?? 0.0,
      packageHeight: (map['packageHeight'] as num?)?.toDouble() ?? 0.0,
      dimensionUnit: map['dimensionUnit'] ?? 'cm',
      sku: map['sku'] ?? '',
      minimumOrderQty: (map['minimumOrderQty'] as num?)?.toInt() ?? 1,
      packageCount: (map['packageCount'] as num?)?.toInt() ?? 1,
      volumetricWeight: (map['volumetricWeight'] as num?)?.toDouble() ?? 0.0,
      amoleDelivery: map['amoleDelivery'] ?? true,
      sellerSelfDelivery: map['sellerSelfDelivery'] ?? false,
      courierDelivery: map['courierDelivery'] ?? true,
      localDelivery: map['localDelivery'] ?? true,
      interCityDelivery: map['interCityDelivery'] ?? true,
      processingTime: map['processingTime'] ?? '1-2 दिवस',
      fragile: map['fragile'] ?? false,
      liquid: map['liquid'] ?? false,
      perishable: map['perishable'] ?? false,
      oversized: map['oversized'] ?? false,
      codEligible: map['codEligible'] ?? true,
      reversePickup: map['reversePickup'] ?? true,
      attributes: map['attributes'] is Map
          ? Map<String, dynamic>.from(map['attributes'] as Map)
          : <String, dynamic>{},
    );
  }

  // ✅ प्रॉडक्ट अपडेट करताना जुना डेटा ठेवून फक्त बदललेला डेटा अपडेट करण्यासाठी
  ProductModel copyWith({
    String? id,
    String? sellerId,
    String? name,
    double? mrp,
    double? discount,
    int? stock,
    String? category,
    String? description,
    String? keywords,
    bool? isActive,
    bool? isReturnable,
    bool? deliveryAvailable,
    bool? isPromoterAdd,
    String? brand,
    String? sellerName,
    String? image,
    List<String>? images,
    double? productWeight,
    String? weightUnit,
    double? shippingWeight,
    double? packageLength,
    double? packageWidth,
    double? packageHeight,
    String? dimensionUnit,
    String? sku,
    int? minimumOrderQty,
    int? packageCount,
    double? volumetricWeight,
    bool? amoleDelivery,
    bool? sellerSelfDelivery,
    bool? courierDelivery,
    bool? localDelivery,
    bool? interCityDelivery,
    String? processingTime,
    bool? fragile,
    bool? liquid,
    bool? perishable,
    bool? oversized,
    bool? codEligible,
    bool? reversePickup,
    Map<String, dynamic>? attributes,
  }) {
    return ProductModel(
      id: id ?? this.id,
      sellerId: sellerId ?? this.sellerId,
      name: name ?? this.name,
      mrp: mrp ?? this.mrp,
      discount: discount ?? this.discount,
      stock: stock ?? this.stock,
      category: category ?? this.category,
      description: description ?? this.description,
      keywords: keywords ?? this.keywords,
      isActive: isActive ?? this.isActive,
      isReturnable: isReturnable ?? this.isReturnable,
      deliveryAvailable: deliveryAvailable ?? this.deliveryAvailable,
      isPromoterAdd: isPromoterAdd ?? this.isPromoterAdd,
      brand: brand ?? this.brand,
      sellerName: sellerName ?? this.sellerName,
      image: image ?? this.image,
      images: images ?? this.images,
      productWeight: productWeight ?? this.productWeight,
      weightUnit: weightUnit ?? this.weightUnit,
      shippingWeight: shippingWeight ?? this.shippingWeight,
      packageLength: packageLength ?? this.packageLength,
      packageWidth: packageWidth ?? this.packageWidth,
      packageHeight: packageHeight ?? this.packageHeight,
      dimensionUnit: dimensionUnit ?? this.dimensionUnit,
      sku: sku ?? this.sku,
      minimumOrderQty: minimumOrderQty ?? this.minimumOrderQty,
      packageCount: packageCount ?? this.packageCount,
      volumetricWeight: volumetricWeight ?? this.volumetricWeight,
      amoleDelivery: amoleDelivery ?? this.amoleDelivery,
      sellerSelfDelivery: sellerSelfDelivery ?? this.sellerSelfDelivery,
      courierDelivery: courierDelivery ?? this.courierDelivery,
      localDelivery: localDelivery ?? this.localDelivery,
      interCityDelivery: interCityDelivery ?? this.interCityDelivery,
      processingTime: processingTime ?? this.processingTime,
      fragile: fragile ?? this.fragile,
      liquid: liquid ?? this.liquid,
      perishable: perishable ?? this.perishable,
      oversized: oversized ?? this.oversized,
      codEligible: codEligible ?? this.codEligible,
      reversePickup: reversePickup ?? this.reversePickup,
      attributes: attributes ?? this.attributes,
    );
  }
}
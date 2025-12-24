class ProductModel {
  final String id;
  final String titleEn;
  final String titleAr;
  final String brand;
  final String manufacturer;
  final String modelNumber;
  final String skuNumber;
  final String barcode;
  final String category;
  final String condition;
  final double costPrice;
  final double sellingPrice;
  final double discount;
  final int stockQuantity;
  final int lowStockWarning;
  final String descriptionEn;
  final String descriptionAr;
  final String? image; 
  final List<String> images;
  final List<String> pdfAttachments;
  final List<String> features;
  
  // Specs
  final String? processor;
  final String? ram;
  final String? storage;
  final String? screenSize;
  final String? graphicsCard;
  final String? battery;
  final String? operatingSystem;
  
  // Shipping
  final double? weight;
  final double? length;
  final double? width;
  final double? height;
  final String? boxType;
  
  // Additional
  final String? warranty;
  final String? countryOfOrigin;

  bool isHidden;

  ProductModel({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.brand,
    required this.manufacturer,
    required this.modelNumber,
    required this.skuNumber,
    required this.barcode,
    required this.category,
    required this.condition,
    required this.costPrice,
    required this.sellingPrice,
    required this.discount,
    required this.stockQuantity,
    required this.lowStockWarning,
    required this.descriptionEn,
    required this.descriptionAr,
    this.image,
    this.images = const [],
    this.pdfAttachments = const [],
    this.features = const [],
    this.processor,
    this.ram,
    this.storage,
    this.screenSize,
    this.graphicsCard,
    this.battery,
    this.operatingSystem,
    this.weight,
    this.length,
    this.width,
    this.height,
    this.boxType,
    this.warranty,
    this.countryOfOrigin,
    this.isHidden = false,
  });

  ProductModel copyWith({
    String? id,
    String? titleEn,
    String? titleAr,
    String? brand,
    String? manufacturer,
    String? modelNumber,
    String? skuNumber,
    String? barcode,
    String? category,
    String? condition,
    double? costPrice,
    double? sellingPrice,
    double? discount,
    int? stockQuantity,
    int? lowStockWarning,
    String? descriptionEn,
    String? descriptionAr,
    String? image,
    List<String>? images,
    List<String>? pdfAttachments,
    List<String>? features,
    String? processor,
    String? ram,
    String? storage,
    String? screenSize,
    String? graphicsCard,
    String? battery,
    String? operatingSystem,
    double? weight,
    double? length,
    double? width,
    double? height,
    String? boxType,
    String? warranty,
    String? countryOfOrigin,
    bool? isHidden,
  }) {
    return ProductModel(
      id: id ?? this.id,
      titleEn: titleEn ?? this.titleEn,
      titleAr: titleAr ?? this.titleAr,
      brand: brand ?? this.brand,
      manufacturer: manufacturer ?? this.manufacturer,
      modelNumber: modelNumber ?? this.modelNumber,
      skuNumber: skuNumber ?? this.skuNumber,
      barcode: barcode ?? this.barcode,
      category: category ?? this.category,
      condition: condition ?? this.condition,
      costPrice: costPrice ?? this.costPrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      discount: discount ?? this.discount,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      lowStockWarning: lowStockWarning ?? this.lowStockWarning,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      image: image ?? this.image,
      images: images ?? this.images,
      pdfAttachments: pdfAttachments ?? this.pdfAttachments,
      features: features ?? this.features,
      processor: processor ?? this.processor,
      ram: ram ?? this.ram,
      storage: storage ?? this.storage,
      screenSize: screenSize ?? this.screenSize,
      graphicsCard: graphicsCard ?? this.graphicsCard,
      battery: battery ?? this.battery,
      operatingSystem: operatingSystem ?? this.operatingSystem,
      weight: weight ?? this.weight,
      length: length ?? this.length,
      width: width ?? this.width,
      height: height ?? this.height,
      boxType: boxType ?? this.boxType,
      warranty: warranty ?? this.warranty,
      countryOfOrigin: countryOfOrigin ?? this.countryOfOrigin,
      isHidden: isHidden ?? this.isHidden,
    );
  }
}
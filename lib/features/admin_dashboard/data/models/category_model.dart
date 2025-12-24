
class CategoryModel {
  final String id;
  final String nameEn;
  final String nameAr;
  final String descriptionEn;
  final String descriptionAr;
  final String icon;
  final bool isVisible;
  final bool isShared;
  final String ownerId;

  CategoryModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.icon,
    required this.isVisible,
    required this.isShared,
    required this.ownerId,
  });

  CategoryModel copyWith({
    String? id,
    String? nameEn,
    String? nameAr,
    String? descriptionEn,
    String? descriptionAr,
    String? icon,
    bool? isVisible,
    bool? isShared,
    String? ownerId,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameAr: nameAr ?? this.nameAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      icon: icon ?? this.icon,
      isVisible: isVisible ?? this.isVisible,
      isShared: isShared ?? this.isShared,
      ownerId: ownerId ?? this.ownerId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nameEn': nameEn,
      'nameAr': nameAr,
      'descriptionEn': descriptionEn,
      'descriptionAr': descriptionAr,
      'icon': icon,
      'isVisible': isVisible,
      'isShared': isShared,
      'ownerId': ownerId,
    };
  }

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      nameEn: json['nameEn'] ?? '',
      nameAr: json['nameAr'] ?? '',
      descriptionEn: json['descriptionEn'] ?? '',
      descriptionAr: json['descriptionAr'] ?? '',
      icon: json['icon'] ?? '',
      isVisible: json['isVisible'] ?? true,
      isShared: json['isShared'] ?? false,
      ownerId: json['ownerId'] ?? '',
    );
  }
}

import 'package:flutter/material.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<MarketCategory> categories;
  final List<MarketSeller> sellers;
  final List<MarketProduct> products;
  final MarketStats stats;

  HomeLoaded({
    required this.categories,
    required this.sellers,
    required this.products,
    required this.stats,
  });
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}

// ================= MODELS =================

// ✅ Category (شيلنا productCount)
class MarketCategory {
  final int id;
  final String name;
  final IconData icon;

  MarketCategory({
    required this.id,
    required this.name,
    required this.icon,
  });
}

// ✅ Seller (شيلنا productCount + rating)
class MarketSeller {
  final int id;
  final String name;
  final Color baseColor;
  final double rating;
  final int reviewCount;

  MarketSeller({
    required this.id,
    required this.name,
    required this.baseColor,
    required this.rating,
    required this.reviewCount,
  });
}

class MarketProduct {
  final int id;
  final String name;
  final double price;
  final int categoryId;
  final int sellerId;
  final String image;
  final String brand;
  final double rating;
  final int reviewCount;
  final bool isNew;

  final String? description;
  final Map<String, String>? specifications;

  MarketProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.categoryId,
    required this.sellerId,
    required this.image,
    required this.brand,
    required this.rating,
    required this.reviewCount,
    required this.isNew,
    this.description,
    this.specifications,
  });
}

class MarketStats {
  final int totalProducts;
  final int trustedSellers;
  final double rating;
  final int categoriesCount;

  MarketStats({
    required this.totalProducts,
    required this.trustedSellers,
    required this.rating,
    required this.categoriesCount,
  });
}
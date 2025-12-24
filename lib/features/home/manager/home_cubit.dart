import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial()) {
    getHomeData();
  }
  List<MarketProduct> products = [];
  List<MarketCategory> categories = [];
  List<MarketSeller> sellers = [];

  MarketCategory? selectedCategory;

  void getHomeData() {
    emit(HomeLoading());

    Future.delayed(const Duration(milliseconds: 500), () {

      // ================= CATEGORIES =================
      categories = [
        MarketCategory(id: 1, name: 'Laptops', icon: Icons.laptop),
        MarketCategory(id: 2, name: 'Accessories', icon: Icons.headphones),
        MarketCategory(id: 3, name: 'Keyboards & Mice', icon: Icons.keyboard),
        MarketCategory(id: 4, name: 'Tools', icon: Icons.build),
        MarketCategory(id: 5, name: 'Power Tools', icon: Icons.electrical_services),
      ];

      // ================= SELLERS =================
      sellers = [
        MarketSeller(id: 1, name: 'Tech Haven', baseColor: const Color(0xFF00BFA5), rating: 4.8, reviewCount: 120),
        MarketSeller(id: 2, name: 'Accessory World', baseColor: const Color(0xFFFF9100), rating: 4.8, reviewCount: 120),
        MarketSeller(id: 3, name: 'Tools Master', baseColor: const Color(0xFF00E676), rating: 4.8, reviewCount: 120),
      ];

      // ================= PRODUCTS =================
      products = [
        MarketProduct(
          id: 1,
          name: 'MacBook Pro M2',
          price: 52000,
          categoryId: 1,
          sellerId: 1,
          image: 'https://i.imgur.com/kb9JZpG.png',
          brand: 'Apple',
          rating: 4.9,
          reviewCount: 120,
          isNew: true,
        ),
        MarketProduct(
          id: 2,
          name: 'Dell XPS 13',
          price: 41000,
          categoryId: 1,
          sellerId: 1,
          image: 'https://i.imgur.com/N7rlQYt.png',
          brand: 'Dell',
          rating: 4.7,
          reviewCount: 80,
          isNew: false,
        ),
        MarketProduct(
          id: 3,
          name: 'MX Master 3 Mouse',
          price: 990,
          categoryId: 2,
          sellerId: 2,
          image: 'https://i.imgur.com/2yaf2wb.png',
          brand: 'Logitech',
          rating: 4.8,
          reviewCount: 45,
          isNew: true,
        ),
        MarketProduct(
          id: 4,
          name: 'Gaming Headset',
          price: 1500,
          categoryId: 2,
          sellerId: 2,
          image: 'https://i.imgur.com/3ZQ3Z9G.png',
          brand: 'HyperX',
          rating: 4.6,
          reviewCount: 60,
          isNew: false,
        ),
        MarketProduct(
          id: 5,
          name: 'Mechanical Keyboard RGB',
          price: 129.00,
          categoryId: 3,
          sellerId: 2,
          image: 'https://i.imgur.com/Z6XGZ7P.png',
          brand: 'Corsair',
          rating: 4.5,
          reviewCount: 70,
          isNew: true,
          description: "RGB mechanical gaming keyboard",
          specifications: {
            "Type": "Mechanical",
            "Switches": "Cherry MX Red",
            "RGB": "Yes"
          },
        ),
        MarketProduct(
          id: 6,
          name: 'Hammer',
          price: 300,
          categoryId: 4,
          sellerId: 3,
          image: 'https://i.imgur.com/jyq5F3K.png',
          brand: 'Stanley',
          rating: 4.3,
          reviewCount: 20,
          isNew: false,
        ),
        MarketProduct(
          id: 7,
          name: 'Screwdriver Set',
          price: 150,
          categoryId: 4,
          sellerId: 3,
          image: 'https://i.imgur.com/4YQZ1Zg.png',
          brand: 'Bosch',
          rating: 4.4,
          reviewCount: 30,
          isNew: false,
        ),
        MarketProduct(
          id: 8,
          name: 'Drill Machine',
          price: 3500,
          categoryId: 5,
          sellerId: 3,
          image: 'https://i.imgur.com/6pKZ8pP.png',
          brand: 'Makita',
          rating: 4.7,
          reviewCount: 55,
          isNew: true,
        ),
      ];

      emit(HomeLoaded(
        categories: categories,
        sellers: sellers,
        products: products,
        stats: _buildStats(),
      ));
    });
  }

  // ================= FILTER =================
  void selectCategory(MarketCategory category) {
    if (selectedCategory?.id == category.id) {
      selectedCategory = null;
    } else {
      selectedCategory = category;
    }

    emit(HomeLoaded(
      categories: categories,
      sellers: sellers,
      products: products,
      stats: _buildStats(),
    ));
  }

  List<MarketProduct> get filteredProducts {
    if (selectedCategory == null) return products;

    return products
        .where((p) => p.categoryId == selectedCategory!.id)
        .toList();
  }

  // ================= COUNTS =================
  int getCategoryCount(int categoryId) {
    return products.where((p) => p.categoryId == categoryId).length;
  }

  int getSellerProductCount(int sellerId) {
    return products.where((p) => p.sellerId == sellerId).length;
  }

  double getSellerRating(int sellerId) {
    final sellerProducts =
    products.where((p) => p.sellerId == sellerId).toList();

    if (sellerProducts.isEmpty) return 0;

    final total =
    sellerProducts.fold<double>(0, (sum, p) => sum + p.rating);

    return total / sellerProducts.length;
  }


  MarketStats _buildStats() {
    return MarketStats(
      totalProducts: products.length,
      trustedSellers: sellers.length,
      rating: products.isEmpty
          ? 0
          : products
          .map((e) => e.rating)
          .reduce((a, b) => a + b) /
          products.length,
      categoriesCount: categories.length,
    );
  }
}
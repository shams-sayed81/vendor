import 'package:flutter_bloc/flutter_bloc.dart';
import '../../manager/home_state.dart';

abstract class SellerState {}

class SellerInitial extends SellerState {}

class SellerLoading extends SellerState {}

class SellerLoaded extends SellerState {
  final MarketSeller seller;
  final List<MarketProduct> products;
  final List<MarketCategory> categories;
  final MarketCategory? selectedCategory;

  SellerLoaded({
    required this.seller,
    required this.products,
    required this.categories,
    this.selectedCategory,
  });
}

class SellerError extends SellerState {
  final String message;
  SellerError(this.message);
}

class SellerCubit extends Cubit<SellerState> {
  final List<MarketProduct> allMarketProducts;
  final List<MarketCategory> allMarketCategories;
  final List<MarketSeller> allMarketSellers;

  SellerCubit({
    required this.allMarketProducts,
    required this.allMarketCategories,
    required this.allMarketSellers,
  }) : super(SellerInitial());

  void fetchSellerDetails(int sellerId) {
    emit(SellerLoading());
    
    try {
      final seller = allMarketSellers.firstWhere((s) => s.id == sellerId);
      final sellerProducts = allMarketProducts.where((p) => p.sellerId == sellerId).toList();
      
      // Derive categories from seller products
      final sellerCategoryIds = sellerProducts.map((p) => p.categoryId).toSet();
      final sellerCategories = allMarketCategories.where((c) => sellerCategoryIds.contains(c.id)).toList();

      emit(SellerLoaded(
        seller: seller,
        products: sellerProducts,
        categories: sellerCategories,
      ));
    } catch (e) {
      emit(SellerError("Seller not found"));
    }
  }

  void filterByCategory(MarketCategory? category) {
    if (state is SellerLoaded) {
      final currentState = state as SellerLoaded;
      
      emit(SellerLoaded(
        seller: currentState.seller,
        products: currentState.products,
        categories: currentState.categories,
        selectedCategory: category,
      ));
    }
  }
}

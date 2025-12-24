import 'package:flutter_bloc/flutter_bloc.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(const FavoritesState());

  void toggleFavorite(int productId) {
    final currentFavorites = Set<int>.from(state.favoriteProductIds);
    
    if (currentFavorites.contains(productId)) {
      currentFavorites.remove(productId);
    } else {
      currentFavorites.add(productId);
    }

    emit(state.copyWith(favoriteProductIds: currentFavorites));
  }

  bool isFavorite(int productId) {
    return state.favoriteProductIds.contains(productId);
  }
}

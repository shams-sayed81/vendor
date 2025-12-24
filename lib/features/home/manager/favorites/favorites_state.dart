part of 'favorites_cubit.dart';

class FavoritesState {
  final Set<int> favoriteProductIds;

  const FavoritesState({
    this.favoriteProductIds = const {},
  });

  FavoritesState copyWith({
    Set<int>? favoriteProductIds,
  }) {
    return FavoritesState(
      favoriteProductIds: favoriteProductIds ?? this.favoriteProductIds,
    );
  }
}

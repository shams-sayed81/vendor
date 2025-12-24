part of 'product_cubit.dart';

@immutable
sealed class ProductState {}

final class ProductInitial extends ProductState {}
class ProductsLoading extends ProductState {}

class ProductsSuccess extends ProductState {
  final List<ProductModel> products;

  ProductsSuccess(this.products);
}

class ProductsError extends ProductState {}

class ProductAddedSuccess extends ProductState {}
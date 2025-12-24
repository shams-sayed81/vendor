import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/cart_model.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  List<CartItemModel> _cartItems = [];

  void getCartItems() async {
    emit(CartLoading());
    // Simulate fetching data
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (_cartItems.isEmpty) {
      emit(CartEmpty());
    } else {
      _calculateAndEmit();
    }
  }

  void addItem(CartItemModel item) {
    final index = _cartItems.indexWhere((i) => i.id == item.id);
    if (index != -1) {
      _cartItems[index] = _cartItems[index].copyWith(
        quantity: _cartItems[index].quantity + 1,
      );
    } else {
      _cartItems.add(item);
    }
    _calculateAndEmit();
  }

  void updateQuantity(int id, int delta) {
    final index = _cartItems.indexWhere((i) => i.id == id);
    if (index != -1) {
      final newQuantity = _cartItems[index].quantity + delta;
      if (newQuantity > 0) {
        _cartItems[index] = _cartItems[index].copyWith(quantity: newQuantity);
      } else {
        _cartItems.removeAt(index);
      }
      
      if (_cartItems.isEmpty) {
        emit(CartEmpty());
      } else {
        _calculateAndEmit();
      }
    }
  }

  void removeItem(int id) {
    _cartItems.removeWhere((i) => i.id == id);
    if (_cartItems.isEmpty) {
      emit(CartEmpty());
    } else {
      _calculateAndEmit();
    }
  }

  void clearCart() {
    _cartItems = [];
    emit(CartEmpty());
  }

  void _calculateAndEmit() {
    double subtotal = 0;
    for (var item in _cartItems) {
      subtotal += item.totalPrice;
    }
    
    // As seen in the design image, platform fee is 5%
    double platformFee = subtotal * 0.05;
    double deliveryFee = 0; // Can be adjusted
    double total = subtotal + platformFee + deliveryFee;

    emit(CartLoaded(
      items: List.from(_cartItems),
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      platformFee: platformFee,
      total: total,
    ));
  }
}

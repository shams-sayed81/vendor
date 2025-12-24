import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/order_model.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(OrdersInitial());

  void fetchOrders() async {
    emit(OrdersLoading());
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    final mockOrders = [
      OrderModel(
        id: "ORD-1776244964613-Y23CTF5AH",
        date: DateTime(2026, 4, 15, 11, 22),
        totalPrice: 103.95,
        status: OrderStatus.newOrder,
        items: [
          OrderItemModel(
            productName: "Logitech MX Master 3",
            productImage: "https://example.com/mx3.png",
            quantity: 1,
            price: 99.00,
            brand: "Logitech",
            seller: "Accessory World",
          ),
        ],
      ),
      OrderModel(
        id: "ORD-1775043787444-8XWHN716P",
        date: DateTime(2026, 4, 1, 13, 43),
        totalPrice: 311.85,
        status: OrderStatus.newOrder,
        items: [
          OrderItemModel(
            productName: "Logitech MX Master 3",
            productImage: "https://example.com/mx3.png",
            quantity: 3,
            price: 99.00,
            brand: "Logitech",
            seller: "Accessory World",
          ),
        ],
      ),
      OrderModel(
        id: "ORD-1775037439763-2Y10HMEY1",
        date: DateTime(2026, 4, 1, 11, 57),
        totalPrice: 943.95,
        status: OrderStatus.onTheWay,
        items: [
          OrderItemModel(
            productName: "MacBook Air M2 (Used)",
            productImage: "https://example.com/macm2.png",
            quantity: 1,
            price: 899.00,
            brand: "Apple",
            seller: "Tech Store",
          ),
        ],
      ),
    ];

    if (mockOrders.isEmpty) {
      emit(OrdersEmpty());
    } else {
      emit(OrdersLoaded(mockOrders));
    }
  }

  void refreshOrders() => fetchOrders();
}

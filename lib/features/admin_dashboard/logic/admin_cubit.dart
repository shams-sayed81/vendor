import 'package:flutter_bloc/flutter_bloc.dart';
import '../../home/ui/widgets/profile/order_item.dart';

abstract class AdminState {}

class AdminInitial extends AdminState {}

class AdminLoading extends AdminState {}
class OrderDetailsLoaded extends AdminState {
  final OrderModel order;

  OrderDetailsLoaded(this.order);
}

class AdminLoaded extends AdminState {
  final int totalUsers;
  final int totalSellers;
  final int totalOrders;
  final int reports;
  final double totalRevenue;
  final List<OrderModel> recentOrders;

  AdminLoaded({
    required this.totalUsers,
    required this.totalSellers,
    required this.totalOrders,
    required this.reports,
    required this.totalRevenue,
    required this.recentOrders,
  });
}

class AdminError extends AdminState {
  final String message;
  AdminError(this.message);
}

class AdminCubit extends Cubit<AdminState> {
  AdminCubit() : super(AdminInitial());

  List<OrderModel> _orders = [];

  void getDashboardData() async {
    emit(AdminLoading());

    try {
      await Future.delayed(const Duration(seconds: 1));

      _orders = [
        OrderModel(
          id: 'order-joint-1',
          date: DateTime.now().subtract(const Duration(hours: 5)),
          totalPrice: 1299,
          status: 'Cancelled',
          orderType: 'joint',
          sellers: ['Tech Hive', 'Accessory World', 'Tools Master'],
          products: [
            OrderProduct(
              name: 'Dell XPS 15 Laptop',
              quantity: 1,
              price: 1299,
              image: 'https://via.placeholder.com/150',
            ),
          ],
        ),
        OrderModel(
          id: 'ORD-002',
          date: DateTime.now(),
          totalPrice: 899,
          status: 'Delivering',
          orderType: 'normal',
          sellers: [],
          products: [
            OrderProduct(
              name: 'MacBook Air M2',
              quantity: 1,
              price: 899,
              image: 'https://via.placeholder.com/150',
            ),
          ],
        ),
      ];

      emit(
        AdminLoaded(
          totalUsers: 1250,
          totalSellers: 45,
          totalOrders: _orders.length,
          reports: 12,
          totalRevenue: 50000.0,
          recentOrders: _orders,
        ),
      );
    } catch (e) {
      emit(AdminError("Failed to fetch dashboard data"));
    }
  }

  void getOrderDetails(String orderId) async {
    emit(AdminLoading());

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final order = _orders.firstWhere((e) => e.id == orderId);

      emit(OrderDetailsLoaded(order));
    } catch (e) {
      emit(AdminError("Order not found"));
    }
  }
}
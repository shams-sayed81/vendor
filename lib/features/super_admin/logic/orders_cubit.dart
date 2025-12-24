import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/super_admin_models.dart';
import '../data/repos/super_admin_repo.dart';

abstract class OrdersState {}

class OrdersInitial extends OrdersState {}
class OrdersLoading extends OrdersState {}
class OrdersLoaded extends OrdersState {
  final List<SuperAdminOrderModel> orders;
  OrdersLoaded(this.orders);
}
class OrdersEmpty extends OrdersState {}
class OrdersError extends OrdersState {
  final String message;
  OrdersError(this.message);
}

class OrdersCubit extends Cubit<OrdersState> {
  final SuperAdminRepository _repository;

  OrdersCubit(this._repository) : super(OrdersInitial());

  Future<void> getAllOrders() async {
    emit(OrdersLoading());
    try {
      final orders = await _repository.getAllOrders();
      if (orders.isEmpty) {
        emit(OrdersEmpty());
      } else {
        emit(OrdersLoaded(orders));
      }
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';

abstract class SellerHomeState {}

class SellerHomeInitial extends SellerHomeState {}
class SellerHomeLoading extends SellerHomeState {}
class SellerHomeLoaded extends SellerHomeState {}
class SellerHomeError extends SellerHomeState {
  final String message;
  SellerHomeError(this.message);
}

class SellerHomeCubit extends Cubit<SellerHomeState> {
  SellerHomeCubit() : super(SellerHomeInitial());

  void getSellerData() {
    emit(SellerHomeLoading());
    // Simulate data fetch
    emit(SellerHomeLoaded());
  }
}

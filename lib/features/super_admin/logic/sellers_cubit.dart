import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/super_admin_models.dart';
import '../data/repos/super_admin_repo.dart';

abstract class SellersState {}

class SellersInitial extends SellersState {}
class SellersLoading extends SellersState {}
class SellersLoaded extends SellersState {
  final List<SellerModel> sellers;
  SellersLoaded(this.sellers);
}
class SellersEmpty extends SellersState {}
class SellersError extends SellersState {
  final String message;
  SellersError(this.message);
}

class SellersCubit extends Cubit<SellersState> {
  final SuperAdminRepository _repository;

  SellersCubit(this._repository) : super(SellersInitial());

  Future<void> getSellers() async {
    emit(SellersLoading());
    try {
      final sellers = await _repository.getSellers();
      if (sellers.isEmpty) {
        emit(SellersEmpty());
      } else {
        emit(SellersLoaded(sellers));
      }
    } catch (e) {
      emit(SellersError(e.toString()));
    }
  }

  Future<void> addSeller() async {
    // Mock action
  }

  Future<void> updateSeller(String id) async {
    // Mock action
  }

  Future<void> deleteSeller(String id) async {
    // Mock action
  }
}

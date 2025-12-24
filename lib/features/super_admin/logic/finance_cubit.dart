import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/finance_models.dart';
import '../data/repos/super_admin_repo.dart';

abstract class FinanceState {}

class FinanceInitial extends FinanceState {}
class FinanceLoading extends FinanceState {}
class FinanceLoaded extends FinanceState {
  final double totalRevenue;
  final double sellerPayoutsDue;
  final int activeSellers;
  final List<SellerFinancial> sellerFinancials;
  final List<PayoutRecord> payoutHistory;

  FinanceLoaded({
    required this.totalRevenue,
    required this.sellerPayoutsDue,
    required this.activeSellers,
    required this.sellerFinancials,
    required this.payoutHistory,
  });
}

class FinanceEmpty extends FinanceState {}
class FinanceError extends FinanceState {
  final String message;
  FinanceError(this.message);
}

class FinanceCubit extends Cubit<FinanceState> {
  final SuperAdminRepository _repository;

  FinanceCubit(this._repository) : super(FinanceInitial());

  Future<void> getFinanceData() async {
    emit(FinanceLoading());
    try {
      final data = await _repository.getFinanceData();
      emit(FinanceLoaded(
        totalRevenue: data.totalRevenue,
        sellerPayoutsDue: data.sellerPayoutsDue,
        activeSellers: data.activeSellers,
        sellerFinancials: data.sellerFinancials,
        payoutHistory: data.payoutHistory,
      ));
    } catch (e) {
      emit(FinanceError(e.toString()));
    }
  }

  Future<void> markAsPaid(String sellerName) async {
    // Mock action
  }
}

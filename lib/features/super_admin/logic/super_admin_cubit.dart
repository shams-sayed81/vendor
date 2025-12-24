import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/super_admin_models.dart';
import '../data/repos/super_admin_repo.dart';

abstract class SuperAdminState {}

class SuperAdminInitial extends SuperAdminState {}
class SuperAdminLoading extends SuperAdminState {}
class SuperAdminLoaded extends SuperAdminState {
  final PlatformStats stats;
  SuperAdminLoaded(this.stats);
}

class SuperAdminError extends SuperAdminState {
  final String message;
  SuperAdminError(this.message);
}

class SuperAdminCubit extends Cubit<SuperAdminState> {
  final SuperAdminRepository _repository;
  
  SuperAdminCubit(this._repository) : super(SuperAdminInitial());

  Future<void> getPlatformStats() async {
    emit(SuperAdminLoading());
    try {
      final stats = await _repository.getPlatformStats();
      emit(SuperAdminLoaded(stats));
    } catch (e) {
      emit(SuperAdminError(e.toString()));
    }
  }
}

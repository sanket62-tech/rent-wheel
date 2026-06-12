import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/vehicle_detail_model.dart';
import '../../data/repositories/vehicle_repository.dart';

enum VehicleModelStatus { loading, success, error }

class VehicleModelState {
  final VehicleModelStatus status;
  final List<VehicleDetailModel> vehicles;
  final String? selectedId;
  final String? errorMessage;
  final bool showValidationError;

  const VehicleModelState({
    this.status = VehicleModelStatus.loading,
    this.vehicles = const [],
    this.selectedId,
    this.errorMessage,
    this.showValidationError = false,
  });

  VehicleModelState copyWith({
    VehicleModelStatus? status,
    List<VehicleDetailModel>? vehicles,
    String? selectedId,
    String? errorMessage,
    bool? showValidationError,
  }) {
    return VehicleModelState(
      status: status ?? this.status,
      vehicles: vehicles ?? this.vehicles,
      selectedId: selectedId ?? this.selectedId,
      errorMessage: errorMessage,
      showValidationError: showValidationError ?? this.showValidationError,
    );
  }
}

class VehicleModelCubit extends Cubit<VehicleModelState> {
  final VehicleRepository _repository;
  final String vehicleTypeId;

  VehicleModelCubit({required this.vehicleTypeId, VehicleRepository? repository})
      : _repository = repository ?? VehicleRepository(),
        super(const VehicleModelState());

  Future<void> load() async {
    emit(state.copyWith(status: VehicleModelStatus.loading, errorMessage: null));
    try {
      final vehicles = await _repository.fetchVehiclesForType(vehicleTypeId);
      final savedId = await _repository.getSelectedVehicleId();
      final validSavedId = vehicles.any((v) => v.id == savedId) ? savedId : null;
      emit(state.copyWith(
        status: VehicleModelStatus.success,
        vehicles: vehicles,
        selectedId: validSavedId,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: VehicleModelStatus.error,
        errorMessage: 'Failed to load vehicles. Please try again.',
      ));
    }
  }

  void selectVehicle(String id) {
    emit(state.copyWith(selectedId: id, showValidationError: false));
  }

  Future<bool> saveAndProceed() async {
    if (state.selectedId == null) {
      emit(state.copyWith(showValidationError: true));
      return false;
    }
    final selected = state.vehicles.firstWhere((v) => v.id == state.selectedId);
    await _repository.saveSelectedVehicle(selected);
    return true;
  }
}

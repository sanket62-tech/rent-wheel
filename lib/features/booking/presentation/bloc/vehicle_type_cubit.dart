import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/vehicle_type_model.dart';
import '../../data/repositories/vehicle_type_repository.dart';

enum VehicleTypeStatus { loading, success, error }

class VehicleTypeState {
  final VehicleTypeStatus status;
  final List<VehicleTypeModel> options;
  final String? selectedId;
  final String? errorMessage;
  final bool showValidationError;

  const VehicleTypeState({
    this.status = VehicleTypeStatus.loading,
    this.options = const [],
    this.selectedId,
    this.errorMessage,
    this.showValidationError = false,
  });

  VehicleTypeState copyWith({
    VehicleTypeStatus? status,
    List<VehicleTypeModel>? options,
    String? selectedId,
    String? errorMessage,
    bool? showValidationError,
  }) {
    return VehicleTypeState(
      status: status ?? this.status,
      options: options ?? this.options,
      selectedId: selectedId ?? this.selectedId,
      errorMessage: errorMessage,
      showValidationError: showValidationError ?? this.showValidationError,
    );
  }
}

class VehicleTypeCubit extends Cubit<VehicleTypeState> {
  final VehicleTypeRepository _repository;
  final int wheels;

  VehicleTypeCubit({required this.wheels, VehicleTypeRepository? repository})
      : _repository = repository ?? VehicleTypeRepository(),
        super(const VehicleTypeState());

  Future<void> load() async {
    emit(state.copyWith(status: VehicleTypeStatus.loading, errorMessage: null));
    try {
      final options = await _repository.fetchVehicleTypesForWheels(wheels);
      final savedId = await _repository.getSelectedVehicleTypeId();
      final validSavedId =
          options.any((o) => o.id == savedId) ? savedId : null;
      emit(state.copyWith(
        status: VehicleTypeStatus.success,
        options: options,
        selectedId: validSavedId,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: VehicleTypeStatus.error,
        errorMessage: 'Failed to load vehicle types. Please try again.',
      ));
    }
  }

  void selectType(String id) {
    emit(state.copyWith(selectedId: id, showValidationError: false));
  }

  Future<bool> saveAndProceed() async {
    if (state.selectedId == null) {
      emit(state.copyWith(showValidationError: true));
      return false;
    }
    final selected = state.options.firstWhere((o) => o.id == state.selectedId);
    await _repository.saveSelectedVehicleType(selected.id, selected.name);
    return true;
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/wheels_repository.dart';

enum WheelsStatus { loading, success, error }

class WheelsState {
  final WheelsStatus status;
  final List<int> options;
  final int? selected;
  final String? errorMessage;
  final bool showValidationError;

  const WheelsState({
    this.status = WheelsStatus.loading,
    this.options = const [],
    this.selected,
    this.errorMessage,
    this.showValidationError = false,
  });

  WheelsState copyWith({
    WheelsStatus? status,
    List<int>? options,
    int? selected,
    String? errorMessage,
    bool? showValidationError,
  }) {
    return WheelsState(
      status: status ?? this.status,
      options: options ?? this.options,
      selected: selected ?? this.selected,
      errorMessage: errorMessage,
      showValidationError: showValidationError ?? this.showValidationError,
    );
  }
}

class WheelsCubit extends Cubit<WheelsState> {
  final WheelsRepository _repository;

  WheelsCubit({WheelsRepository? repository})
      : _repository = repository ?? WheelsRepository(),
        super(const WheelsState());

  Future<void> load() async {
    emit(state.copyWith(status: WheelsStatus.loading, errorMessage: null));
    try {
      final options = await _repository.fetchWheelOptions();
      final saved = await _repository.getSelectedWheels();
      emit(state.copyWith(
        status: WheelsStatus.success,
        options: options,
        selected: saved,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: WheelsStatus.error,
        errorMessage: 'Failed to load vehicle types. Please try again.',
      ));
    }
  }

  void selectWheels(int wheels) {
    emit(state.copyWith(selected: wheels, showValidationError: false));
  }

  Future<bool> saveAndProceed() async {
    if (state.selected == null) {
      emit(state.copyWith(showValidationError: true));
      return false;
    }
    await _repository.saveSelectedWheels(state.selected!);
    return true;
  }
}

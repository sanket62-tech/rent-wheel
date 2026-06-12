import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/rental_date_repository.dart';

class RentalDateState {
  final DateTime? startDate;
  final DateTime? endDate;
  final bool loaded;
  final bool showValidationError;

  const RentalDateState({
    this.startDate,
    this.endDate,
    this.loaded = false,
    this.showValidationError = false,
  });

  RentalDateState copyWith({
    DateTime? startDate,
    DateTime? endDate,
    bool? loaded,
    bool? showValidationError,
  }) {
    return RentalDateState(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      loaded: loaded ?? this.loaded,
      showValidationError: showValidationError ?? this.showValidationError,
    );
  }
}

class RentalDateCubit extends Cubit<RentalDateState> {
  final RentalDateRepository _repository;

  RentalDateCubit({RentalDateRepository? repository})
      : _repository = repository ?? RentalDateRepository(),
        super(const RentalDateState());

  Future<void> load() async {
    final start = await _repository.getStartDate();
    final end = await _repository.getEndDate();
    emit(state.copyWith(startDate: start, endDate: end, loaded: true));
  }

  void setStartDate(DateTime date) {
    DateTime? end = state.endDate;
    if (end != null && end.isBefore(date)) {
      end = null;
    }
    emit(RentalDateState(
      startDate: date,
      endDate: end,
      loaded: true,
      showValidationError: false,
    ));
  }

  void setEndDate(DateTime date) {
    emit(state.copyWith(endDate: date, showValidationError: false));
  }

  Future<bool> saveAndProceed() async {
    if (state.startDate == null || state.endDate == null) {
      emit(state.copyWith(showValidationError: true));
      return false;
    }
    await _repository.saveDates(state.startDate!, state.endDate!);
    return true;
  }
}

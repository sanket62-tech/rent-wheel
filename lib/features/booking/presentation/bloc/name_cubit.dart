import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/database/db_helper.dart';

class NameState {
  final String firstName;
  final String lastName;
  final bool loaded;

  const NameState({this.firstName = '', this.lastName = '', this.loaded = false});

  NameState copyWith({String? firstName, String? lastName, bool? loaded}) {
    return NameState(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      loaded: loaded ?? this.loaded,
    );
  }
}

class NameCubit extends Cubit<NameState> {
  NameCubit() : super(const NameState());

  Future<void> loadSavedName() async {
    final saved = await DBHelper.instance.getCustomerName();
    if (saved != null) {
      emit(state.copyWith(
        firstName: saved['first_name'],
        lastName: saved['last_name'],
        loaded: true,
      ));
    } else {
      emit(state.copyWith(loaded: true));
    }
  }

  Future<void> saveName(String firstName, String lastName) async {
    await DBHelper.instance.saveCustomerName(firstName, lastName);
  }
}

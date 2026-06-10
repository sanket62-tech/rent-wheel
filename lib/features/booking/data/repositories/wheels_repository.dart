import '../../../../core/database/db_helper.dart';
import '../datasources/vehicle_type_api_service.dart';

class WheelsRepository {
  static const String draftKey = 'selected_wheels';

  final VehicleTypeApiService _apiService;

  WheelsRepository({VehicleTypeApiService? apiService})
      : _apiService = apiService ?? VehicleTypeApiService();

  Future<List<int>> fetchWheelOptions() => _apiService.fetchWheelOptions();

  Future<void> saveSelectedWheels(int wheels) async {
    await DBHelper.instance.saveDraftValue(draftKey, wheels.toString());
  }

  Future<int?> getSelectedWheels() async {
    final value = await DBHelper.instance.getDraftValue(draftKey);
    if (value == null) return null;
    return int.tryParse(value);
  }
}

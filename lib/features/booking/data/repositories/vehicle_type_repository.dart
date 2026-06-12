import '../../../../core/database/db_helper.dart';
import '../datasources/vehicle_type_api_service.dart';
import '../models/vehicle_type_model.dart';

class VehicleTypeRepository {
  static const String _idKey = 'selected_vehicle_type_id';
  static const String _nameKey = 'selected_vehicle_type_name';

  final VehicleTypeApiService _apiService;

  VehicleTypeRepository({VehicleTypeApiService? apiService})
      : _apiService = apiService ?? VehicleTypeApiService();

  Future<List<VehicleTypeModel>> fetchVehicleTypesForWheels(int wheels) async {
    final types = await _apiService.fetchVehicleTypes();
    return types.where((t) => t.wheels == wheels).toList();
  }

  Future<void> saveSelectedVehicleType(String id, String name) async {
    await DBHelper.instance.saveDraftValue(_idKey, id);
    await DBHelper.instance.saveDraftValue(_nameKey, name);
  }

  Future<String?> getSelectedVehicleTypeId() async {
    return DBHelper.instance.getDraftValue(_idKey);
  }
}

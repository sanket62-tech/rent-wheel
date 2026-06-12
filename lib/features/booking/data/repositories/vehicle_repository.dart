import '../../../../core/database/db_helper.dart';
import '../datasources/vehicle_api_service.dart';
import '../datasources/vehicle_type_api_service.dart';
import '../models/vehicle_detail_model.dart';

class VehicleRepository {
  static const String _idKey = 'selected_vehicle_id';
  static const String _nameKey = 'selected_vehicle_name';
  static const String _imageKey = 'selected_vehicle_image';

  final VehicleApiService _vehicleApiService;
  final VehicleTypeApiService _vehicleTypeApiService;

  VehicleRepository({
    VehicleApiService? vehicleApiService,
    VehicleTypeApiService? vehicleTypeApiService,
  })  : _vehicleApiService = vehicleApiService ?? VehicleApiService(),
        _vehicleTypeApiService = vehicleTypeApiService ?? VehicleTypeApiService();

  /// Returns vehicle details for all vehicles belonging to [vehicleTypeId].
  /// Vehicle ids/names come from the cached vehicleTypes response, then each
  /// vehicle's detail (including image) is fetched individually.
  Future<List<VehicleDetailModel>> fetchVehiclesForType(String vehicleTypeId) async {
    final types = await _vehicleTypeApiService.fetchVehicleTypes();
    final type = types.where((t) => t.id == vehicleTypeId).toList();
    if (type.isEmpty) return [];

    final summaries = type.first.vehicles;

    final details = <VehicleDetailModel>[];
    for (final summary in summaries) {
      try {
        final detail = await _vehicleApiService.fetchVehicleDetail(summary.id);
        details.add(detail);
      } catch (_) {
        // Fall back to basic info (no image) if detail fetch fails.
        details.add(VehicleDetailModel(id: summary.id, name: summary.name));
      }
    }
    return details;
  }

  Future<void> saveSelectedVehicle(VehicleDetailModel vehicle) async {
    await DBHelper.instance.saveDraftValue(_idKey, vehicle.id);
    await DBHelper.instance.saveDraftValue(_nameKey, vehicle.name);
    await DBHelper.instance.saveDraftValue(_imageKey, vehicle.imageUrl ?? '');
  }

  Future<String?> getSelectedVehicleId() async {
    return DBHelper.instance.getDraftValue(_idKey);
  }
}

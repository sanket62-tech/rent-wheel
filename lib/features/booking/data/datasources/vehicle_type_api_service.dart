import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/vehicle_type_model.dart';

class VehicleTypeApiService {
  static const String _url =
      'https://octalogic-test-frontend.vercel.app/api/v1/vehicleTypes/';

  // Simple in-memory cache shared across the app for the session.
  static List<VehicleTypeModel>? _cache;

  Future<List<VehicleTypeModel>> fetchVehicleTypes({bool forceRefresh = false}) async {
    if (_cache != null && !forceRefresh) {
      return _cache!;
    }

    final response = await http.get(Uri.parse(_url));

    if (response.statusCode != 200) {
      throw Exception('Failed to load vehicle types');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final data = body['data'] as List<dynamic>;

    final types = data
        .map((item) => VehicleTypeModel.fromJson(item as Map<String, dynamic>))
        .toList();

    _cache = types;
    return types;
  }

  Future<List<int>> fetchWheelOptions() async {
    final types = await fetchVehicleTypes();
    final wheels = types.map((t) => t.wheels).toSet().toList()..sort();
    return wheels;
  }
}

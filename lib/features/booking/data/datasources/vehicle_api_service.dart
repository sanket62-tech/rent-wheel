import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/vehicle_detail_model.dart';

class VehicleApiService {
  static const String _baseUrl =
      'https://octalogic-test-frontend.vercel.app/api/v1/vehicles/';

  Future<VehicleDetailModel> fetchVehicleDetail(String vehicleId) async {
    final response = await http.get(Uri.parse('$_baseUrl$vehicleId'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load vehicle $vehicleId');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final data = (body['data'] ?? body) as Map<String, dynamic>;
    return VehicleDetailModel.fromJson(data);
  }
}

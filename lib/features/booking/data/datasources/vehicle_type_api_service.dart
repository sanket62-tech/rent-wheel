import 'dart:convert';
import 'package:http/http.dart' as http;

class VehicleTypeApiService {
  static const String _url =
      'https://octalogic-test-frontend.vercel.app/api/v1/vehicleTypes/';

  Future<List<int>> fetchWheelOptions() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode != 200) {
      throw Exception('Failed to load vehicle types');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final data = body['data'] as List<dynamic>;

    final wheels = <int>{};
    for (final item in data) {
      final w = item['wheels'];
      if (w is int) wheels.add(w);
    }

    final result = wheels.toList()..sort();
    return result;
  }
}

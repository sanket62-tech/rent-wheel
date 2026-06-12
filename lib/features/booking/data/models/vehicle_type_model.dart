class VehicleSummary {
  final String id;
  final String name;

  const VehicleSummary({required this.id, required this.name});

  factory VehicleSummary.fromJson(Map<String, dynamic> json) {
    return VehicleSummary(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }
}

class VehicleTypeModel {
  final String id;
  final String name;
  final int wheels;
  final String type;
  final List<VehicleSummary> vehicles;

  const VehicleTypeModel({
    required this.id,
    required this.name,
    required this.wheels,
    required this.type,
    this.vehicles = const [],
  });

  factory VehicleTypeModel.fromJson(Map<String, dynamic> json) {
    final vehiclesJson = json['vehicles'] as List<dynamic>? ?? [];
    return VehicleTypeModel(
      id: json['id'] as String,
      name: json['name'] as String,
      wheels: json['wheels'] as int,
      type: json['type'] as String,
      vehicles: vehiclesJson
          .map((v) => VehicleSummary.fromJson(v as Map<String, dynamic>))
          .toList(),
    );
  }
}

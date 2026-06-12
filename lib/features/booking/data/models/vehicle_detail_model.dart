class VehicleDetailModel {
  final String id;
  final String name;
  final String? imageUrl;

  const VehicleDetailModel({
    required this.id,
    required this.name,
    this.imageUrl,
  });

  factory VehicleDetailModel.fromJson(Map<String, dynamic> json) {
    return VehicleDetailModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String? ?? json['image'] as String?,
    );
  }
}

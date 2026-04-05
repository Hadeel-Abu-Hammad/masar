// data/model/city_model.dart
class CityModel {
  final String name;
  final String nameAr;
  final int branchCount;

  CityModel({
    required this.name,
    required this.nameAr,
    required this.branchCount,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      name: json['name'] ?? '',
      nameAr: json['nameAr'] ?? '',
      branchCount: json['branchCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'nameAr': nameAr,
      'branchCount': branchCount,
    };
  }
}
// data/model/branch_model.dart
class BranchModel {
  final String name;
  final String nameAr;
  final String city;
  final String vendorId;
  final String vendorName;
  final String address;
  final String hours;
  final double rating;
  final int totalReviews;
  final List<String> carsAvailable;

  BranchModel({
    required this.name,
    required this.nameAr,
    required this.city,
    required this.vendorId,
    required this.vendorName,
    required this.address,
    required this.hours,
    required this.rating,
    required this.totalReviews,
    required this.carsAvailable,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      name: json['name'] ?? '',
      nameAr: json['nameAr'] ?? json['name'] ?? '',
      city: json['city'] ?? '',
      vendorId: json['vendorId'] ?? '',
      vendorName: json['vendorName'] ?? '',
      address: json['address'] ?? '',
      hours: json['hours'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      totalReviews: json['totalReviews'] ?? 0,
      carsAvailable: List<String>.from(json['carsAvailable'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'nameAr': nameAr,
      'city': city,
      'vendorId': vendorId,
      'vendorName': vendorName,
      'address': address,
      'hours': hours,
      'rating': rating,
      'totalReviews': totalReviews,
      'carsAvailable': carsAvailable,
    };
  }
}
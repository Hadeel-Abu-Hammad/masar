// services/location_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class LocationService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // جلب جميع المدن المتاحة من السيارات
  Future<List<String>> getAvailableCities() async {
    try {
      final vendorsSnapshot = await _firestore.collection('vendors').get();
      final Set<String> cities = {};

      for (var vendorDoc in vendorsSnapshot.docs) {
        final carsSnapshot = await _firestore
            .collection('vendors')
            .doc(vendorDoc.id)
            .collection('cars')
            .where('availability', isEqualTo: true)
            .get();

        for (var carDoc in carsSnapshot.docs) {
          final data = carDoc.data();
          final pickupLocations = data['pickupLocations'] ?? [];

          for (var location in pickupLocations) {
            // ✅ الآن location يمكن أن يكون String أو Map
            String city = '';

            if (location is Map<String, dynamic>) {
              // الهيكل الجديد: location هو Map يحتوي على 'city'
              city = location['city'] ?? '';
            } else if (location is String) {
              // الهيكل القديم: location هو String
              city = _extractCityFromLocation(location);
            }

            if (city.isNotEmpty) {
              cities.add(city);
            }
          }
        }
      }

      return cities.toList();
    } catch (e) {
      print('Error getting cities: $e');
      return [];
    }
  }

  // جلب الفروع حسب المدينة
  Future<List<Map<String, dynamic>>> getBranchesByCity(String city) async {
    try {
      final List<Map<String, dynamic>> branches = [];

      final vendorsSnapshot = await _firestore.collection('vendors').get();

      for (var vendorDoc in vendorsSnapshot.docs) {
        final carsSnapshot = await _firestore
            .collection('vendors')
            .doc(vendorDoc.id)
            .collection('cars')
            .where('availability', isEqualTo: true)
            .get();

        for (var carDoc in carsSnapshot.docs) {
          final data = carDoc.data();
          final pickupLocations = data['pickupLocations'] ?? [];

          for (var location in pickupLocations) {
            String locationName = '';
            String locationCity = '';

            if (location is Map<String, dynamic>) {
              // ✅ الهيكل الجديد
              locationName = location['name'] ?? '';
              locationCity = location['city'] ?? '';
            } else if (location is String) {
              // ✅ الهيكل القديم (للتوافق مع البيانات القديمة)
              locationName = location;
              locationCity = _extractCityFromLocation(location);
            }

            if (locationCity == city) {
              branches.add({
                'name': locationName,
                'city': city,
                'vendorId': vendorDoc.id,
                'vendorName': vendorDoc.data()?['companyInfo']?['companyName'] ?? '',
                'carCount': 1,
              });
            }
          }
        }
      }

      // دمج الفروع المتكررة
      return _mergeDuplicateBranches(branches);
    } catch (e) {
      print('Error getting branches: $e');
      return [];
    }
  }

  // استخراج اسم المدينة من الموقع (للهيكل القديم فقط)
  String _extractCityFromLocation(String location) {
    final parts = location.split(',');
    if (parts.length > 1) {
      return parts.last.trim();
    }
    return '';
  }

  // دمج الفروع المتكررة
  List<Map<String, dynamic>> _mergeDuplicateBranches(List<Map<String, dynamic>> branches) {
    final Map<String, Map<String, dynamic>> merged = {};

    for (var branch in branches) {
      final name = branch['name'];
      if (merged.containsKey(name)) {
        merged[name]!['carCount'] = (merged[name]!['carCount'] ?? 0) + 1;
      } else {
        merged[name] = branch;
      }
    }

    return merged.values.toList();
  }
}
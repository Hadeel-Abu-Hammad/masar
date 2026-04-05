import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:masar/data/model/city_model.dart';
import 'package:masar/data/model/branch_model.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/services/location_services.dart';
import 'package:masar/view/screen/home/book/city_selection.dart';
import 'package:masar/view/screen/home/book/branch_selection.dart';


abstract class BookController extends GetxController{

  void searchCars(){}

  Future<void> loadCities()async{}

  Future<void> loadBranches(String city) async{}


}



class BookControllerImp extends BookController {



  var citySearchQuery = ''.obs;
  var branchSearchQuery = ''.obs;
  var cities = <CityModel>[].obs;
  var filteredCities = <CityModel>[].obs;
  var isLoadingCities = false.obs;
  var branches = <BranchModel>[].obs;
  var filteredBranches = <BranchModel>[].obs;
  var isLoadingBranches = false.obs;
  var selectedCity = Rx<CityModel?>(null);
  var selectedBranch = Rx<BranchModel?>(null);
  var selectedReturnBranch = Rx<BranchModel?>(null);
  final LocationService _locationService = Get.find<LocationService>();
  //====================================================
  var driverAge = 30.obs;
  var pickupLocation = ''.obs;
  var dropdownLocation = ''.obs;
  var isSameLocation = true.obs;
  var pickupDate = DateTime.now().obs;
  var pickupTime = TimeOfDay.now().obs;
  var dropdownTime = TimeOfDay.now().obs;
  var dropdownDate = DateTime.now().add(const Duration(days: 3)).obs;
  //======================================================
  var driverAgeCategory = '25-64'.obs;
  var youngDriverFee = 0.0.obs;
  var seniorDriverFee = 0.0.obs;
  //======================================================
  var selectedCarType = ''.obs;
  var selectedTransmission = ''.obs;
  var selectedFuelType = ''.obs;
  var minPrice = 0.obs;
  var maxPrice = 500.obs;
  var freeCancellation = false.obs;
  var payAtPickup = false.obs;
  //======================================================
  var carTypes = ['Economy', 'Compact', 'SUV', 'Luxury', 'Sports', 'Van'];
  var transmissionTypes = ['Automatic', 'Manual'];
  var fuelTypes = ['Petrol', 'Diesel', 'Electric', 'Hybrid'];
  //======================================================
  var isLoading = false.obs;
  StatusRequest statusRequest = StatusRequest.none;
  //======================================================
  late GlobalKey<FormState> formKey;





  @override
  void onInit() {
    super.onInit();
    loadCities();
    formKey = GlobalKey<FormState>();
    ever(driverAge, (_) => _updateDriverCategory());
  }



  Future<void> loadCities() async {
    statusRequest = StatusRequest.loading;
    update();
    try {
      final cityNames = await _locationService.getAvailableCities();
      cities.value = cityNames.map((name) {
        return CityModel(
          name: name,
          nameAr: _getArabicCityName(name),
          branchCount: 0,
        );
      }).toList();
      filteredCities.value = cities;
      print(' ${cities.length} عدد المدن=============== ');
    } catch (e) {
      print(' خطأ============== $e');
    } finally {
      statusRequest = StatusRequest.none;
      update();
    }
  }



  String _getArabicCityName(String englishName) {
    switch (englishName.toLowerCase()) {
      case 'amman':
        return 'عمان';
      case 'aqaba':
        return 'العقبة';
      case 'irbid':
        return 'إربد';
      case 'zarqa':
        return 'الزرقاء';
      case 'madaba':
        return 'مادبا';
      case 'salt':
        return 'السلط';
      default:
        return englishName;
    }
  }



  Future<void> loadBranches(String city) async {
    statusRequest = StatusRequest.loading;
    update();
    try {
      final branchesData = await _locationService.getBranchesByCity(city);
      branches.value = branchesData.map((data) {
        return BranchModel(
          name: data['name'] ?? '',
          nameAr: data['nameAr'] ?? data['name'] ?? '',
          city: data['city'] ?? city,
          vendorId: data['vendorId'] ?? '',
          vendorName: data['vendorName'] ?? '',
          address: data['address'] ?? '',
          hours: data['hours'] ?? '',
          rating: (data['rating'] ?? 0).toDouble(),
          totalReviews: data['totalReviews'] ?? 0,
          carsAvailable: List<String>.from(data['carsAvailable'] ?? []),
        );
      }).toList();

      filteredBranches.value = branches;
      print('================ ${branches.length} ============ $city');
    } catch (e) {
      print(' خطأ =============== $e');
    } finally {
      statusRequest = StatusRequest.none;
      update();
    }
  }



  Future<void> selectPickupLocation() async {
    await Get.to(
      CitySelection(
        title: 'Select Pick-up City',
        cities: filteredCities,
        onSearch: searchCities,
        searchQuery: citySearchQuery.value,
        onCitySelected: (city) async {
          selectedCity.value = city;
          statusRequest = StatusRequest.loading;
          update();
          await loadBranches(city.name);
          statusRequest = StatusRequest.none;
          update();
          final BranchModel? selectedBranchResult = await Get.to(
            BranchSelection(
              title: 'Pick-up Branch',
              cityName: city.name,
              branches: filteredBranches,
              onSearch: searchBranches,
              searchQuery: branchSearchQuery.value,
            ),
            transition: Transition.rightToLeft,
          );
          if (selectedBranchResult != null) {
            selectedBranch.value = selectedBranchResult;
            pickupLocation.value = '${selectedBranchResult.name}, ${selectedBranchResult.city}';
            if (isSameLocation.value) {
              selectedReturnBranch.value = selectedBranchResult;
              dropdownLocation.value = pickupLocation.value;
            }
          }
          Get.back();
        },
      ),
      transition: Transition.rightToLeft,
    );
  }



  Future<void> selectDropdownLocation() async {
    if (isSameLocation.value) return;

    await Get.to(
          () => CitySelection(
        title: 'Select Return City',
        cities: filteredCities,
        onSearch: searchCities,
        searchQuery: citySearchQuery.value,
        onCitySelected: (city) async {
          selectedCity.value = city;
          statusRequest = StatusRequest.loading;
          update();

          await loadBranches(city.name);

          statusRequest = StatusRequest.none;
          update();

          final BranchModel? selectedBranchResult = await Get.to(
                () => BranchSelection(
              title: 'Return Branch',
              cityName: city.name,
              branches: filteredBranches,
              onSearch: searchBranches,
              searchQuery: branchSearchQuery.value,
            ),
            transition: Transition.rightToLeft,
          );

          if (selectedBranchResult != null) {
            selectedReturnBranch.value = selectedBranchResult;
            dropdownLocation.value = '${selectedBranchResult.name}, ${selectedBranchResult.city}';
          }

          Get.back();
        },
      ),
      transition: Transition.rightToLeft,
    );
  }



  void changeLocation(bool value) {
    isSameLocation.value = value;
    if (isSameLocation.value && selectedBranch.value != null) {
      selectedReturnBranch.value = selectedBranch.value;
      dropdownLocation.value = pickupLocation.value;
    }
  }



  void searchCities(String query) {
    citySearchQuery.value = query;
    if (query.isEmpty) {
      filteredCities.value = cities;
    } else {
      filteredCities.value = cities.where((city) {
        return city.name.toLowerCase().contains(query.toLowerCase()) ||
            city.nameAr.contains(query);
      }).toList();
    }
  }



  void searchBranches(String query) {
    branchSearchQuery.value = query;
    if (query.isEmpty) {
      filteredBranches.value = branches;
    } else {
      filteredBranches.value = branches.where((branch) {
        return branch.name.toLowerCase().contains(query.toLowerCase()) ||
            branch.nameAr.contains(query) ||
            branch.address.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
  }



  void _updateDriverCategory() {
    if (driverAge.value < 25) {
      driverAgeCategory.value = '18-24';
      youngDriverFee.value = 0.25;
      seniorDriverFee.value = 0.0;
    } else if (driverAge.value >= 65) {
      driverAgeCategory.value = '65+';
      youngDriverFee.value = 0.0;
      seniorDriverFee.value = 0.15;
    } else {
      driverAgeCategory.value = '25-64';
      youngDriverFee.value = 0.0;
      seniorDriverFee.value = 0.0;
    }
  }



  Future<void> selectPickupDateTime() async {
    final date = await showDatePicker(
      context: Get.context!,
      initialDate: pickupDate.value,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.orange,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),

            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.orange,
              ),
            ),

            iconTheme: const IconThemeData(
              color: AppColors.orange,
            ),
          ),
          child: child!,
        );
      },

    );
    if (date != null) {
      pickupDate.value = date;
      if (dropdownDate.value.isBefore(pickupDate.value)) {
        dropdownDate.value = pickupDate.value.add(const Duration(days: 1));
      }
    }

    final time = await showTimePicker(
      context: Get.context!,
      initialTime: pickupTime.value,

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.orange,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.orange,
              ),
            ),
            iconTheme: const IconThemeData(
              color: AppColors.orange,
            ),
          ),
          child: child!,
        );
      },

    );
    if (time != null) {
      pickupTime.value = time;
    }
  }



  Future<void> selectDropdownDateTime() async {
    final date = await showDatePicker(
      context: Get.context!,
      initialDate: dropdownDate.value,
      firstDate: pickupDate.value,
      lastDate: pickupDate.value.add(const Duration(days: 365)),

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.orange,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),

            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.orange,
              ),
            ),

            iconTheme: const IconThemeData(
              color: AppColors.orange,
            ),
          ),
          child: child!,
        );
      },
    );
    if (date != null) {
      dropdownDate.value = date;
    }

    final time = await showTimePicker(
      context: Get.context!,
      initialTime: dropdownTime.value,

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.orange,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.orange,
              ),
            ),
            iconTheme: const IconThemeData(
              color: AppColors.orange,
            ),
          ),
          child: child!,
        );
      },

    );
    if (time != null) {
      dropdownTime.value = time;
    }
  }



  void searchCars() {
    try {
      statusRequest = StatusRequest.loading;
      update();
      if (selectedBranch.value == null) {
        Get.snackbar(
          'Location Required',
          'Please select a pickup location',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.gray,
          colorText: Colors.white,
          duration: const Duration(seconds: 4),
        );
        return;
      }
      if (!isSameLocation.value && selectedReturnBranch.value == null) {
        Get.snackbar(
          'Location Required',
          'Please select a drop-off location',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor:  AppColors.gray,
          colorText: Colors.white,
          duration: const Duration(seconds: 4),
        );
        return;
      }
      final days = dropdownDate.value.difference(pickupDate.value).inDays;
      if (days <= 0) {
        Get.snackbar(
          'Invalid Duration',
          'Rental duration must be at least 1 day',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor:  AppColors.gray,
          colorText: Colors.white,
          duration: const Duration(seconds: 4),
        );
        return;
      }
      final searchParams = {
        'pickupBranch': selectedBranch.value?.toJson(),
        'returnBranch': selectedReturnBranch.value?.toJson(),
        'pickupDate': pickupDate.value.toIso8601String(),
        'returnDate': dropdownDate.value.toIso8601String(),
        'pickupTime': pickupTime.value.format(Get.context!),
        'returnTime': dropdownTime.value.format(Get.context!),
        'days': days,
        'driverAge': driverAge.value,
        'driverCategory': driverAgeCategory.value,
        'isSameLocation': isSameLocation.value,
      };
      statusRequest = StatusRequest.none;
      update();
      print('===========Search Params==============: $searchParams');
      Get.toNamed(AppRoutes.carResultsView, arguments: searchParams);
    }catch(e) {
      statusRequest = StatusRequest.none;
      update();
      print(e);
    }
  }



  void resetFilters() {
    selectedCarType.value = '';
    selectedTransmission.value = '';
    selectedFuelType.value = '';
    minPrice.value = 0;
    maxPrice.value = 500;
    freeCancellation.value = false;
    payAtPickup.value = false;
  }



  void selectPopularLocation(String location) {
    pickupLocation.value = location;
    if (isSameLocation.value) {
      dropdownLocation.value = location;
    }
  }



  void showDriverAgeDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.white,
        title: Text('Driver\'s Age', style: TextStyle(fontFamily: GoogleFonts.k2d().fontFamily),),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildAgeOption('18-24 years', 21),
            _buildAgeOption('25-64 years', 30),
            _buildAgeOption('65+ years', 70),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Ok', style: TextStyle(color: AppColors.orange, fontFamily: GoogleFonts.k2d().fontFamily),),
          ),
        ],
      ),
    );
  }



  Widget _buildAgeOption(String label, int age) {
    return Obx(() => RadioListTile<int>(
      title: Text(label, style: TextStyle(fontFamily: GoogleFonts.k2d().fontFamily),),
      value: age,
      groupValue: driverAge.value,
      onChanged: (value) {
        if (value != null) {
          driverAge.value = value;
          Get.back();
        }
      },
      activeColor: AppColors.orange,
    ));
  }



}
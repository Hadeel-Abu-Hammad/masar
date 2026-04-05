import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';
import 'package:masar/data/model/city_model.dart';
import 'package:masar/core/class/handling_data.dart';
import 'package:masar/controller/home/book_controller.dart';
import 'package:masar/view/widget/auth/custom_text_field.dart';

class CitySelection extends StatelessWidget {
  final String title;
  final RxList<CityModel> cities;
  final Function(String) onSearch;
  final String searchQuery;
  final Function(CityModel)? onCitySelected;

  const CitySelection({
    super.key,
    required this.title,
    required this.cities,
    required this.onSearch,
    required this.searchQuery,
    this.onCitySelected,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookControllerImp>();
    final isArabic = Get.locale?.languageCode == 'ar';
    return GetBuilder<BookControllerImp>(
      builder: (control) => HandlingRequest(
        statusRequest: controller.statusRequest,
        widget: Scaffold(
          backgroundColor: Colors.grey.shade50,
          appBar: AppBar(
            title: Text(title),
            centerTitle: true,
            backgroundColor: Colors.white,
            elevation: 0,
            foregroundColor: Colors.black,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Get.back(),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
            child: Column(
              children: [
                CustomTextField(
                  textFormControl: null,
                  valid: (val) {},
                  label: null,
                  hint: "Search for a city",
                  icon: (Icons.search),
                  obscure: false,
                  isNumber: false,
                ),

                SizedBox(height: 16.hp),

                Expanded(
                  child: Obx(() {
                    if (controller.isLoading.value && cities.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (cities.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.location_off_outlined,
                              size: 64.wp,
                              color: Colors.grey.shade400,
                            ),
                            SizedBox(height: 16.hp),
                            Text(
                              isArabic
                                  ? 'لا توجد مدن متاحة'
                                  : 'No cities available',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.spaceEvenly,
                          textDirection: TextDirection.ltr,
                          runAlignment: WrapAlignment.start,
                          crossAxisAlignment: WrapCrossAlignment.start,
                          children: cities.map((city) {
                            return _buildCityCard(
                              context: context,
                              city: city,
                              isArabic: isArabic,
                              onTap: () => _onCitySelected(city),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onCitySelected(CityModel city) async {
    if (onCitySelected != null) {
      onCitySelected!(city);
    } else {
      Get.back(result: city);
    }
  }

  Widget _buildCityCard({
    required BuildContext context,
    required CityModel city,
    required bool isArabic,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            isArabic ? city.nameAr : city.name,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

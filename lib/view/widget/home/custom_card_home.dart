import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_image_assets.dart';
import 'package:masar/core/constants/app_size.dart';

class CustomCardHome extends StatelessWidget {
  final String carImage;
  final String carName;
  final String carRate;
  final String carPrice;
  final Function()? onTap;
  final String carLocation;
  final String companyLogo;
  final bool isSave;
  final VoidCallback? onSwitchSave;

  const CustomCardHome({
    super.key,
    this.onTap,
    required this.carImage,
    required this.carName,
    required this.carRate,
    required this.carPrice,
    required this.carLocation,
    required this.companyLogo,
    required this.isSave,
    this.onSwitchSave,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Stack(
          children: [
            Container(
              width: 260,
              height: 240,
              margin: EdgeInsets.fromLTRB(0, 10, 20, 10),
              padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Container(
                    width: 240,
                    height: 130,
                    margin: const EdgeInsets.only(bottom: 5),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: carImage.isNotEmpty && carImage.startsWith('http')
                          ? Image.network(carImage, fit: BoxFit.cover)
                          : const Icon(Icons.broken_image, size: 40),
                    ),
                  ),
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              width: 120,
                              child: Text(
                                carName,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium!
                                    .copyWith(
                                      color: AppColors.BGBlack,
                                      fontSize: 17,
                                    ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  color: AppColors.gray,
                                  size: 15,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  carLocation,
                                  style: Theme.of(context).textTheme.titleSmall!
                                      .copyWith(color: AppColors.gray),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.orange,
                                  size: 17,
                                ),
                                SizedBox(width: 7),
                                Container(
                                  width: 30.wp,
                                  child: Text(
                                    carRate,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.titleSmall!
                                        .copyWith(color: AppColors.gray),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SizedBox(height: 3),
                            Text(
                              "\$ $carPrice",
                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(
                                    color: AppColors.black,
                                    fontSize: 17,
                                  ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              "/day",
                              style: Theme.of(context).textTheme.titleSmall!
                                  .copyWith(
                                    color: AppColors.gray.withOpacity(0.6),
                                  ),
                            ),
                            SizedBox(height: 5),
                            Container(
                              width: 25,
                              height: 25,
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.white),
                                // color: AppColors.white,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(60),
                                child: companyLogo.startsWith('http')
                                    ? Image.network(
                                        companyLogo,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.asset(
                                        companyLogo,
                                        fit: BoxFit.contain,
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 8,
              right: 20,
              child: IconButton(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                icon: Icon(
                  isSave ? Icons.bookmark : Icons.bookmark_outline,
                  color: isSave ? AppColors.blue : AppColors.black,
                ),
                onPressed: onSwitchSave,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

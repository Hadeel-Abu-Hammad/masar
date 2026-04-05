import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_size.dart';

class CustomSmallCardHome extends StatelessWidget {
  final String carImage;
  final String carName;
  final String carPrice;
  final Function()? onTap;
  final String carUseCount;
  final bool isSave;
  final VoidCallback? onSwitchSave;

  const CustomSmallCardHome({
    super.key,
    this.onTap,
    this.onSwitchSave,
    required this.isSave,
    required this.carName,
    required this.carPrice,
    required this.carImage,
    required this.carUseCount,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Stack(
        children: [
          Container(
            width: 280.wp,
            height: 190.hp,
            margin: EdgeInsets.all(7),
            padding: EdgeInsets.fromLTRB(0, 10, 0, 0),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      width: 140.wp,
                      height: 90.hp,
                      margin: const EdgeInsets.only(bottom: 5),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: carImage.startsWith('http')
                            ? Image.network(
                                carImage,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(Icons.broken_image, size: 40.wp);
                                },
                              )
                            : Image.asset(
                                carImage,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(Icons.broken_image, size: 40.wp);
                                },
                              ),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.symmetric(horizontal: 11.wp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: 5.hp),
                          Container(
                            width: 120.wp,
                            child: Text(
                              carName,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleSmall!
                                  .copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.BGBlack,
                                    fontSize: 15.sp,
                                  ),
                            ),
                          ),
                          SizedBox(height: 5.hp),
                          Row(
                            children: [
                              Text(
                                "\$ $carPrice",
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(
                                      color: AppColors.BGBlack,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text(
                                "/Day",
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(color: AppColors.gray),
                              ),
                            ],
                          ),
                          SizedBox(height: 5.hp),
                          Text(
                            carUseCount,
                            style: Theme.of(context).textTheme.titleSmall!
                                .copyWith(color: AppColors.gray),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  right: 1,
                  bottom: 1,
                  child: InkWell(
                    onTap: onTap,
                    child: Container(
                      width: 40.wp,
                      height: 40.hp,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        color: AppColors.BGBlack,
                      ),
                      child: Icon(
                        Icons.arrow_forward_outlined,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 4,
            left: 0,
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
    );
  }
}

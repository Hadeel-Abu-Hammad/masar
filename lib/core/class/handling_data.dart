import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';
import 'package:masar/core/class/status_request.dart';
import 'package:masar/core/constants/app_colors.dart';
import 'package:masar/core/constants/app_image_assets.dart';

class HandlingData extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;

  const HandlingData({
    Key? key,
    required this.statusRequest,
    required this.widget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Stack(children: [widget ,Container(height: double.infinity,width: double.infinity,color: AppColors.white.withOpacity(0.5),child: Center(child: Lottie.asset(AppImageAssets.loading)),)],)
        : statusRequest == StatusRequest.offlineFailure
            ? Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppImageAssets.offline, height: 170, width: 200),
          Text(
            "Please connect to network!",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    )
            : statusRequest == StatusRequest.serverFailure
                ? Center(
                   child: Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Image.asset(AppImageAssets.server, height: 170, width: 200),
                     Text(
                     "Page not found!",
                     style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    )
                : statusRequest == StatusRequest.failure
                    ? Center(
                       child: Column(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                       Image.asset(AppImageAssets.noData, height: 170, width: 200),
                       Text(
                      "No data found!",
                      style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    )
                    :statusRequest == StatusRequest.serverExeption
                       ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(AppImageAssets.serverExeption, height: 170, width: 200),
                              Text(
                              "Some thing went wrong!",
                              style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        )
                       : widget;
  }
}



class HandlingRequest extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;

  const HandlingRequest({
    Key? key,
    required this.statusRequest,
    required this.widget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Stack(children: [widget ,Container(height: double.infinity,width: double.infinity,color: AppColors.white.withOpacity(0.5),child: Center(child: Lottie.asset(AppImageAssets.loading)),)],)
        : statusRequest == StatusRequest.offlineFailure
        ? Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppImageAssets.offline, height: 170, width: 200),
          Text(
            "Please connect to network!",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    )
        : statusRequest == StatusRequest.serverFailure
        ? Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppImageAssets.server, height: 170, width: 200),
          Text(
            "Page not found!",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    )
        :statusRequest == StatusRequest.serverExeption
        ? Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppImageAssets.serverExeption, height: 170, width: 200),
          Text(
            "Some thing went wrong!",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    )
        : widget;
  }
}

import 'package:get/get.dart';
import 'package:masar/bindings/booking_success_binding.dart';
import 'package:masar/bindings/confirm_book_binding.dart';
import 'package:masar/controller/home/rating_controller.dart';
import 'package:masar/view/screen/home/book/confirm_book/booking_success.dart';
import 'package:masar/view/screen/home/book/confirm_book/payment.dart';
import 'package:masar/view/screen/home/book/my_bookings.dart';
import 'package:masar/view/screen/home/book/rating.dart';
import 'view/screen/auth/signup.dart';
import 'view/screen/on_boarding.dart';
import 'package:masar/bindings/book_binding.dart';
import 'package:masar/data/model/city_model.dart';
import 'package:masar/view/screen/home/home.dart';
import 'package:masar/view/screen/home/saves.dart';
import 'package:masar/view/screen/home/store.dart';
import 'package:masar/view/screen/auth/login.dart';
import 'package:masar/view/screen/home/offers.dart';
import 'package:masar/data/model/branch_model.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/view/screen/home/book/book.dart';
import 'package:masar/bindings/car_results_binding.dart';
import 'package:masar/core/middleware/my_middleware.dart';
import 'view/screen/auth/forget_password/verfiy_code.dart';
import 'package:masar/view/screen/auth/success_signup.dart';
import 'package:masar/view/screen/home/profile/profile.dart';
import 'view/screen/auth/forget_password/reset_password.dart';
import 'view/screen/auth/forget_password/forget_password.dart';
import 'package:masar/view/screen/auth/verify_code_signup.dart';
import 'package:masar/view/screen/home/book/city_selection.dart';
import 'package:masar/view/screen/home/book/branch_selection.dart';
import 'package:masar/view/screen/home/book/car_results_view.dart';
import 'package:masar/view/screen/home/book/pick_up_location.dart';
import 'package:masar/view/screen/home/book/car_details/car_details.dart';
import 'package:masar/view/screen/home/book/confirm_book/confirm_book.dart';
import 'package:masar/view/screen/auth/forget_password/success_reset_pass.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(name: "/",                        page: () => OnBoarding(),           middlewares: [MyMiddleware()]),
  GetPage(name: AppRoutes.login,            page: () => Login()),
  GetPage(name: AppRoutes.signup,           page: () => Signup()),
  GetPage(name: AppRoutes.ForgetPassword,   page: () => ForgetPassword()),
  GetPage(name: AppRoutes.VerfiyCode,       page: () => VerfiyCode()),
  GetPage(name: AppRoutes.resetPassword,    page: () => ResetPassword()),
  GetPage(name: AppRoutes.successResetPass, page: () => SuccessResetPass()),
  GetPage(name: AppRoutes.successSignup,    page: () => SuccessSignup()),
  GetPage(name: AppRoutes.VerifyCodeSignup, page: () => VerifyCodeSignup()),
  GetPage(name: AppRoutes.Home,             page: () => Home()),
  GetPage(name: AppRoutes.Store,            page: () => Store()),
  GetPage(name: AppRoutes.Offers,           page: () => Offers()),
  GetPage(
    name: AppRoutes.Book,
    page: () => Book(),
    binding: BookBinding(),
    transition: Transition.rightToLeft,
  ),
  GetPage(
    name: AppRoutes.PickupLocation,
    page: () => PickUpLocation(
      title: Get.arguments?['title'] ?? 'Select Location',
      isPickup: Get.arguments?['isPickup'] ?? true,
    ),
    transition: Transition.rightToLeft,
  ),
  GetPage(
    name: AppRoutes.CitySelection,
    page: () => CitySelection(
      title: Get.arguments?['title'] ?? 'Select City',
      cities: Get.arguments?['cities'] ?? <CityModel>[].obs,
      onSearch: Get.arguments?['onSearch'] ?? (String q) {},
      searchQuery: Get.arguments?['searchQuery'] ?? '',
    ),
    transition: Transition.rightToLeft,
  ),
  GetPage(
    name: AppRoutes.BranchSelection,
    page: () => BranchSelection(
      title: Get.arguments?['title'] ?? 'Select Branch',
      cityName: Get.arguments?['cityName'] ?? '',
      branches: Get.arguments?['branches'] ?? <BranchModel>[].obs,
      onSearch: Get.arguments?['onSearch'] ?? (String q) {},
      searchQuery: Get.arguments?['searchQuery'] ?? '',
    ),
    transition: Transition.rightToLeft,
  ),
  GetPage(
    name: AppRoutes.carResultsView,
    page: () => const CarResultsView(),
    binding: CarResultsBinding(),
    transition: Transition.rightToLeft,
  ),
  GetPage(
    name:   AppRoutes.Payment,
    page: () => const Payment(),
    transition: Transition.rightToLeft,
  ),
  GetPage(
    name:             AppRoutes.BookingSuccess,
    page: () =>       const BookingSuccess(),
    binding:          BookingSuccessBinding(),
    transition:       Transition.rightToLeft,
  ),
  GetPage(
    name: AppRoutes.Rating,
    page: () => const Rating(),
    binding: BindingsBuilder(() => Get.lazyPut(() => RatingController())),
    transition: Transition.rightToLeft,
  ),
  GetPage(name: AppRoutes.carDetails, page: () => CarDetails()),
  GetPage(name: AppRoutes.MyBookings, page: () => MyBookings()),
  GetPage(name: AppRoutes.ConfirmBook,page: () => ConfirmBook(),                binding: ConfirmBookBinding()),
  GetPage(name: AppRoutes.Saves,      page: () => Saves()),
  GetPage(name: AppRoutes.Profile,    page: () => Profile()),
];

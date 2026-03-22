import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/middleware/my_middleware.dart';
import 'package:masar/view/screen/auth/login.dart';
import 'package:masar/view/screen/auth/forget_password/success_reset_pass.dart';
import 'package:masar/view/screen/auth/success_signup.dart';
import 'package:masar/view/screen/auth/verify_code_signup.dart';
import 'package:masar/view/screen/home.dart';
import 'view/screen/auth/forget_password/forget_password.dart';
import 'view/screen/auth/forget_password/reset_password.dart';
import 'view/screen/auth/signup.dart';
import 'view/screen/auth/forget_password/verfiy_code.dart';
import 'view/screen/on_boarding.dart';


List<GetPage<dynamic>>? routes = [
  GetPage(name:     "/",                          page: ()    => OnBoarding(),        middlewares: [MyMiddleware()]),
  GetPage(name:     AppRoutes.login,              page: ()    => Login()),
  GetPage(name:     AppRoutes.signup,             page: ()    => Signup()),
  GetPage(name:     AppRoutes.ForgetPassword,     page: ()    => ForgetPassword()),
  GetPage(name:     AppRoutes.VerfiyCode,         page: ()    => VerfiyCode()),
  GetPage(name:     AppRoutes.resetPassword,      page: ()    => ResetPassword()),
  GetPage(name:     AppRoutes.successResetPass,   page: ()    => SuccessResetPass()),
  GetPage(name:     AppRoutes.successSignup,      page: ()    => SuccessSignup()),
  GetPage(name:     AppRoutes.VerifyCodeSignup,   page: ()    => VerifyCodeSignup()),
  GetPage(name:     AppRoutes.Home,               page: ()    => Home()),
];


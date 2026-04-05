import 'package:masar/core/localization/change_localization.dart';
import 'package:masar/core/services/notification_service.dart';
import 'package:masar/core/localization/translation.dart';
import 'package:masar/bindings/init_bindings.dart';
import 'package:masar/core/services/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:masar/routes.dart';
import 'firebase_options.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  await NotificationService.instance.init();
  // await Stripe.instance.applySettings();
  // Stripe.publishableKey = StripeKeys.publishableKey;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MASAR());
}

class MASAR extends StatefulWidget {
  const MASAR({super.key});

  @override
  State<MASAR> createState() => _MASARState();
}

class _MASARState extends State<MASAR> {
  @override
  Widget build(BuildContext context) {
    ChangeLocalController langController = Get.put(ChangeLocalController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: routes,
      theme: langController.appTheme,
      translations: MyTranslations(),
      locale: langController.language,
      initialBinding: InitBindings(),
      // initialRoute: AppRoutes.Home,
    );
  }
}

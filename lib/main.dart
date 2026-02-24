import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:masar/pages/splash_screen_page/splash_screen_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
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
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        home: SplashScreenPage(),
    );
  }
}

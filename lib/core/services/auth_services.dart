import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';

class AuthService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;


  Stream<User?> get userChanges => _auth.userChanges();


  bool get isLoggedIn => _auth.currentUser != null;


  User? get currentUser => _auth.currentUser;
}
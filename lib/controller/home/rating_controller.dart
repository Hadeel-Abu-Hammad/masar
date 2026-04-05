import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:masar/core/constants/app_routes.dart';
import 'package:masar/core/services/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RatingController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final MyServices myServices = Get.find();

  late String bookingId;
  late String carId;
  late String vendorId;
  late String carName;
  late String vendorName;

  var rating = 0.0.obs;
  var comment = ''.obs;
  var isLoading = false.obs;

  final TextEditingController commentController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    bookingId = args['bookingId'];
    carId = args['carId'];
    vendorId = args['vendorId'];
    carName = args['carName'];
    vendorName = args['vendorName'];
  }

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }

  void setRating(double value) {
    rating.value = value;
  }

  Future<void> submitRating() async {
    if (rating.value == 0.0) {
      Get.snackbar('Rating required', 'Please select a star rating');
      return;
    }

    isLoading.value = true;

    try {
      final userId = myServices.sharPref.getString("user_id") ?? _auth.currentUser?.uid;
      if (userId == null) throw Exception('User not logged in');

      final reviewId = DateTime.now().millisecondsSinceEpoch.toString();


      await _firestore
          .collection('users')
          .doc(userId)
          .collection('reviews')
          .doc(reviewId)
          .set({
        'reviewId': reviewId,
        'bookingId': bookingId,
        'carId': carId,
        'carName': carName,
        'vendorId': vendorId,
        'vendorName': vendorName,
        'rating': rating.value,
        'comment': commentController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      await _firestore
          .collection('vendors')
          .doc(vendorId)
          .collection('reviews')
          .doc(reviewId)
          .set({
        'reviewId': reviewId,
        'userId': userId,
        'bookingId': bookingId,
        'carId': carId,
        'carName': carName,
        'rating': rating.value,
        'comment': commentController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      await _updateCarAverageRating();

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .doc(bookingId)
          .update({'rated': true});

      // Get.snackbar('Thank you!', 'Your rating has been submitted.');
      Get.back();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _updateCarAverageRating() async {

    final reviewsSnapshot = await _firestore
        .collection('vendors')
        .doc(vendorId)
        .collection('reviews')
        .where('carId', isEqualTo: carId)
        .get();

    if (reviewsSnapshot.docs.isEmpty) return;

    double total = 0;
    for (var doc in reviewsSnapshot.docs) {
      total += (doc.data()['rating'] as num).toDouble();
    }
    final average = total / reviewsSnapshot.docs.length;
    final totalReviews = reviewsSnapshot.docs.length;

    await _firestore
        .collection('vendors')
        .doc(vendorId)
        .collection('cars')
        .doc(carId)
        .update({
      'rating': average,
      'totalReviews': totalReviews,
    });
  }
}
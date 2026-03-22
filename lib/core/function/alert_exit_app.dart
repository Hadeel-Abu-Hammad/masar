import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

Future<bool> AlertExitApp() {
  Get.defaultDialog(
    title: "Are you sure you want to exit?",
    // middleText
    actions: [
      ElevatedButton(
        onPressed: () {
          exit(0);
        },
        child: Text("Exit"),
      ), // ElevatedButton

      ElevatedButton(
        onPressed: () {
          Get.back();
        },
        child: Text("cancel"),
      ), // ElevatedButton
    ],
  );
  return Future.value(true);
}

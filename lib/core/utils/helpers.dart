import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class Helpers {
  static void showSnack(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
      duration: const Duration(seconds: 2),
    );
  }
}

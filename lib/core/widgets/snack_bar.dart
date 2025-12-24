import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSnackbar {
  static void error(String title, String message) {
    _show(
      title,
      message,
      Icons.error_outline,
      backgroundColor: Colors.redAccent,
    );
  }

  static void success(String title, String message) {
    _show(
      title,
      message,
      Icons.check_circle_outline,
      backgroundColor: Colors.black87,
    );
  }

  static void _show(
    String title,
    String message,
    IconData icon, {
    Color? backgroundColor,
  }) {
    Get.closeAllSnackbars(); // Evita que se muestre toda la pila de snackbars pendientes (por si se presiona un boton rapidamente)

    // if (backgroundColor == null) {
    //   Get.snackbar(
    //     title,
    //     message,
    //     duration: const Duration(milliseconds: 2500),
    //     snackPosition: SnackPosition.BOTTOM,
    //     isDismissible: true,
    //     animationDuration: const Duration(milliseconds: 300),
    //     colorText: Colors.white,
    //     icon: Icon(icon, color: Colors.white),
    //     margin: const EdgeInsets.only(bottom: 16, right: 8, left: 8),
    //   );
    // } else {
    Get.snackbar(
      title,
      message,
      duration: const Duration(milliseconds: 2500),
      snackPosition: SnackPosition.BOTTOM,
      isDismissible: true,
      backgroundColor: backgroundColor,
      animationDuration: const Duration(milliseconds: 300),
      colorText: Colors.white,
      icon: Icon(icon, color: Colors.white),
      margin: const EdgeInsets.only(bottom: 16, right: 8, left: 8),
    );
    // }
  }
}
